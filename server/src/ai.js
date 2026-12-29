// DuaStella AI: the app's AI calls (free-text restrictions, "Ajustar plan",
// objectives, metrics, schedules) go through this server with its own key,
// for Premium accounts. The app sends the system prompt, the user prompt and
// any images; the reply is the model's text, as the provider gave it.
// Also the free demo (`POST /api/ai/demo`), once per email, for any account.
const express = require('express');

const MAX_PROMPT = 100000;
const MAX_IMAGES = 4;
const MAX_TOKENS = 4096;

// Express 4 does not forward rejected promises to the error handler.
const asyncRoute = (fn) => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);

async function postJson(fetchImpl, url, headers, body, timeoutMs) {
  const response = await fetchImpl(url, {
    method: 'POST',
    headers: { 'content-type': 'application/json', ...headers },
    body: JSON.stringify(body),
    signal: AbortSignal.timeout(timeoutMs),
  });
  const data = await response.json().catch(() => null);
  if (!response.ok) {
    const message = (data && data.error && (data.error.message || data.error.type)) || response.statusText;
    const err = new Error(`AI provider returned ${response.status}: ${message}`);
    err.providerStatus = response.status;
    throw err;
  }
  return data;
}

async function askAnthropic({ config, fetchImpl, system, prompt, images, maxTokens }) {
  const data = await postJson(fetchImpl, 'https://api.anthropic.com/v1/messages', {
    'x-api-key': config.aiKey,
    'anthropic-version': '2023-06-01',
  }, {
    model: config.aiModel,
    max_tokens: maxTokens,
    system,
    messages: [{
      role: 'user',
      content: images.length === 0 ? prompt : [
        ...images.map((i) => ({
          type: 'image',
          source: { type: 'base64', media_type: i.mediaType, data: i.data },
        })),
        { type: 'text', text: prompt },
      ],
    }],
  }, config.aiTimeoutMs);
  const content = Array.isArray(data && data.content) ? data.content : [];
  return content.filter((block) => block.type === 'text').map((block) => block.text).join('');
}

// OpenAI's reasoning models (gpt-5, o1, o3…) count their hidden reasoning in
// `max_completion_tokens`: with the bare answer budget they can spend all of
// it reasoning and answer nothing (seen with gpt-5 on the demo: 3000 of 3000
// tokens reasoning, empty answer). They get low effort and room on top.
const REASONING_HEADROOM = 4000;
const isReasoningModel = (model) => /^(gpt-5|o\d)/.test(model || '');

async function askOpenAI({ config, fetchImpl, system, prompt, images, maxTokens }) {
  const reasoning = isReasoningModel(config.aiModel);
  const data = await postJson(fetchImpl, 'https://api.openai.com/v1/chat/completions', {
    authorization: `Bearer ${config.aiKey}`,
  }, {
    model: config.aiModel,
    max_completion_tokens: reasoning ? maxTokens + REASONING_HEADROOM : maxTokens,
    ...(reasoning ? { reasoning_effort: 'low' } : {}),
    messages: [
      { role: 'system', content: system },
      {
        role: 'user',
        content: images.length === 0 ? prompt : [
          { type: 'text', text: prompt },
          ...images.map((i) => ({
            type: 'image_url',
            image_url: { url: `data:${i.mediaType};base64,${i.data}` },
          })),
        ],
      },
    ],
  }, config.aiTimeoutMs);
  const choice = Array.isArray(data && data.choices) ? data.choices[0] : null;
  const text = choice && choice.message && choice.message.content;
  return typeof text === 'string' ? text : '';
}

// The signed-in Claude Code CLI (`claude -p`), the same way the app's tree
// check runs it: no tools, no settings, no session kept. A few calls at a
// time (config.aiCliConcurrency); the rest wait their turn.
let cliRunning = 0;
const cliWaiting = [];

async function askClaudeCli({ config, spawnImpl, system, prompt }) {
  if (cliRunning >= config.aiCliConcurrency) {
    await new Promise((resolve) => cliWaiting.push(resolve));
  }
  cliRunning++;
  try {
    return await new Promise((resolve, reject) => {
      const child = spawnImpl('claude', [
        '-p',
        '--model', config.aiModel,
        '--system-prompt', system || 'You are a helpful assistant.',
        '--tools', '',
        '--no-session-persistence',
        '--setting-sources', '',
        '--strict-mcp-config',
        '--disable-slash-commands',
        '--effort', 'low',
      ], { cwd: require('os').tmpdir(), env: process.env });
      let out = '';
      let err = '';
      const timer = setTimeout(() => child.kill('SIGKILL'), config.aiTimeoutMs);
      child.stdout.on('data', (d) => { out += d; });
      child.stderr.on('data', (d) => { err += d; });
      child.on('error', (e) => { clearTimeout(timer); reject(e); });
      child.on('close', (code) => {
        clearTimeout(timer);
        if (code === 0) return resolve(out.trim());
        const e = new Error(`claude exited ${code}: ${err.trim().slice(0, 300)}`);
        // Its usage limit reached: passed on as busy, so the app retries.
        if (/limit|rate|429/i.test(err + out)) e.providerStatus = 429;
        reject(e);
      });
      child.stdin.end(prompt);
    });
  } finally {
    cliRunning--;
    const next = cliWaiting.shift();
    if (next) next();
  }
}

