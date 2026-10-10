// Event suggestions: asks an AI provider (Anthropic or OpenAI) with its web
// search tool enabled to find real, dated events related to the user's
// objectives near their city (or online), and returns them as JSON.
const express = require('express');
const { filterLiveLinks } = require('./linkCheck');

const DATE_PATTERN = /^\d{4}-\d{2}-\d{2}$/;
const MAX_OBJECTIVES = 10;
const MAX_TEXT = 300;
const MAX_EVENTS = 30;
// Anthropic may pause a long web-search turn; continue it at most this often.
const MAX_CONTINUATIONS = 3;

// Express 4 does not forward rejected promises to the error handler.
const asyncRoute = (fn) => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);

const cleanText = (value, max = MAX_TEXT) =>
  (typeof value === 'string' ? value.replace(/\s+/g, ' ').trim().slice(0, max) : '');

// Objectives may be plain strings or `{ title, description }` objects.
function parseObjectives(raw) {
  if (!Array.isArray(raw)) return [];
  return raw
    .map((item) => {
      if (typeof item === 'string') return { title: cleanText(item), description: '' };
      if (item && typeof item === 'object') {
        return { title: cleanText(item.title || item.name), description: cleanText(item.description) };
      }
      return { title: '', description: '' };
    })
    .filter((objective) => objective.title)
    .slice(0, MAX_OBJECTIVES);
}

const isoDate = (date) => date.toISOString().slice(0, 10);

function isValidDate(value) {
  if (typeof value !== 'string' || !DATE_PATTERN.test(value)) return false;
  const date = new Date(`${value}T00:00:00Z`);
  return !Number.isNaN(date.getTime()) && isoDate(date) === value;
}

function buildPrompt({ objectives, city, onlineOnly, language, from, to }) {
  const where = onlineOnly
    ? 'Only online events (anyone can join remotely).'
    : `In or near ${city}, or online.`;
  const lines = objectives.map((o, i) =>
    `${i + 1}. ${o.title}${o.description ? ` — ${o.description}` : ''}`);
  return [
    `Today is ${from}. Search the web for real, upcoming events between ${from} and ${to}`,
    'that help with these personal objectives:',
    ...lines,
    '',
    `Location: ${where}`,
    language ? `Prefer events in or for speakers of language "${language}".` : '',
    '',
    'Only include events you found in search results, with their exact date and the',
    'URL of the page that announces them. Never invent events, dates or links. Skip',
    'events whose exact date (year, month and day) is unknown.',
    '',
    'Answer with JSON only, no other text, in this exact shape:',
    '{"events":[{"name":"...","date":"YYYY-MM-DD","place":"venue and city, or Online",',
    '"url":"https://...","objective":"the objective title it relates to"}]}',
    'Return {"events":[]} if nothing suitable was found.',
  ].join('\n');
}

const SYSTEM_PROMPT = 'You find real events on the web for a personal planning app. '
  + 'You always search before answering and reply with strict JSON only.';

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
    throw new Error(`AI provider returned ${response.status}: ${message}`);
  }
  return data;
}

async function askAnthropic({ config, fetchImpl, prompt }) {
  const messages = [{ role: 'user', content: prompt }];
  let text = '';
  for (let turn = 0; turn <= MAX_CONTINUATIONS; turn += 1) {
    const data = await postJson(fetchImpl, 'https://api.anthropic.com/v1/messages', {
      'x-api-key': config.eventsAiKey,
      'anthropic-version': '2023-06-01',
    }, {
      model: config.eventsAiModel,
      max_tokens: 8192,
      system: SYSTEM_PROMPT,
      messages,
      tools: [{ type: 'web_search_20250305', name: 'web_search', max_uses: config.eventsMaxWebSearches }],
    }, config.eventsAiTimeoutMs);
    const content = Array.isArray(data.content) ? data.content : [];
    text += content.filter((block) => block.type === 'text').map((block) => block.text).join('');
    if (data.stop_reason !== 'pause_turn') break;
    // A paused turn is resumed by sending its content back as-is.
    messages.push({ role: 'assistant', content });
    text = '';
  }
  return text;
}

async function askOpenAI({ config, fetchImpl, prompt }) {
  const data = await postJson(fetchImpl, 'https://api.openai.com/v1/responses', {
    authorization: `Bearer ${config.eventsAiKey}`,
  }, {
    model: config.eventsAiModel,
    instructions: SYSTEM_PROMPT,
    input: prompt,
    tools: [{ type: 'web_search' }],
  }, config.eventsAiTimeoutMs);
  if (typeof data.output_text === 'string') return data.output_text;
  return (Array.isArray(data.output) ? data.output : [])
    .filter((item) => item.type === 'message')
    .flatMap((item) => item.content || [])
    .filter((part) => part.type === 'output_text')
    .map((part) => part.text)
    .join('');
}

