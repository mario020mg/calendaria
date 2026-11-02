// "Send feedback / Report a problem" from the app's Settings.
//
//   POST /api/feedback  (Bearer token optional)
//        { type, message, email?, app?, device?, settings? } -> 201 { id }
//
// `type` is `feedback` or `problem`; `message` is required (1–5000
// characters after trimming); `email` is an optional reply address; `app`
// (version, build), `device` (platform, OS version, model) and `settings`
// (the anonymised plan-settings summary, only when the person opted in) are
// small JSON objects stored as they came. A signed-in request also stores the
// account id. Each report is saved in the `feedback` table and, when
// FEEDBACK_EMAIL and SMTP are set, emailed to the admin.
const express = require('express');
const { normalizeEmail } = require('./auth');

const TYPES = new Set(['feedback', 'problem']);
const MAX_MESSAGE = 5000;
// Serialized JSON characters per attachment.
const MAX_APP = 512;
const MAX_DEVICE = 1024;
const MAX_SETTINGS = 4096;
const BODY_LIMIT = '32kb';

// [value] as JSON text when it is a plain object no longer than [max]
// characters; null when absent; a string saying what is wrong otherwise.
function attachment(value, name, max) {
  if (value === undefined || value === null) return null;
  if (typeof value !== 'object' || Array.isArray(value)) return `${name} must be an object`;
  const json = JSON.stringify(value);
  if (json.length > max) return `${name} must be at most ${max} characters of JSON`;
  return { json };
}

// The checked report, or a string saying what is wrong.
function parseFeedback(body) {
  if (!body || typeof body !== 'object') return 'Body must be a JSON object';
  const { type, message, email } = body;
  if (!TYPES.has(type)) return 'type must be "feedback" or "problem"';
  const text = typeof message === 'string' ? message.trim() : '';
  if (!text) return 'message is required';
  if (text.length > MAX_MESSAGE) return `message must be at most ${MAX_MESSAGE} characters`;
  let replyEmail = null;
  if (email !== undefined && email !== null && email !== '') {
    replyEmail = normalizeEmail(email);
    if (!replyEmail) return 'email is invalid';
  }
  const app = attachment(body.app, 'app', MAX_APP);
  if (typeof app === 'string') return app;
  const device = attachment(body.device, 'device', MAX_DEVICE);
  if (typeof device === 'string') return device;
  const settings = attachment(body.settings, 'settings', MAX_SETTINGS);
  if (typeof settings === 'string') return settings;
  return {
    type,
    message: text,
    email: replyEmail,
    app: app && app.json,
    device: device && device.json,
    settings: settings && settings.json,
  };
}

function createFeedback({ config, db, auth, mailer }) {
  // Reports per client IP in a one-hour window.
  const sends = new Map();
  function allowed(ip, now) {
    const entry = sends.get(ip);
    if (!entry || now - entry.start >= 3600000) {
      sends.set(ip, { start: now, count: 1 });
      if (sends.size > 10000) sends.clear();
      return true;
    }
    entry.count += 1;
    return entry.count <= config.feedbackPerHour;
  }

  const router = express.Router();

  router.post('/feedback', express.json({ limit: BODY_LIMIT }), (req, res) => {
    const report = parseFeedback(req.body);
    if (typeof report === 'string') return res.status(400).json({ error: report });
    if (!allowed(req.ip, Date.now())) {
      res.set('Retry-After', '3600');
      return res.status(429).json({ error: 'Too many reports, try again later' });
    }
    const account = auth.accountOf(req);
    const saved = db.saveFeedback({ ...report, userId: account ? account.id : null });
    if (config.feedbackEmail) {
      mailer.sendFeedback({ to: config.feedbackEmail, ...saved }).catch((err) => {
        console.error('[feedback] Could not email report', saved.id, err.message);
      });
    }
    res.status(201).json({ id: saved.id });
  });

  return { router };
}

module.exports = { createFeedback, parseFeedback };
