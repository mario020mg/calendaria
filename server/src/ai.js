// DuaStella AI: the app's AI calls (free-text restrictions, "Ajustar plan",
// objectives, metrics, schedules) go through this server with its own key,
// for Premium accounts. The app sends the system prompt, the user prompt and
// any images; the reply is the model's text, as the provider gave it.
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

async function askOpenAI({ config, fetchImpl, system, prompt, images, maxTokens }) {
  const data = await postJson(fetchImpl, 'https://api.openai.com/v1/chat/completions', {
    authorization: `Bearer ${config.aiKey}`,
  }, {
    model: config.aiModel,
    max_completion_tokens: maxTokens,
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

function parseImages(raw) {
  if (!Array.isArray(raw)) return [];
  return raw
    .filter((i) => i && typeof i.data === 'string' && typeof i.mediaType === 'string'
      && /^image\/(png|jpeg|gif|webp)$/.test(i.mediaType))
    .slice(0, MAX_IMAGES)
    .map((i) => ({ mediaType: i.mediaType, data: i.data }));
}

function createAi({ config, db, auth, fetchImpl }) {
  const doFetch = fetchImpl || fetch;
  const router = express.Router();

  // Its own JSON parser with a larger limit: a timetable photo can be a few
  // MB in base64. Mounted before the API's default parser.
  router.post('/ai', express.json({ limit: '12mb' }), auth.requireAccount, asyncRoute(async (req, res) => {
    // Premium-only: each call costs us money. Same check as `GET /api/auth/me`.
    if (!db.getSubscriptionStatus(req.account.id).premium) {
      return res.status(403).json({ error: 'DuaStella AI requires Calendaria Duastella Premium' });
    }
    if (!config.aiKey) {
      return res.status(503).json({ error: 'DuaStella AI is not configured on this server' });
    }

    const body = req.body || {};
    const prompt = typeof body.prompt === 'string' ? body.prompt.slice(0, MAX_PROMPT) : '';
    const system = typeof body.system === 'string' ? body.system.slice(0, MAX_PROMPT) : '';
    if (!prompt) return res.status(400).json({ error: 'prompt is required' });
    const requested = Number.parseInt(body.maxTokens, 10);
    const maxTokens = requested > 0 ? Math.min(requested, MAX_TOKENS) : 2048;
    const images = parseImages(body.images);

    let text;
    try {
      const ask = config.aiProvider === 'openai' ? askOpenAI : askAnthropic;
      text = await ask({ config, fetchImpl: doFetch, system, prompt, images, maxTokens });
    } catch (err) {
      console.error('[ai] AI call failed:', err.message);
      // The provider's rate limit is passed on, so the app retries later.
      if (err.providerStatus === 429) return res.status(429).json({ error: 'AI is busy, try again' });
      return res.status(502).json({ error: 'AI call failed' });
    }
    if (!text) return res.status(502).json({ error: 'AI returned an empty answer' });
    res.json({ text });
  }));

  return { router };
}

module.exports = { createAi };