function parseImages(raw) {
  if (!Array.isArray(raw)) return [];
  return raw
    .filter((i) => i && typeof i.data === 'string' && typeof i.mediaType === 'string'
      && /^image\/(png|jpeg|gif|webp)$/.test(i.mediaType))
    .slice(0, MAX_IMAGES)
    .map((i) => ({ mediaType: i.mediaType, data: i.data }));
}

// --- Free demo (`POST /api/ai/demo`) ---------------------------------------
// Right after signing up, the user writes one objective and sees how
// DuaStella would plan it: only its metrics and steps. One successful call
// per email, free; the prompt lives here so the free call can't be used for
// anything else.

const MAX_OBJECTIVE = 300;
const DAY_MS = 86400000;

// How metrics are made: the same method as the app's own metric prompts
// (`app/lib/services/ai_service.dart`, `_pathMethod` and `_indicatorMethod`,
// which the app runs in two phases: the path first, then its indicators).
// Metrics decide
// whether the user reaches the goal or loses their time.
const METRIC_METHOD = `Build the metrics in two steps:
1. Picture someone who has ALREADY reached this goal. List their attributes: the skills, habits, capacity and results that make them different from the user today.
2. For each key attribute, give the repeatable action that builds it. Each metric must be:
   - one concrete action that the user can start without thinking ("Easy 5 km run", not "Improve endurance"; "20 flashcards", not "Study vocabulary");
   - simple to follow through: one repetition is the same small action every time, done in one sitting, with nothing to plan or decide on the day;
   - countable: one repetition is one unit, and the target says how many until the deadline;
   - measured in what gets done, never in time spent: the unit is a piece of content learnt or a result produced (a topic, a chapter, 20 words, a solved problem, a km), never hours, minutes, sessions or days of an activity. "Study 1 hour" is not a metric; "Learn the 20 irregular verbs" or "Solve 10 integrals" are. A repetition is finished when that content is learnt or that result exists, however long it took; minutesPerRep is only an estimate for a typical person;
   - realistic in time per repetition and in total for the deadline;
   - directly causal: doing every repetition makes the goal very likely. No vague, decorative or "track your progress" metrics.`;

function demoSystemPrompt(language, today) {
  return `You are the planning coach of DuaStella, an app that turns goals into daily plans.
The user wrote one objective. Whatever it is (ambitious, ordinary, odd or silly) treat it as a real goal and take it completely seriously: no jokes about it and no judging.
Today is ${today}. Write every text in the language with ISO 639-1 code "${language}".
${METRIC_METHOD}
Answer with one JSON object only, no markdown, with exactly these fields, in this order:
{
  "profile": 3 to 5 short strings: the attributes of someone who has already reached this goal (step 1),
  "objective": { "name": short title (max 60 chars), "deadline": "YYYY-MM-DD" realistic, between 1 and 12 months from today, "unit": what the goal is measured in, "goal": number },
  "metrics": 2 or 3 items { "builds": which profile attribute it builds, "name": the action itself, read at a glance like a to-do, 2 to 4 words, max 30 chars, "unit": plural unit of one repetition, "target": total repetitions until the deadline (number), "minutesPerRep": minutes one repetition takes (5 to 120) },
  "steps": 3 or 4 items in order { "title", "until": "YYYY-MM-DD", "detail": one sentence }
}`;
}

const str = (v, max) => (typeof v === 'string' ? v.trim().slice(0, max) : '');
const positive = (v, max) => {
  const n = Number(v);
  return Number.isFinite(n) && n > 0 ? Math.min(n, max) : null;
};

// A date inside [from, to], or `fallback` when missing or out of range.
function dateIn(v, from, to, fallback) {
  const t = typeof v === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(v) ? Date.parse(`${v}T00:00:00Z`) : NaN;
  const ok = Number.isFinite(t) && t >= from && t <= to;
  return new Date(ok ? t : fallback).toISOString().slice(0, 10);
}

