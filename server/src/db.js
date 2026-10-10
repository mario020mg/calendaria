// SQLite persistence for Stripe customers and each user's subscription.
// One `subscriptions` row per user holds their current plan and status.
// `event_searches` has one row per event-suggestion search, for the quota.
// `accounts`, `login_codes` and `sessions` back sign-in (see auth.js); a
// user's id is their account id (`acc_<uuid>`).
const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const Database = require('better-sqlite3');

// Subscription statuses that grant Premium (Stripe's names).
const PREMIUM_STATUSES = new Set(['active', 'trialing']);

function openDatabase(databasePath) {
  if (databasePath !== ':memory:') {
    fs.mkdirSync(path.dirname(databasePath), { recursive: true });
  }
  const db = new Database(databasePath);
  db.pragma('journal_mode = WAL');
  db.exec(`
    CREATE TABLE IF NOT EXISTS customers (
      user_id            TEXT PRIMARY KEY,
      stripe_customer_id TEXT NOT NULL UNIQUE,
      email              TEXT,
      created_at         TEXT NOT NULL
    );
    CREATE TABLE IF NOT EXISTS subscriptions (
      user_id                TEXT PRIMARY KEY,
      plan_id                TEXT NOT NULL,
      status                 TEXT NOT NULL,
      stripe_customer_id     TEXT,
      stripe_subscription_id TEXT UNIQUE,
      current_period_end     INTEGER,
      updated_at             TEXT NOT NULL
    );
    CREATE TABLE IF NOT EXISTS event_searches (
      id         INTEGER PRIMARY KEY AUTOINCREMENT,
      user_id    TEXT NOT NULL,
      created_at INTEGER NOT NULL
    );
    CREATE INDEX IF NOT EXISTS event_searches_user_time
      ON event_searches (user_id, created_at);
    CREATE TABLE IF NOT EXISTS accounts (
      id          TEXT PRIMARY KEY,
      email       TEXT NOT NULL UNIQUE,
      created_at  TEXT NOT NULL,
      verified_at TEXT
    );
    CREATE TABLE IF NOT EXISTS login_codes (
      email        TEXT PRIMARY KEY,
      code_hash    TEXT NOT NULL,
      expires_at   INTEGER NOT NULL,
      attempts     INTEGER NOT NULL DEFAULT 0,
      sent_at      INTEGER NOT NULL,
      window_start INTEGER NOT NULL,
      window_sends INTEGER NOT NULL
    );
    CREATE TABLE IF NOT EXISTS sessions (
      token_hash   TEXT PRIMARY KEY,
      account_id   TEXT NOT NULL,
      created_at   INTEGER NOT NULL,
      last_used_at INTEGER NOT NULL
    );
    CREATE INDEX IF NOT EXISTS sessions_account ON sessions (account_id);
  `);
  // Email + password sign-in (website): added to databases created before it.
  const accountColumns = db.prepare('PRAGMA table_info(accounts)').all().map((c) => c.name);
  if (!accountColumns.includes('password_hash')) {
    db.exec('ALTER TABLE accounts ADD COLUMN password_hash TEXT');
  }

  const stmts = {
    getCustomer: db.prepare('SELECT * FROM customers WHERE user_id = ?'),
    upsertCustomer: db.prepare(`
      INSERT INTO customers (user_id, stripe_customer_id, email, created_at)
      VALUES (@userId, @stripeCustomerId, @email, @now)
      ON CONFLICT(user_id) DO UPDATE SET
        stripe_customer_id = excluded.stripe_customer_id,
        email = COALESCE(excluded.email, customers.email)
    `),
    getSubscription: db.prepare('SELECT * FROM subscriptions WHERE user_id = ?'),
    getBySubscriptionId: db.prepare(
      'SELECT * FROM subscriptions WHERE stripe_subscription_id = ?'
    ),
    upsertSubscription: db.prepare(`
      INSERT INTO subscriptions (user_id, plan_id, status, stripe_customer_id,
        stripe_subscription_id, current_period_end, updated_at)
      VALUES (@userId, @planId, @status, @stripeCustomerId,
        @stripeSubscriptionId, @currentPeriodEnd, @now)
      ON CONFLICT(user_id) DO UPDATE SET
        plan_id = excluded.plan_id,
        status = excluded.status,
        stripe_customer_id = COALESCE(excluded.stripe_customer_id, subscriptions.stripe_customer_id),
        stripe_subscription_id = excluded.stripe_subscription_id,
        current_period_end = excluded.current_period_end,
        updated_at = excluded.updated_at
    `),
    countSearchesSince: db.prepare(
      'SELECT COUNT(*) AS used, MIN(created_at) AS oldest FROM event_searches WHERE user_id = ? AND created_at > ?'
    ),
    insertSearch: db.prepare('INSERT INTO event_searches (user_id, created_at) VALUES (?, ?)'),
    deleteSearch: db.prepare('DELETE FROM event_searches WHERE id = ?'),

    getAccount: db.prepare('SELECT * FROM accounts WHERE id = ?'),
    getAccountByEmail: db.prepare('SELECT * FROM accounts WHERE email = ?'),
    insertAccount: db.prepare(
      'INSERT INTO accounts (id, email, created_at) VALUES (?, ?, ?)'
    ),
    markVerified: db.prepare(
      'UPDATE accounts SET verified_at = COALESCE(verified_at, ?) WHERE id = ?'
    ),
    deleteAccount: db.prepare('DELETE FROM accounts WHERE id = ?'),
    setPassword: db.prepare('UPDATE accounts SET password_hash = ? WHERE id = ?'),

    getLoginCode: db.prepare('SELECT * FROM login_codes WHERE email = ?'),
    upsertLoginCode: db.prepare(`
      INSERT INTO login_codes (email, code_hash, expires_at, attempts, sent_at, window_start, window_sends)
      VALUES (@email, @codeHash, @expiresAt, 0, @now, @windowStart, @windowSends)
      ON CONFLICT(email) DO UPDATE SET
        code_hash = excluded.code_hash,
        expires_at = excluded.expires_at,
        attempts = 0,
        sent_at = excluded.sent_at,
        window_start = excluded.window_start,
        window_sends = excluded.window_sends
    `),
    countCodeAttempt: db.prepare(
      'UPDATE login_codes SET attempts = attempts + 1 WHERE email = ?'
    ),
    deleteLoginCode: db.prepare('DELETE FROM login_codes WHERE email = ?'),

    insertSession: db.prepare(
      'INSERT INTO sessions (token_hash, account_id, created_at, last_used_at) VALUES (?, ?, ?, ?)'
    ),
    getSession: db.prepare('SELECT * FROM sessions WHERE token_hash = ?'),
    touchSession: db.prepare('UPDATE sessions SET last_used_at = ? WHERE token_hash = ?'),
    deleteSession: db.prepare('DELETE FROM sessions WHERE token_hash = ?'),
    deleteSessionsOf: db.prepare('DELETE FROM sessions WHERE account_id = ?'),

    moveSubscription: db.prepare('UPDATE subscriptions SET user_id = ? WHERE user_id = ?'),
    moveCustomer: db.prepare('UPDATE customers SET user_id = ? WHERE user_id = ?'),
    moveSearches: db.prepare('UPDATE event_searches SET user_id = ? WHERE user_id = ?'),
    deleteSubscriptionOf: db.prepare('DELETE FROM subscriptions WHERE user_id = ?'),
    deleteCustomerOf: db.prepare('DELETE FROM customers WHERE user_id = ?'),
    deleteSearchesOf: db.prepare('DELETE FROM event_searches WHERE user_id = ?'),
  };

  // Moves what an anonymous install bought before signing in (from before
  // accounts existed) to the account, unless the account already has a plan.
  const claimInstall = db.transaction((installId, accountId) => {
    const own = stmts.getSubscription.get(accountId);
    const theirs = stmts.getSubscription.get(installId);
    if (!theirs || (own && isPremiumRow(own))) return false;
    if (own) stmts.deleteSubscriptionOf.run(accountId);
    stmts.moveSubscription.run(accountId, installId);
    if (!stmts.getCustomer.get(accountId)) stmts.moveCustomer.run(accountId, installId);
    stmts.moveSearches.run(accountId, installId);
    return true;
  });

  const deleteAccountData = db.transaction((accountId) => {
    stmts.deleteSessionsOf.run(accountId);
    stmts.deleteSubscriptionOf.run(accountId);
    stmts.deleteCustomerOf.run(accountId);
    stmts.deleteSearchesOf.run(accountId);
    stmts.deleteAccount.run(accountId);
  });

  // Checks the quota and records the search in one transaction, so concurrent
  // requests can't both take the last slot.
  const consumeSearch = db.transaction((userId, limit, periodMs, now) => {
    const { used, oldest } = stmts.countSearchesSince.get(userId, now - periodMs);
    if (used >= limit) {
      return { allowed: false, used, limit, resetAt: new Date(oldest + periodMs).toISOString() };
    }
    const { lastInsertRowid } = stmts.insertSearch.run(userId, now);
    return { allowed: true, used: used + 1, limit, searchId: Number(lastInsertRowid) };
  });

  function isPremiumRow(row) {
    if (!row || !PREMIUM_STATUSES.has(row.status)) return false;
    if (row.plan_id === 'lifetime') return true;
    return row.current_period_end == null || row.current_period_end * 1000 > Date.now();
  }

  return {
    raw: db,

    getCustomer(userId) {
      return stmts.getCustomer.get(userId) || null;
    },

    saveCustomer({ userId, stripeCustomerId, email = null }) {
      stmts.upsertCustomer.run({
        userId,
        stripeCustomerId,
        email,
        now: new Date().toISOString(),
      });
    },

    findUserIdBySubscriptionId(stripeSubscriptionId) {
      const row = stmts.getBySubscriptionId.get(stripeSubscriptionId);
      return row ? row.user_id : null;
    },

    // Saves the user's current plan. A paid lifetime plan is never replaced
    // by a recurring subscription's later updates (e.g. its cancellation),
    // and an older subscription ending doesn't overwrite a newer active one.
    saveSubscription({
      userId,
      planId,
      status,
      stripeCustomerId = null,
      stripeSubscriptionId = null,
      currentPeriodEnd = null,
    }) {
      const existing = stmts.getSubscription.get(userId);
      if (existing && existing.plan_id === 'lifetime' && isPremiumRow(existing) && planId !== 'lifetime') {
        return false;
      }
      if (
        existing
        && existing.stripe_subscription_id
        && stripeSubscriptionId
        && existing.stripe_subscription_id !== stripeSubscriptionId
        && isPremiumRow(existing)
        && !PREMIUM_STATUSES.has(status)
      ) {
        return false;
      }
      stmts.upsertSubscription.run({
        userId,
        planId,
        status,
        stripeCustomerId,
        stripeSubscriptionId,
        currentPeriodEnd,
        now: new Date().toISOString(),
      });
      return true;
    },

    // `{ userId, premium, plan, status, currentPeriodEnd }` for the status API.
    getSubscriptionStatus(userId) {
      const row = stmts.getSubscription.get(userId);
      return {
        userId,
        premium: isPremiumRow(row),
        plan: row ? row.plan_id : null,
        status: row ? row.status : null,
        currentPeriodEnd: row && row.current_period_end
          ? new Date(row.current_period_end * 1000).toISOString()
          : null,
      };
    },

    // Event-suggestion quota: at most `limit` searches per user in any rolling
    // `periodMs` window. Returns `{ allowed, used, limit, searchId?, resetAt? }`.
    consumeEventSearch(userId, { limit, periodMs }) {
      return consumeSearch(userId, limit, periodMs, Date.now());
    },

    // Gives a search back when it failed on our side (e.g. the AI call errored).
    refundEventSearch(searchId) {
      stmts.deleteSearch.run(searchId);
    },

    // --- Accounts (sign-in by emailed code; see auth.js) -------------------

    getAccount(id) {
      return stmts.getAccount.get(id) || null;
    },

    getAccountByEmail(email) {
      return stmts.getAccountByEmail.get(email) || null;
    },

    // The account for `email`, created (unverified) if there is none yet.
    findOrCreateAccount(email) {
      const existing = stmts.getAccountByEmail.get(email);
      if (existing) return existing;
      const id = `acc_${crypto.randomUUID()}`;
      stmts.insertAccount.run(id, email, new Date().toISOString());
      return stmts.getAccount.get(id);
    },

    markAccountVerified(id) {
      stmts.markVerified.run(new Date().toISOString(), id);
    },

    // A new, unverified account with a password (website registration).
    // Null when the email already has an account.
    createAccountWithPassword(email, passwordHash) {
      if (stmts.getAccountByEmail.get(email)) return null;
      const id = `acc_${crypto.randomUUID()}`;
      stmts.insertAccount.run(id, email, new Date().toISOString());
      stmts.setPassword.run(passwordHash, id);
      return stmts.getAccount.get(id);
    },

    // `null` removes the password (the account then signs in by code or Google).
    setPassword(id, passwordHash) {
      stmts.setPassword.run(passwordHash, id);
    },

    // Signs the account out everywhere.
    deleteSessionsOf(accountId) {
      stmts.deleteSessionsOf.run(accountId);
    },

    getLoginCode(email) {
      return stmts.getLoginCode.get(email) || null;
    },

    saveLoginCode({ email, codeHash, expiresAt, now, windowStart, windowSends }) {
      stmts.upsertLoginCode.run({ email, codeHash, expiresAt, now, windowStart, windowSends });
    },

    countLoginCodeAttempt(email) {
      stmts.countCodeAttempt.run(email);
    },

    deleteLoginCode(email) {
      stmts.deleteLoginCode.run(email);
    },

    createSession(tokenHash, accountId) {
      const now = Date.now();
      stmts.insertSession.run(tokenHash, accountId, now, now);
    },

    // The session's account, or null. Sessions unused for `maxIdleMs` expire.
    getSessionAccount(tokenHash, maxIdleMs) {
      const session = stmts.getSession.get(tokenHash);
      if (!session) return null;
      const now = Date.now();
      if (now - session.last_used_at > maxIdleMs) {
        stmts.deleteSession.run(tokenHash);
        return null;
      }
      const account = stmts.getAccount.get(session.account_id);
      if (!account) return null;
      // Written at most once an hour, not on every request.
      if (now - session.last_used_at > 3600000) stmts.touchSession.run(now, tokenHash);
      return account;
    },

    deleteSession(tokenHash) {
      stmts.deleteSession.run(tokenHash);
    },

    claimInstall(installId, accountId) {
      return claimInstall(installId, accountId);
    },

    // Removes the account and everything stored for it.
    deleteAccount(accountId) {
      deleteAccountData(accountId);
    },

    close() {
      db.close();
    },
  };
}

module.exports = { openDatabase };
