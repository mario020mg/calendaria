// SQLite persistence for Stripe customers and each user's subscription.
// One `subscriptions` row per user holds their current plan and status,
// bought through Stripe (`stripe_subscription_id`) or Google Play
// (`google_purchase_token`, see googlePlay.js).
// `event_searches` has one row per event-suggestion search, for the quota.
// `accounts`, `login_codes` and `sessions` back sign-in (see auth.js); a
// user's id is their account id (`acc_<uuid>`). `demo_uses` holds a hash of
// each email that used its free demo call (ai.js); it outlives the account.
// `sync_records` holds each account's end-to-end encrypted sync blobs
// (sync.js): an opaque record id, its change time, device id, nonce and
// ciphertext, and no plaintext of the person's data. `feedback` holds the
// reports sent from the app's Settings (feedback.js), with the account id
// when the sender was signed in.
const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const Database = require('better-sqlite3');

// Subscription statuses that grant Premium (Stripe's names).
const PREMIUM_STATUSES = new Set(['active', 'trialing']);

// Thrown inside the sync push transaction to roll it back.
class SyncLimitError extends Error {}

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
    CREATE TABLE IF NOT EXISTS demo_uses (
      email_hash TEXT PRIMARY KEY,
      created_at INTEGER NOT NULL
    );
    CREATE TABLE IF NOT EXISTS sync_records (
      seq         INTEGER PRIMARY KEY AUTOINCREMENT,
      account_id  TEXT NOT NULL,
      record_id   TEXT NOT NULL,
      updated_at  INTEGER NOT NULL,
      device_id   TEXT NOT NULL,
      nonce       TEXT NOT NULL,
      ciphertext  TEXT NOT NULL,
      received_at INTEGER NOT NULL,
      UNIQUE (account_id, record_id)
    );
    CREATE INDEX IF NOT EXISTS sync_records_account_seq
      ON sync_records (account_id, seq);
    CREATE TABLE IF NOT EXISTS feedback (
      id         INTEGER PRIMARY KEY AUTOINCREMENT,
      type       TEXT NOT NULL,
      message    TEXT NOT NULL,
      email      TEXT,
      user_id    TEXT,
      app        TEXT,
      device     TEXT,
      settings   TEXT,
      created_at TEXT NOT NULL
    );
  `);
  // Email + password sign-in (website): added to databases created before it.
  const accountColumns = db.prepare('PRAGMA table_info(accounts)').all().map((c) => c.name);
  if (!accountColumns.includes('password_hash')) {
    db.exec('ALTER TABLE accounts ADD COLUMN password_hash TEXT');
  }
  // Google Play Billing (googlePlay.js): added to databases created before it.
  const subscriptionColumns = db.prepare('PRAGMA table_info(subscriptions)').all().map((c) => c.name);
  if (!subscriptionColumns.includes('google_purchase_token')) {
    db.exec('ALTER TABLE subscriptions ADD COLUMN google_purchase_token TEXT');
  }
  db.exec(`CREATE UNIQUE INDEX IF NOT EXISTS subscriptions_google_token
    ON subscriptions (google_purchase_token)`);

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
    getByGoogleToken: db.prepare(
      'SELECT * FROM subscriptions WHERE google_purchase_token = ?'
    ),
    googleTokensEndingBefore: db.prepare(`
      SELECT google_purchase_token FROM subscriptions
      WHERE google_purchase_token IS NOT NULL
        AND status NOT IN ('canceled', 'incomplete')
        AND (current_period_end IS NULL OR current_period_end < ?)
    `),
    upsertSubscription: db.prepare(`
      INSERT INTO subscriptions (user_id, plan_id, status, stripe_customer_id,
        stripe_subscription_id, google_purchase_token, current_period_end, updated_at)
      VALUES (@userId, @planId, @status, @stripeCustomerId,
        @stripeSubscriptionId, @googlePurchaseToken, @currentPeriodEnd, @now)
      ON CONFLICT(user_id) DO UPDATE SET
        plan_id = excluded.plan_id,
        status = excluded.status,
        stripe_customer_id = COALESCE(excluded.stripe_customer_id, subscriptions.stripe_customer_id),
        stripe_subscription_id = excluded.stripe_subscription_id,
        google_purchase_token = excluded.google_purchase_token,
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

    insertDemoUse: db.prepare(
      'INSERT OR IGNORE INTO demo_uses (email_hash, created_at) VALUES (?, ?)'
    ),
    deleteDemoUse: db.prepare('DELETE FROM demo_uses WHERE email_hash = ?'),

    getSyncRecord: db.prepare(
      'SELECT seq, updated_at, device_id, LENGTH(ciphertext) AS size FROM sync_records WHERE account_id = ? AND record_id = ?'
    ),
    syncBytesOf: db.prepare(
      'SELECT COALESCE(SUM(LENGTH(ciphertext)), 0) AS bytes FROM sync_records WHERE account_id = ?'
    ),
    syncCursorOf: db.prepare(
      'SELECT COALESCE(MAX(seq), 0) AS cursor FROM sync_records WHERE account_id = ?'
    ),
    deleteSyncRecord: db.prepare('DELETE FROM sync_records WHERE seq = ?'),
    insertSyncRecord: db.prepare(`
      INSERT INTO sync_records (account_id, record_id, updated_at, device_id, nonce, ciphertext, received_at)
      VALUES (@accountId, @id, @updatedAt, @deviceId, @nonce, @ciphertext, @now)
    `),
    pullSyncRecords: db.prepare(
      'SELECT * FROM sync_records WHERE account_id = ? AND seq > ? ORDER BY seq LIMIT ?'
    ),
    deleteSyncRecordsOf: db.prepare('DELETE FROM sync_records WHERE account_id = ?'),

    insertFeedback: db.prepare(`
      INSERT INTO feedback (type, message, email, user_id, app, device, settings, created_at)
      VALUES (@type, @message, @email, @userId, @app, @device, @settings, @createdAt)
    `),
    unlinkFeedbackOf: db.prepare('UPDATE feedback SET user_id = NULL WHERE user_id = ?'),
  };

  // The free demo is tracked by a hash of the email, not the account id, so
  // deleting the account and signing up again doesn't give a second one.
  const demoKey = (email) => crypto.createHash('sha256').update(email).digest('hex');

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
    stmts.deleteSyncRecordsOf.run(accountId);
    stmts.unlinkFeedbackOf.run(accountId);
    stmts.deleteAccount.run(accountId);
  });

  // Stores a push of encrypted sync records in one transaction. A record
  // replaces the stored one only when it is newer (last writer wins by
  // `updatedAt`, ties by `deviceId`); a replaced record is re-inserted so it
  // gets a new cursor. Nothing is written if the account would go over
  // `maxBytes` of ciphertext.
  const pushSync = db.transaction((accountId, records, maxBytes) => {
    let { bytes } = stmts.syncBytesOf.get(accountId);
    const now = Date.now();
    let accepted = 0;
    let skipped = 0;
    for (const record of records) {
      const existing = stmts.getSyncRecord.get(accountId, record.id);
      if (existing && (existing.updated_at > record.updatedAt
        || (existing.updated_at === record.updatedAt && existing.device_id >= record.deviceId))) {
        skipped += 1;
        continue;
      }
      bytes += record.ciphertext.length - (existing ? existing.size : 0);
      if (bytes > maxBytes) throw new SyncLimitError();
      if (existing) stmts.deleteSyncRecord.run(existing.seq);
      stmts.insertSyncRecord.run({ accountId, now, ...record });
      accepted += 1;
    }
    return { accepted, skipped, cursor: stmts.syncCursorOf.get(accountId).cursor };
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

    findUserIdByGoogleToken(purchaseToken) {
      const row = stmts.getByGoogleToken.get(purchaseToken);
      return row ? row.user_id : null;
    },

    // Google Play tokens to check again: not over yet, and their period
    // ends before [epochSeconds] (or is unknown).
    googleTokensEndingBefore(epochSeconds) {
      return stmts.googleTokensEndingBefore.all(epochSeconds).map((r) => r.google_purchase_token);
    },

    // Saves the user's current plan. A paid lifetime plan is never replaced
    // by a recurring subscription's later updates (e.g. its cancellation),
    // and an older subscription ending (Stripe or Google Play) doesn't
    // overwrite a newer active one.
    saveSubscription({
      userId,
      planId,
      status,
      stripeCustomerId = null,
      stripeSubscriptionId = null,
      googlePurchaseToken = null,
      currentPeriodEnd = null,
    }) {
      const existing = stmts.getSubscription.get(userId);
      if (existing && existing.plan_id === 'lifetime' && isPremiumRow(existing) && planId !== 'lifetime') {
        return false;
      }
      const existingKey = existing && (existing.stripe_subscription_id || existing.google_purchase_token);
      const newKey = stripeSubscriptionId || googlePurchaseToken;
      if (
        existingKey
        && newKey
        && existingKey !== newKey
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
        googlePurchaseToken,
        currentPeriodEnd,
        now: new Date().toISOString(),
      });
      return true;
    },

    // `{ userId, premium, plan, status, store, currentPeriodEnd }` for the
    // status API; `store` is where it was bought (`google`, `stripe`, null).
    getSubscriptionStatus(userId) {
      const row = stmts.getSubscription.get(userId);
      let store = null;
      if (row && row.google_purchase_token) store = 'google';
      else if (row && row.stripe_customer_id) store = 'stripe';
      return {
        userId,
        premium: isPremiumRow(row),
        plan: row ? row.plan_id : null,
        status: row ? row.status : null,
        store,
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

    // The one free DuaStella AI call each email gets (`POST /api/ai/demo`).
    // Returns false when it was already taken.
    takeDemo(email) {
      return stmts.insertDemoUse.run(demoKey(email), Date.now()).changes === 1;
    },

    // Gives the free call back when it failed on our side.
    refundDemo(email) {
      stmts.deleteDemoUse.run(demoKey(email));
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

    // Removes the account and everything stored for it (sync records
    // included); its feedback reports stay, no longer linked to it.
    deleteAccount(accountId) {
      deleteAccountData(accountId);
    },

    // --- Encrypted sync (see sync.js) ------------------------------------

    // `{ accepted, skipped, cursor }`, or `{ tooLarge: true }` (nothing saved)
    // when the account would store more than `maxBytes` of ciphertext.
    pushSyncRecords(accountId, records, maxBytes) {
      try {
        return pushSync(accountId, records, maxBytes);
      } catch (err) {
        if (err instanceof SyncLimitError) return { tooLarge: true };
        throw err;
      }
    },

    // Up to `limit` stored records with a cursor (`seq`) above `since`, oldest first.
    pullSyncRecords(accountId, since, limit) {
      return stmts.pullSyncRecords.all(accountId, since, limit);
    },

    // --- Feedback (see feedback.js) --------------------------------------

    // Stores one report (`app`, `device`, `settings` as JSON text or null)
    // and returns it with its `id` and `createdAt`.
    saveFeedback({ type, message, email = null, userId = null, app = null, device = null, settings = null }) {
      const row = { type, message, email, userId, app, device, settings, createdAt: new Date().toISOString() };
      const { lastInsertRowid } = stmts.insertFeedback.run(row);
      return { id: Number(lastInsertRowid), ...row };
    },

    close() {
      db.close();
    },
  };
}

module.exports = { openDatabase };
