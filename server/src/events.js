// Event suggestions: asks an AI provider (Anthropic or OpenAI) with its web
// search tool enabled to find real, dated events related to the user's
// objectives near their city (or online), and returns them as JSON.
const express = require('express');
const { filterLiveLinks } = require('./linkCheck');

const DATE_PATTERN = /^\d{4}-\d{2}-\d{2}$/;
const MAX_OBJECTIVES = 10;
const MAX_TEXT = 300;
// The AI is asked for every event it finds; this only guards the link
// checks (and the phone) against a runaway answer.
const MAX_EVENTS = 200;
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

const WEEKDAY_NAMES = ['', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

// ISO weekday (Monday 1 … Sunday 7) of a YYYY-MM-DD date.
const isoWeekday = (date) => {
  const day = new Date(`${date}T00:00:00Z`).getUTCDay();
  return day === 0 ? 7 : day;
};

// The chosen weekdays as a sorted list of 1–7, or null for "any day" (none,
// all seven, or nothing valid given).
function parseWeekdays(raw) {
  if (!Array.isArray(raw)) return null;
  const days = [...new Set(raw.filter((d) => Number.isInteger(d) && d >= 1 && d <= 7))].sort();
  return days.length === 0 || days.length === 7 ? null : days;
}

// The prompt for ONE objective: each objective gets its own search (see the
// route), so none of them is starved by the others.
function buildPrompt({ objective, city, onlineOnly, language, from, to, today, weekdays, radiusKm }) {
  const near = radiusKm ? `within about ${radiusKm} km of ${city}` : `in or near ${city} (the city and its surroundings)`;
  const where = onlineOnly
    ? 'Only online events (anyone can join remotely).'
    : `${near[0].toUpperCase()}${near.slice(1)}, or online.`;
  return [
    `Today is ${today}. Find as many real events between ${from} and ${to} as you`,
    'can that would help someone with this personal objective:',
    `"${objective.title}"${objective.description ? ` — ${objective.description}` : ''}`,
    '',
    `Location: ${where}`,
    weekdays ? `Days: only events on a ${weekdays.map((d) => WEEKDAY_NAMES[d]).join(', ')}.` : '',
    language ? `Language: the user speaks "${language}"; search in that language and prefer events in it.` : '',
    '',
    'How to search:',
    '- First think which kinds of events help with this objective. For example: races',
    '  and group runs for a running goal; language exchanges, conversation meetups,',
    '  cultural institutes\' activities and official exams for a language; workshops,',
    '  talks, courses, fairs, competitions, tournaments, club meetings, open days.',
    '- Search like a person would: short, natural queries in the user\'s language with',
    '  the kind of event and the place ("intercambio de idiomas alemán Madrid", "medias',
    '  maratones Madrid 2027"). Do not use site: filters or exact date strings in queries.',
    '- Look at event listings, calendars, aggregators (Eventbrite, Meetup, the city\'s',
    '  agenda, race calendars, institutes\' programmes) and organisers\' own pages.',
    '- A recurring event (a weekly exchange, a monthly meetup) counts: give its next',
    '  date within the period and the page that announces it.',
    '',
    'Only include events you found in search results, with their date and the URL of',
    'a page that announces them. Never invent events, dates or links.',
    'There is no maximum: return every suitable event you found.',
    '',
    'Answer with JSON only, no other text, in this exact shape:',
    '{"events":[{"name":"...","date":"YYYY-MM-DD","time":"HH:MM or empty if unknown",',
    '"place":"venue and city, or Online","address":"street address of the venue, or empty",',
    '"url":"https://..."}]}',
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
    // Reasoning models think at "medium" by default between searches, which
    // ran past the timeout; low is enough to read search results.
    ...(/^(gpt-5|o\d)/.test(config.eventsAiModel || '') ? { reasoning: { effort: 'low' } } : {}),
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

function normalizeEvent(raw, { from, to, weekdays = null }) {
  if (!raw || typeof raw !== 'object') return null;
  const name = cleanText(raw.name || raw.title, 200);
  const date = typeof raw.date === 'string' ? raw.date.trim().slice(0, 10) : '';
  const place = cleanText(raw.place || raw.location || raw.venue, 200);
  const address = cleanText(raw.address, 200);
  const timeMatch = typeof raw.time === 'string' ? raw.time.trim().match(/^([01]?\d|2[0-3])[:.h]([0-5]\d)/) : null;
  const time = timeMatch ? `${timeMatch[1].padStart(2, '0')}:${timeMatch[2]}` : null;
  const url = typeof raw.url === 'string' ? raw.url.trim() : '';
  if (!name || !isValidDate(date) || date < from || date > to) return null;
  if (weekdays && !weekdays.includes(isoWeekday(date))) return null;
  try {
    const parsed = new URL(url);
    if (parsed.protocol !== 'http:' && parsed.protocol !== 'https:') return null;
  } catch (err) {
    return null;
  }
  return {
    name,
    date,
    time,
    place: place || 'Online',
    address: address || null,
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

    // The period to search: the app's from/to, kept between today and the
    // horizon; by default all of it. weekdays (1 = Monday … 7 = Sunday) and
    // radiusKm narrow it further.
    const now = new Date();
    const today = isoDate(now);
    const horizon = isoDate(new Date(now.getTime() + config.eventsHorizonDays * 86400000));
    let from = isValidDate(body.from) && body.from > today ? body.from : today;
    let to = isValidDate(body.to) && body.to < horizon ? body.to : horizon;
    if (from > horizon) from = horizon;
    if (to < from) to = from;
    const weekdays = parseWeekdays(body.weekdays);
    const radiusKm = Number.isInteger(body.radiusKm) && body.radiusKm >= 1 && body.radiusKm <= 500
      ? body.radiusKm : null;

    // One search per objective, all at once: each gets its own web
    // searches, and the whole thing takes about as long as one of them.
    // Still one search against the quota.
    const ask = config.eventsAiProvider === 'openai' ? askOpenAI : askAnthropic;
    const results = await Promise.all(objectives.map(async (objective) => {
      try {
        const prompt = buildPrompt({
          objective, city, onlineOnly, language, from, to, today, weekdays, radiusKm,
        });
        const found = extractEvents(await ask({ config, fetchImpl: doFetch, prompt }));
        if (!found) {
          console.error(`[events] Unreadable AI reply for "${objective.title}"`);
          return null;
        }
        // Each event belongs to the objective it was searched for.
        return found.map((raw) => (raw && typeof raw === 'object'
          ? { ...raw, objective: objective.title } : raw));
      } catch (err) {
        console.error(`[events] AI search failed for "${objective.title}":`, err.message);
        return null;
      }
    }));

    // A search that fails on our side doesn't count against the quota.
    if (results.every((r) => r === null)) {
      db.refundEventSearch(quota.searchId);
      return res.status(502).json({ error: 'Event search failed' });
    }
    const rawEvents = results.flatMap((r) => r || []);
    const valid = rawEvents.map((raw) => normalizeEvent(raw, { from, to, weekdays })).filter(Boolean);
    if (valid.length < rawEvents.length) {
      console.warn(`[events] Dropped ${rawEvents.length - valid.length} event(s) without a valid date in range or day, or link`);
    }

    const seen = new Set();
    const events = valid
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

module.exports = { createEvents, extractEvents, normalizeEvent, parseWeekdays, buildPrompt };
