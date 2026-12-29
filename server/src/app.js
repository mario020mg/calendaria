// Builds the Express app: JSON API under `/api`, static website at `/`.
const fs = require('fs');
const path = require('path');
const express = require('express');
const Stripe = require('stripe');
const { openDatabase } = require('./db');
const { createPayments } = require('./payments');
const { createGooglePlay } = require('./googlePlay');
const { createEvents } = require('./events');
const { createAi } = require('./ai');
const { createAuth } = require('./auth');
const { createSync } = require('./sync');
const { createMailer } = require('./mailer');
const { createFeedback } = require('./feedback');

// `deps.db` / `deps.stripe` / `deps.fetch` / `deps.mailer` can be injected; by
// default the SQLite database at `config.databasePath` is opened, Stripe is
// created from the secret key (left `null` when no key is set, so payment
// routes answer 503), the AI provider is called with the global `fetch` and
// sign-in codes go out over SMTP.
function createApp(config, deps = {}) {
  const app = express();
  app.disable('x-powered-by');
  app.set('trust proxy', config.trustProxy);

  // One address per page for search engines: `www.` goes to the bare domain
  // of PUBLIC_URL (e.g. www.duastella.com -> duastella.com), path kept.
  const publicHost = new URL(config.publicUrl).host;
  app.use((req, res, next) => {
    if (req.headers.host === `www.${publicHost}`) {
      return res.redirect(301, config.publicUrl + req.originalUrl);
    }
    next();
  });

  const db = deps.db || openDatabase(config.databasePath);
  const stripe = deps.stripe !== undefined
    ? deps.stripe
    : (config.stripeSecretKey ? new Stripe(config.stripeSecretKey) : null);
  if (!stripe) {
    console.warn('[server] STRIPE_SECRET_KEY not set: payment routes are disabled');
  }
  const mailer = deps.mailer || createMailer(config);
  if (!mailer.configured) {
    console.warn('[server] SMTP_HOST not set: sign-in codes are only logged');
  }
  const auth = createAuth({ config, db, mailer, stripe, fetchImpl: deps.fetch });
  const payments = createPayments({ config, db, stripe, auth });
  const googlePlay = createGooglePlay({ config, db, auth, fetchImpl: deps.fetch });
  if (!googlePlay.configured) {
    console.warn('[server] GOOGLE_PLAY_SERVICE_ACCOUNT not set: Google Play purchases are disabled');
  }
  googlePlay.startSweep();
  auth.onAccountDelete(googlePlay.cancelFor);
  if (!config.eventsAiKey) {
    console.warn('[server] No AI API key set: event suggestions are disabled');
  }
  const events = createEvents({ config, db, auth, fetchImpl: deps.fetch });
  if (config.aiProvider === 'claude-cli') {
    console.warn(`[server] DuaStella AI runs on the Claude CLI, only for: ${config.aiCliEmails.join(', ') || 'nobody'}`);
  } else if (!config.aiKey) {
    console.warn('[server] No AI API key set: DuaStella AI (/api/ai) is disabled');
  }
  const ai = createAi({ config, db, auth, fetchImpl: deps.fetch, spawnImpl: deps.spawn });
  const sync = createSync({ config, db, auth });
  const feedback = createFeedback({ config, db, auth, mailer });

  const api = express.Router();
  // The webhook needs the raw body for signature checks, so it is registered
  // before the JSON parser.
  api.post('/webhook', express.raw({ type: '*/*' }), payments.webhook);
  // `/ai` parses its own, larger JSON bodies (images), so it also goes first.
  api.use(ai.router);
  // So does `/sync/push` (batches of encrypted records).
  api.use(sync.router);
  // And `/feedback` (its own, smaller limit).
  api.use(feedback.router);
  api.use(express.json());

  api.get('/health', (req, res) => {
    res.json({
      status: 'ok',
      uptime: Math.round(process.uptime()),
      timestamp: new Date().toISOString(),
    });
  });

  api.use(auth.router);
  api.use(payments.router);
  api.use(googlePlay.router);
  api.use(events.router);

  // Unknown API routes return JSON instead of falling through to the website.
  api.use((req, res) => {
    res.status(404).json({ error: 'Not found' });
  });

  app.use('/api', api);

  if (!fs.existsSync(config.websiteDir)) {
    console.warn(`[server] Website folder not found: ${config.websiteDir}`);
  }
  app.use(express.static(config.websiteDir, { extensions: ['html'] }));

  app.use((req, res) => {
    const notFoundPage = path.join(config.websiteDir, '404.html');
    if (fs.existsSync(notFoundPage)) {
      res.status(404).sendFile(notFoundPage);
    } else {
      res.status(404).type('text/plain').send('Not found');
    }
  });

  // eslint-disable-next-line no-unused-vars
  app.use((err, req, res, next) => {
    console.error('[server] Unhandled error:', err);
    const status = err.status || err.statusCode || 500;
    if (req.path.startsWith('/api')) {
      res.status(status).json({ error: status === 500 ? 'Internal server error' : err.message });
    } else {
      res.status(status).type('text/plain').send('Internal server error');
    }
  });

  return app;
}

module.exports = { createApp };