// Pulls the JSON object out of the model's answer and keeps only the fields
// the app shows, trimmed and bounded. Null when it isn't usable.
function parseDemo(text, now) {
  const start = text.indexOf('{');
  const end = text.lastIndexOf('}');
  if (start < 0 || end <= start) return null;
  let raw;
  try {
    raw = JSON.parse(text.slice(start, end + 1));
  } catch {
    return null;
  }
  const list = (v, max) => (Array.isArray(v) ? v.filter((x) => x && typeof x === 'object').slice(0, max) : []);
  const today = Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate());
  const latest = today + 366 * DAY_MS;
  const o = raw.objective || {};
  const deadline = dateIn(o.deadline, today + 7 * DAY_MS, latest, today + 90 * DAY_MS);
  const deadlineMs = Date.parse(`${deadline}T00:00:00Z`);
  const demo = {
    objective: {
      name: str(o.name, 60),
      deadline,
      unit: str(o.unit, 30),
      goal: positive(o.goal, 1e9) || 1,
    },
    metrics: list(raw.metrics, 3).map((m) => ({
      name: str(m.name, 60),
      unit: str(m.unit, 30),
      target: Math.round(positive(m.target, 10000) || 0),
      minutesPerRep: Math.round(positive(m.minutesPerRep, 120) || 30),
    })).filter((m) => m.name && m.target > 0),
    steps: list(raw.steps, 4).map((s) => ({
      title: str(s.title, 80),
      until: dateIn(s.until, today, deadlineMs, deadlineMs),
      detail: str(s.detail, 240),
    })).filter((s) => s.title),
  };
  const usable = demo.objective.name && demo.metrics.length && demo.steps.length;
  return usable ? demo : null;
}

function createAi({ config, db, auth, fetchImpl, spawnImpl }) {
  const doFetch = fetchImpl || fetch;
  const doSpawn = spawnImpl || require('child_process').spawn;
  const router = express.Router();
  const cli = config.aiProvider === 'claude-cli';

  // Whether AI calls can run for [account]: with the CLI only for the listed
  // emails (a personal subscription), otherwise when there is a key.
  const configuredFor = (account) => (cli
    ? config.aiCliEmails.includes(String(account.email || '').toLowerCase())
    : Boolean(config.aiKey));

  function ask(opts) {
    if (cli) return askClaudeCli({ config, spawnImpl: doSpawn, ...opts });
    const provider = config.aiProvider === 'openai' ? askOpenAI : askAnthropic;
    return provider({ config, fetchImpl: doFetch, ...opts });
  }

  // Its own JSON parser with a larger limit: a timetable photo can be a few
  // MB in base64. Mounted before the API's default parser.
  router.post('/ai', express.json({ limit: '12mb' }), auth.requireAccount, asyncRoute(async (req, res) => {
    // Premium-only: each call costs us money. Same check as `GET /api/auth/me`.
    if (!db.getSubscriptionStatus(req.account.id).premium) {
      return res.status(403).json({ error: 'DuaStella AI requires Calendaria Duastella Premium' });
    }
    if (!configuredFor(req.account)) {
      return res.status(503).json({ error: 'DuaStella AI is not configured on this server' });
    }

    const body = req.body || {};
    const prompt = typeof body.prompt === 'string' ? body.prompt.slice(0, MAX_PROMPT) : '';
    const system = typeof body.system === 'string' ? body.system.slice(0, MAX_PROMPT) : '';
    if (!prompt) return res.status(400).json({ error: 'prompt is required' });
    const requested = Number.parseInt(body.maxTokens, 10);
    const maxTokens = requested > 0 ? Math.min(requested, MAX_TOKENS) : 2048;
    const images = parseImages(body.images);
    if (cli && images.length > 0) {
      return res.status(400).json({ error: 'Images are not supported by this AI' });
    }

    let text;
    try {
      text = await ask({ system, prompt, images, maxTokens });
    } catch (err) {
      console.error('[ai] AI call failed:', err.message);
      // The provider's rate limit is passed on, so the app retries later.
      if (err.providerStatus === 429) return res.status(429).json({ error: 'AI is busy, try again' });
      return res.status(502).json({ error: 'AI call failed' });
    }
    if (!text) return res.status(502).json({ error: 'AI returned an empty answer' });
    res.json({ text });
  }));

  // The free demo: any signed-in account, once per email. `409` once used.
  router.post('/ai/demo', express.json(), auth.requireAccount, asyncRoute(async (req, res) => {
    const body = req.body || {};
    const objective = str(body.objective, MAX_OBJECTIVE);
    if (!objective) return res.status(400).json({ error: 'objective is required' });
    const language = /^[a-z]{2}$/.test(body.language) ? body.language : 'en';
    if (!configuredFor(req.account)) {
      return res.status(503).json({ error: 'DuaStella AI is not configured on this server' });
    }
    const email = req.account.email;
    if (!db.takeDemo(email)) {
      return res.status(409).json({ error: 'The free demo was already used' });
    }

    const now = new Date();
    let demo = null;
    let status = 502;
    try {
      const text = await ask({
        system: demoSystemPrompt(language, now.toISOString().slice(0, 10)),
        prompt: objective,
        images: [],
        maxTokens: 3000,
      });
      demo = parseDemo(text || '', now);
      if (!demo) console.error('[ai] Demo answer could not be used');
    } catch (err) {
      console.error('[ai] Demo call failed:', err.message);
      if (err.providerStatus === 429) status = 429;
    }
    if (!demo) {
      // Only a successful call uses up the free demo.
      db.refundDemo(email);
      return res.status(status).json({ error: status === 429 ? 'AI is busy, try again' : 'AI call failed' });
    }
    res.json({ demo });
  }));

  return { router };
}

module.exports = { createAi, parseDemo, demoSystemPrompt };
