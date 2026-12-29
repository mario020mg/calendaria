// Loads configuration from environment variables (and `server/.env` if present).
// Every variable is documented in `server/.env.example`.
const path = require('path');
const { readServiceAccount } = require('./googlePlay');

require('dotenv').config({ path: path.join(__dirname, '..', '.env') });

const serverRoot = path.join(__dirname, '..');

function resolveFromServerRoot(value, fallback) {
  const raw = value && value.trim() ? value.trim() : fallback;
  return path.isAbsolute(raw) ? raw : path.resolve(serverRoot, raw);
}

function positiveInt(value, fallback) {
  const parsed = Number.parseInt(value, 10);
  return parsed > 0 ? parsed : fallback;
}

const eventsAiProvider = (process.env.EVENTS_AI_PROVIDER || 'anthropic').trim().toLowerCase() === 'openai'
  ? 'openai'
  : 'anthropic';

// `claude-cli`: the signed-in Claude Code CLI on this machine (a personal
// subscription), for testing by the accounts in AI_CLI_EMAILS only.
const aiProvider = (() => {
  const p = (process.env.AI_PROVIDER || eventsAiProvider).trim().toLowerCase();
  return p === 'openai' || p === 'claude-cli' ? p : 'anthropic';
})();

const config = {
  nodeEnv: process.env.NODE_ENV || 'development',
  port: Number.parseInt(process.env.PORT, 10) || 3000,
  // Public base URL of the site, used to build absolute redirect URLs.
  publicUrl: (process.env.PUBLIC_URL || 'http://localhost:3000').replace(/\/+$/, ''),
  // Folder with the static website served at `/`.
  websiteDir: resolveFromServerRoot(process.env.WEBSITE_DIR, '../website'),
  // Payment provider secrets (used by the payment routes).
  stripeSecretKey: process.env.STRIPE_SECRET_KEY || '',
  stripeWebhookSecret: process.env.STRIPE_WEBHOOK_SECRET || '',
  // Google Play Billing (googlePlay.js): the app's package, a service
  // account with access to it in Play Console (JSON, or a path to it), the
  // subscription product IDs, and the secret in the Pub/Sub push URL for
  // real-time notifications. Without the service account the routes answer 503.
  googlePlayPackage: (process.env.GOOGLE_PLAY_PACKAGE || 'com.duastella.app').trim(),
  googlePlayServiceAccount: readServiceAccount(process.env.GOOGLE_PLAY_SERVICE_ACCOUNT),
  googlePlayProductMonthly: (process.env.GOOGLE_PLAY_PRODUCT_MONTHLY || 'premium_monthly').trim(),
  googlePlayProductYearly: (process.env.GOOGLE_PLAY_PRODUCT_YEARLY || 'premium_yearly').trim(),
  googlePlayRtdnToken: (process.env.GOOGLE_PLAY_RTDN_TOKEN || '').trim(),
  // AI provider used for event suggestions (`anthropic` or `openai`), with its
  // server-side API key and model. Without a key the route answers 503.
  eventsAiProvider: eventsAiProvider,
  eventsAiKey: process.env.EVENTS_AI_API_KEY
    || (eventsAiProvider === 'openai' ? process.env.OPENAI_API_KEY : process.env.ANTHROPIC_API_KEY)
    || '',
  eventsAiModel: process.env.EVENTS_AI_MODEL
    || (eventsAiProvider === 'openai' ? 'gpt-5' : 'claude-sonnet-5-5'),
  eventsAiTimeoutMs: positiveInt(process.env.EVENTS_AI_TIMEOUT_MS, 120000),
  // Max web searches the AI may run per suggestion request (Anthropic only).
  eventsMaxWebSearches: positiveInt(process.env.EVENTS_MAX_WEB_SEARCHES, 5),
  // How many days ahead to look for events.
  // Races, exams and fairs are announced months ahead.
  eventsHorizonDays: positiveInt(process.env.EVENTS_HORIZON_DAYS, 180),
  // Each suggested event's link is checked before it is returned: per-request
  // timeout, and how many links are checked at once.
  eventsLinkTimeoutMs: positiveInt(process.env.EVENTS_LINK_TIMEOUT_MS, 5000),
  eventsLinkConcurrency: positiveInt(process.env.EVENTS_LINK_CONCURRENCY, 5),
  // Event suggestions are Premium-only, capped at this many searches per user
  // in any rolling window of this many days.
  eventsSearchLimit: positiveInt(process.env.EVENTS_SEARCH_LIMIT, 10),
  eventsSearchPeriodDays: positiveInt(process.env.EVENTS_SEARCH_PERIOD_DAYS, 7),
  // DuaStella AI (`POST /api/ai`, Premium): the provider, key and model the
  // app's AI calls use when the user picks "IA de DuaStella". The key falls
  // back to the event suggestions' one. Without a key the route answers 503.
  aiProvider: aiProvider,
  aiKey: process.env.AI_API_KEY
    || (aiProvider === eventsAiProvider ? process.env.EVENTS_AI_API_KEY : '')
    || (aiProvider === 'openai' ? process.env.OPENAI_API_KEY : process.env.ANTHROPIC_API_KEY)
    || '',
  aiModel: process.env.AI_MODEL
    || (aiProvider === 'openai' ? 'gpt-5' : aiProvider === 'claude-cli' ? 'claude-haiku-5-5' : 'claude-sonnet-5-5'),
  // With AI_PROVIDER=claude-cli: the only accounts (emails, comma-separated)
  // whose AI calls run on it. Everyone else gets 503, as with no key. The
  // CLI signs in with CLAUDE_CODE_OAUTH_TOKEN (from `claude setup-token`).
  aiCliEmails: (process.env.AI_CLI_EMAILS || '')
    .split(',').map((s) => s.trim().toLowerCase()).filter(Boolean),
  // How many CLI calls run at once; the rest wait their turn.
  aiCliConcurrency: positiveInt(process.env.AI_CLI_CONCURRENCY, 6),
  // Under the app's own 120 s, so the app gets the server's answer.
  aiTimeoutMs: positiveInt(process.env.AI_TIMEOUT_MS, 110000),
  // Encrypted sync (sync.js): ciphertext stored per account, and push/pull
  // requests allowed per account per minute.
  syncMaxAccountBytes: positiveInt(process.env.SYNC_MAX_ACCOUNT_MB, 50) * 1024 * 1024,
  syncRequestsPerMinute: positiveInt(process.env.SYNC_REQUESTS_PER_MINUTE, 120),
  // SMTP server for the sign-in code emails. Without a host, codes are only
  // logged (development); in production, sign-in then answers 503.
  smtpHost: (process.env.SMTP_HOST || '').trim(),
  smtpPort: positiveInt(process.env.SMTP_PORT, 587),
  smtpUser: process.env.SMTP_USER || '',
  smtpPass: process.env.SMTP_PASS || '',
  mailFrom: process.env.MAIL_FROM || 'Calendaria Duastella <no-reply@duastella.com>',
  // Feedback (`POST /api/feedback`): reports allowed per client IP per hour,
  // and the admin address each report is emailed to (empty = only stored).
  feedbackPerHour: positiveInt(process.env.FEEDBACK_PER_HOUR, 10),
  feedbackEmail: (process.env.FEEDBACK_EMAIL || '').trim(),
  // OAuth client IDs whose Google ID tokens are accepted (comma-separated):
  // the Web client the Android app passes as serverClientId, and the iOS
  // client. Empty = Google sign-in off (503).
  googleClientIds: [...new Set((process.env.GOOGLE_CLIENT_IDS || '')
    .split(',').concat(process.env.GOOGLE_WEB_CLIENT_ID || '')
    .map((s) => s.trim()).filter(Boolean))],
  // OAuth Web client ID for the website's "Sign in with Google" button (its
  // Authorized JavaScript origins must include PUBLIC_URL). Also accepted
  // above. Empty = the website hides the button.
  googleWebClientId: (process.env.GOOGLE_WEB_CLIENT_ID || '').trim(),
  // Which proxies in front of the server to trust for the client's IP
  // (Express `trust proxy`). The default trusts private networks, e.g. a
  // reverse proxy on the same machine or Docker network.
  trustProxy: process.env.TRUST_PROXY || 'loopback, linklocal, uniquelocal',
  // SQLite file storing customers and subscriptions.
  databasePath: process.env.DATABASE_PATH === ':memory:'
    ? ':memory:'
    : resolveFromServerRoot(process.env.DATABASE_PATH, './data/calendaria.sqlite'),
};

module.exports = config;