// Pulls the `{ "events": [...] }` object (or a bare array) out of the model's
// reply, tolerating code fences or stray text around it.
function extractEvents(text) {
  const stripped = String(text || '').replace(/```(?:json)?/gi, '');
  const candidates = [];
  const objStart = stripped.indexOf('{');
  const objEnd = stripped.lastIndexOf('}');
  if (objStart !== -1 && objEnd > objStart) candidates.push(stripped.slice(objStart, objEnd + 1));
  const arrStart = stripped.indexOf('[');
  const arrEnd = stripped.lastIndexOf(']');
  if (arrStart !== -1 && arrEnd > arrStart) candidates.push(stripped.slice(arrStart, arrEnd + 1));
  for (const candidate of candidates) {
    try {
      const parsed = JSON.parse(candidate);
      if (Array.isArray(parsed)) return parsed;
      if (parsed && Array.isArray(parsed.events)) return parsed.events;
    } catch (err) {
      // Try the next candidate.
    }
  }
  return null;
}

function normalizeEvent(raw, { from, to }) {
  if (!raw || typeof raw !== 'object') return null;
  const name = cleanText(raw.name || raw.title, 200);
  const date = typeof raw.date === 'string' ? raw.date.trim().slice(0, 10) : '';
  const place = cleanText(raw.place || raw.location || raw.venue, 200);
  const url = typeof raw.url === 'string' ? raw.url.trim() : '';
  if (!name || !isValidDate(date) || date < from || date > to) return null;
  try {
    const parsed = new URL(url);
    if (parsed.protocol !== 'http:' && parsed.protocol !== 'https:') return null;
  } catch (err) {
    return null;
  }
  return {
    name,
    date,
    place: place || 'Online',
    url,
    objective: cleanText(raw.objective, 200) || null,
  };
}

function createEvents({ config, db, auth, fetchImpl }) {
  const doFetch = fetchImpl || fetch;
  const router = express.Router();

  // Needs a signed-in account (Bearer token): Premium and the search quota
  // belong to it.
  router.post('/events/suggest', auth.requireAccount, asyncRoute(async (req, res) => {
    const body = req.body || {};
    const userId = req.account.id;
    const objectives = parseObjectives(body.objectives);
    if (objectives.length === 0) {
      return res.status(400).json({ error: 'objectives must be a non-empty list' });
    }
    const onlineOnly = body.onlineOnly === true;
    const city = cleanText(body.city, 120);
    if (!onlineOnly && !city) {
      return res.status(400).json({ error: 'city is required unless onlineOnly is true' });
    }
    const language = typeof body.language === 'string' && /^[a-z]{2}$/i.test(body.language)
      ? body.language.toLowerCase()
      : '';

    // Premium-only: same check as `GET /api/auth/me`.
    if (!db.getSubscriptionStatus(userId).premium) {
      return res.status(403).json({ error: 'Event suggestions require Calendaria Duastella Premium' });
    }

    if (!config.eventsAiKey) {
      return res.status(503).json({ error: 'Event suggestions are not configured on this server' });
    }

    const quota = db.consumeEventSearch(userId, {
      limit: config.eventsSearchLimit,
      periodMs: config.eventsSearchPeriodDays * 86400000,
    });
    if (!quota.allowed) {
      res.set('Retry-After', String(Math.max(1, Math.ceil((Date.parse(quota.resetAt) - Date.now()) / 1000))));
      return res.status(429).json({
        error: 'Event search limit reached',
        limit: quota.limit,
        used: quota.used,
        resetAt: quota.resetAt,
      });
    }

    const today = new Date();
    const from = isoDate(today);
    const to = isoDate(new Date(today.getTime() + config.eventsHorizonDays * 86400000));
    const prompt = buildPrompt({ objectives, city, onlineOnly, language, from, to });

    // A search that fails on our side doesn't count against the quota.
    let text;
    try {
      const ask = config.eventsAiProvider === 'openai' ? askOpenAI : askAnthropic;
      text = await ask({ config, fetchImpl: doFetch, prompt });
    } catch (err) {
      db.refundEventSearch(quota.searchId);
      console.error('[events] AI search failed:', err.message);
      return res.status(502).json({ error: 'Event search failed' });
    }

    const rawEvents = extractEvents(text);
    if (!rawEvents) {
      db.refundEventSearch(quota.searchId);
      console.error('[events] Could not parse AI reply as JSON');
      return res.status(502).json({ error: 'Event search returned an unreadable answer' });
    }

    const seen = new Set();
    const events = rawEvents
      .map((raw) => normalizeEvent(raw, { from, to }))
      .filter((event) => {
        if (!event || seen.has(event.url + event.date)) return false;
        seen.add(event.url + event.date);
        return true;
      })
      .sort((a, b) => a.date.localeCompare(b.date))
      .slice(0, MAX_EVENTS);

    // Never show a link the AI made up: drop events whose page doesn't answer.
    const liveEvents = await filterLiveLinks(events, {
      fetchImpl: doFetch,
      timeoutMs: config.eventsLinkTimeoutMs,
      concurrency: config.eventsLinkConcurrency,
    });
    if (liveEvents.length < events.length) {
      console.warn(`[events] Dropped ${events.length - liveEvents.length} event(s) with dead links`);
    }

    res.json({
      events: liveEvents,
      from,
      to,
      quota: { limit: quota.limit, used: quota.used, remaining: quota.limit - quota.used },
    });
  }));

  return { router };
}

module.exports = { createEvents, extractEvents, normalizeEvent };
