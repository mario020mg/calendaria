// Accounts: sign-in with a 6-digit code sent by email (app), with email and
// password (website), or with Google (both).
//
//   POST   /api/auth/code     { email, language? }           -> 204, emails a code
//   POST   /api/auth/verify   { email, code, installId? }    -> { token, account }
//   POST   /api/auth/register { email, password, installId? } -> 201 { token, account }
//   POST   /api/auth/login    { email, password, installId? } -> { token, account }
//   POST   /api/auth/password/reset { email, code, password } -> { token, account }
//   POST   /api/auth/google   { idToken, installId? }        -> { token, account }
//   GET    /api/auth/config                                  -> { googleClientId }
//   GET    /api/auth/me       (Bearer token)                 -> { account, subscription }
//   POST   /api/auth/logout   (Bearer token)                 -> 204
//   DELETE /api/auth/account  (Bearer token)                 -> 204, deletes everything
//
// Signing in is optional in the app; buying Premium and event suggestions
// need it, so a purchase follows the person to any device. Codes are stored
// hashed, expire after CODE_TTL_MINUTES and allow MAX_ATTEMPTS guesses;
// passwords are stored as scrypt hashes; sessions are random bearer tokens,
// stored hashed.
//
// Registering with a password doesn't prove the email is yours, so it only
// works for an email with no account yet, and the account stays unverified.
// If someone later proves the email (code, Google or password reset), a
// password set by an unverified registration is dropped and its sessions
// end, so nobody can keep an account by registering someone else's email.
const crypto = require('crypto');
const express = require('express');

const CODE_TTL_MINUTES = 10;
const MAX_ATTEMPTS = 5;
const RESEND_AFTER_MS = 60 * 1000;
const SENDS_PER_HOUR = 5;
const SESSION_MAX_IDLE_MS = 365 * 86400000;
// Per-IP cap on code requests, so one client can't mail many addresses.
const IP_SENDS_PER_HOUR = 20;
const MIN_PASSWORD = 8;
const MAX_PASSWORD = 200;
// Failed password logins allowed per email, and per IP, every 15 minutes.
const LOGIN_FAILS_PER_EMAIL = 10;
const LOGIN_FAILS_PER_IP = 50;
const LOGIN_WINDOW_MS = 15 * 60000;

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const INSTALL_ID_PATTERN = /^[A-Za-z0-9._:-]{1,128}$/;

const asyncRoute = (fn) => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);

const sha256 = (text) => crypto.createHash('sha256').update(text).digest('hex');

function normalizeEmail(value) {
  if (typeof value !== 'string') return null;
  const email = value.trim().toLowerCase();
  return email.length <= 254 && EMAIL_PATTERN.test(email) ? email : null;
}

// `scrypt$<salt>$<hash>`, both base64url.
function hashPassword(password) {
  const salt = crypto.randomBytes(16);
  return new Promise((resolve, reject) => {
    crypto.scrypt(password, salt, 64, (err, key) => (err ? reject(err)
      : resolve(`scrypt$${salt.toString('base64url')}$${key.toString('base64url')}`)));
  });
}

function checkPassword(password, stored) {
  const [kind, salt, hash] = String(stored || '').split('$');
  // No stored hash: still spend the same time, so the answer doesn't tell
  // whether the email has an account.
  const saltBuf = kind === 'scrypt' && salt ? Buffer.from(salt, 'base64url') : crypto.randomBytes(16);
  return new Promise((resolve, reject) => {
    crypto.scrypt(password, saltBuf, 64, (err, key) => {
      if (err) return reject(err);
      if (kind !== 'scrypt' || !hash) return resolve(false);
      const expected = Buffer.from(hash, 'base64url');
      resolve(expected.length === key.length && crypto.timingSafeEqual(expected, key));
    });
  });
}

function validPassword(value) {
  return typeof value === 'string' && value.length >= MIN_PASSWORD && value.length <= MAX_PASSWORD;
}

function publicAccount(account) {
  return { id: account.id, email: account.email };
}

function bearerToken(req) {
  const header = req.headers.authorization || '';
  const match = header.match(/^Bearer\s+([A-Za-z0-9_-]{20,200})$/);
  return match ? match[1] : null;
}

function createAuth({ config, db, mailer, stripe, fetchImpl }) {
  const doFetch = fetchImpl || fetch;

  // A new session token for [account]. Premium bought on this install before
  // signing in moves to the account.
  function startSession(account, installId) {
    if (typeof installId === 'string' && INSTALL_ID_PATTERN.test(installId)
      && !installId.startsWith('acc_')) {
      db.claimInstall(installId, account.id);
    }
    const token = crypto.randomBytes(32).toString('base64url');
    db.createSession(sha256(token), account.id);
    return { token, account: publicAccount(account) };
  }

  // A proven email (code or Google) signs in: the account, created on first
  // sign-in, is marked verified. A password from an unverified registration
  // is dropped, and that registration's sessions end.
  function signIn(email, installId) {
    const account = db.findOrCreateAccount(email);
    if (account.password_hash && !account.verified_at) {
      db.setPassword(account.id, null);
      db.deleteSessionsOf(account.id);
    }
    db.markAccountVerified(account.id);
    return startSession(account, installId);
  }

  // Checks a 6-digit code for [email] and uses it up. Null when it is
  // right, else the error to answer.
  function useCode(email, rawCode) {
    const code = typeof rawCode === 'string' ? rawCode.replace(/\s+/g, '') : '';
    if (!email || !/^\d{6}$/.test(code)) return { status: 400, error: 'Invalid email or code' };
    const row = db.getLoginCode(email);
    if (!row || row.expires_at < Date.now()) return { status: 400, error: 'Invalid or expired code' };
    if (row.attempts >= MAX_ATTEMPTS) return { status: 429, error: 'Too many attempts, ask for a new code' };
    const expected = Buffer.from(row.code_hash, 'hex');
    const given = Buffer.from(sha256(`${email}:${code}`), 'hex');
    if (!crypto.timingSafeEqual(expected, given)) {
      db.countLoginCodeAttempt(email);
      return { status: 400, error: 'Invalid or expired code' };
    }
    db.deleteLoginCode(email);
    return null;
  }

  // Failed password logins, per email and per IP, in a 15-minute window.
  const loginFails = new Map();
  function failCount(key, now) {
    const entry = loginFails.get(key);
    return entry && now - entry.start < LOGIN_WINDOW_MS ? entry.count : 0;
  }
  function countFail(key, now) {
    const entry = loginFails.get(key);
    if (!entry || now - entry.start >= LOGIN_WINDOW_MS) {
      loginFails.set(key, { start: now, count: 1 });
      if (loginFails.size > 10000) loginFails.clear();
    } else {
      entry.count += 1;
    }
  }

  // The signed-in account for this request, or null.
  function accountOf(req) {
    const token = bearerToken(req);
    return token ? db.getSessionAccount(sha256(token), SESSION_MAX_IDLE_MS) : null;
  }

  // Route guard: sets `req.account` or answers 401.
  function requireAccount(req, res, next) {
    const account = accountOf(req);
    if (!account) return res.status(401).json({ error: 'Sign in required' });
    req.account = account;
    next();
  }

  const ipSends = new Map();
  function ipAllowed(ip, now) {
    const entry = ipSends.get(ip);
    if (!entry || now - entry.start > 3600000) {
      ipSends.set(ip, { start: now, count: 1 });
      if (ipSends.size > 10000) ipSends.clear();
      return true;
    }
    entry.count += 1;
    return entry.count <= IP_SENDS_PER_HOUR;
  }

  const router = express.Router();

  router.post('/auth/code', asyncRoute(async (req, res) => {
    const body = req.body || {};
    const email = normalizeEmail(body.email);
    if (!email) return res.status(400).json({ error: 'Invalid email' });
    if (!mailer.configured && config.nodeEnv === 'production') {
      return res.status(503).json({ error: 'Email is not configured on this server' });
    }
    const now = Date.now();
    const previous = db.getLoginCode(email);
    if (previous && now - previous.sent_at < RESEND_AFTER_MS) {
      return res.status(429).json({ error: 'Wait a minute before asking for another code' });
    }
    const sameWindow = previous && now - previous.window_start < 3600000;
    const windowSends = sameWindow ? previous.window_sends + 1 : 1;
    if (windowSends > SENDS_PER_HOUR || !ipAllowed(req.ip, now)) {
      return res.status(429).json({ error: 'Too many codes requested, try again later' });
    }

    const code = String(crypto.randomInt(0, 1000000)).padStart(6, '0');
    db.saveLoginCode({
      email,
      codeHash: sha256(`${email}:${code}`),
      expiresAt: now + CODE_TTL_MINUTES * 60000,
      now,
      windowStart: sameWindow ? previous.window_start : now,
      windowSends,
    });
    const language = typeof body.language === 'string' ? body.language.toLowerCase().slice(0, 2) : 'en';
    try {
      await mailer.sendLoginCode({ email, code, minutes: CODE_TTL_MINUTES, language });
    } catch (err) {
      db.deleteLoginCode(email);
      console.error('[auth] Could not send the code email:', err.message);
      return res.status(502).json({ error: 'Could not send the email' });
    }
    res.status(204).end();
  }));

  router.post('/auth/verify', (req, res) => {
    const body = req.body || {};
    const email = normalizeEmail(body.email);
    const failure = useCode(email, body.code);
    if (failure) return res.status(failure.status).json({ error: failure.error });
    res.json(signIn(email, body.installId));
  });

  router.post('/auth/register', asyncRoute(async (req, res) => {
    const body = req.body || {};
    const email = normalizeEmail(body.email);
    if (!email) return res.status(400).json({ error: 'Invalid email' });
    if (!validPassword(body.password)) {
      return res.status(400).json({ error: `Password must have ${MIN_PASSWORD} to ${MAX_PASSWORD} characters` });
    }
    if (db.getAccountByEmail(email)) {
      return res.status(409).json({ error: 'An account with this email already exists' });
    }
    const account = db.createAccountWithPassword(email, await hashPassword(body.password));
    if (!account) return res.status(409).json({ error: 'An account with this email already exists' });
    res.status(201).json(startSession(account, body.installId));
  }));

  router.post('/auth/login', asyncRoute(async (req, res) => {
    const body = req.body || {};
    const email = normalizeEmail(body.email);
    const password = typeof body.password === 'string' ? body.password : '';
    if (!email || !password || password.length > MAX_PASSWORD) {
      return res.status(401).json({ error: 'Wrong email or password' });
    }
    const now = Date.now();
    const emailKey = `e:${email}`;
    const ipKey = `i:${req.ip}`;
    if (failCount(emailKey, now) >= LOGIN_FAILS_PER_EMAIL || failCount(ipKey, now) >= LOGIN_FAILS_PER_IP) {
      return res.status(429).json({ error: 'Too many attempts, try again later' });
    }
    const account = db.getAccountByEmail(email);
    const ok = await checkPassword(password, account && account.password_hash);
    if (!account || !ok) {
      countFail(emailKey, now);
      countFail(ipKey, now);
      return res.status(401).json({ error: 'Wrong email or password' });
    }
    loginFails.delete(emailKey);
    res.json(startSession(account, body.installId));
  }));

  // Sets a new password with a code from POST /auth/code. This proves the
  // email, so it also works for accounts that never had a password, and it
  // signs out every other session.
  router.post('/auth/password/reset', asyncRoute(async (req, res) => {
    const body = req.body || {};
    const email = normalizeEmail(body.email);
    if (!validPassword(body.password)) {
      return res.status(400).json({ error: `Password must have ${MIN_PASSWORD} to ${MAX_PASSWORD} characters` });
    }
    const failure = useCode(email, body.code);
    if (failure) return res.status(failure.status).json({ error: failure.error });
    const passwordHash = await hashPassword(body.password);
    const account = db.findOrCreateAccount(email);
    db.markAccountVerified(account.id);
    db.deleteSessionsOf(account.id);
    db.setPassword(account.id, passwordHash);
    res.json(startSession(account, body.installId));
  }));

  // What the website needs to show the Google button.
  router.get('/auth/config', (req, res) => {
    res.json({ googleClientId: config.googleWebClientId || null });
  });

  // Sign in with Google: the app sends the ID token Google gave it. Google
  // checks the signature (tokeninfo); we check it was issued for one of our
  // OAuth clients (GOOGLE_CLIENT_IDS) and the email is verified.
  router.post('/auth/google', asyncRoute(async (req, res) => {
    const body = req.body || {};
    if (!config.googleClientIds.length) {
      return res.status(503).json({ error: 'Google sign-in is not configured on this server' });
    }
    if (typeof body.idToken !== 'string' || body.idToken.length > 4096) {
      return res.status(400).json({ error: 'Invalid idToken' });
    }
    let info;
    try {
      const r = await doFetch(`https://oauth2.googleapis.com/tokeninfo?id_token=${encodeURIComponent(body.idToken)}`);
      if (!r.ok) return res.status(401).json({ error: 'Invalid Google token' });
      info = await r.json();
    } catch (err) {
      console.error('[auth] Google token check failed:', err.message);
      return res.status(502).json({ error: 'Could not reach Google' });
    }
    const issuerOk = ['accounts.google.com', 'https://accounts.google.com'].includes(info.iss);
    const audienceOk = config.googleClientIds.includes(info.aud);
    const verified = info.email_verified === true || info.email_verified === 'true';
    const notExpired = Number(info.exp) * 1000 > Date.now();
    const email = normalizeEmail(info.email);
    if (!issuerOk || !audienceOk || !verified || !notExpired || !email) {
      return res.status(401).json({ error: 'Invalid Google token' });
    }
    res.json(signIn(email, body.installId));
  }));

  router.get('/auth/me', requireAccount, (req, res) => {
    res.json({
      account: publicAccount(req.account),
      subscription: db.getSubscriptionStatus(req.account.id),
    });
  });

  router.post('/auth/logout', (req, res) => {
    const token = bearerToken(req);
    if (token) db.deleteSession(sha256(token));
    res.status(204).end();
  });

  // Other modules' clean-up before an account goes (Google Play: stop renewals).
  const deleteHooks = [];
  const onAccountDelete = (fn) => deleteHooks.push(fn);

  // Required by the app stores for apps with accounts. A running Stripe or
  // Google Play subscription is cancelled first, so the person is never
  // charged again.
  router.delete('/auth/account', requireAccount, asyncRoute(async (req, res) => {
    for (const hook of deleteHooks) await hook(req.account.id);
    const subscription = db.raw
      .prepare('SELECT stripe_subscription_id, status FROM subscriptions WHERE user_id = ?')
      .get(req.account.id);
    if (subscription && subscription.stripe_subscription_id
      && !['canceled', 'incomplete_expired'].includes(subscription.status)) {
      if (!stripe) {
        return res.status(503).json({ error: 'Payments are not configured; cannot cancel the subscription' });
      }
      try {
        await stripe.subscriptions.cancel(subscription.stripe_subscription_id);
      } catch (err) {
        if (err.code !== 'resource_missing') throw err;
      }
    }
    db.deleteAccount(req.account.id);
    res.status(204).end();
  }));

  return { router, accountOf, requireAccount, onAccountDelete };
}

module.exports = { createAuth, normalizeEmail };
