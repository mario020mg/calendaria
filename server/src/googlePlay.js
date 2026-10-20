// Google Play Billing: the Android app buys Premium with Google Play and
// sends the purchase token here; the server checks it with the Google Play
// Developer API before recording Premium, so a token can't be faked.
//
//   POST /api/billing/google/verify  (Bearer token) { productId, purchaseToken }
//        -> { subscription }   the account's status after the check
//   POST /api/billing/google/rtdn?token=<GOOGLE_PLAY_RTDN_TOKEN>
//        Real-time developer notifications (Pub/Sub push): renewals,
//        cancellations, refunds… re-check the token and update the row.
//
// Renewals are also caught without notifications: every hour, Google rows
// whose period has ended (or ends within a day) are checked again.
//
// Google's subscription states map onto the Stripe-style statuses `db.js`
// already understands: a cancelled subscription keeps Premium until its
// expiry time, like Stripe's `cancel_at_period_end`.
const crypto = require('crypto');
const express = require('express');

const TOKEN_URL = 'https://oauth2.googleapis.com/token';
const SCOPE = 'https://www.googleapis.com/auth/androidpublisher';
const API = 'https://androidpublisher.googleapis.com/androidpublisher/v3/applications';

const STATUS_OF = {
  SUBSCRIPTION_STATE_ACTIVE: 'active',
  SUBSCRIPTION_STATE_IN_GRACE_PERIOD: 'active',
  SUBSCRIPTION_STATE_CANCELED: 'active', // until expiryTime
  SUBSCRIPTION_STATE_ON_HOLD: 'past_due',
  SUBSCRIPTION_STATE_PAUSED: 'paused',
  SUBSCRIPTION_STATE_PENDING: 'incomplete',
  SUBSCRIPTION_STATE_EXPIRED: 'canceled',
};

const SWEEP_EVERY_MS = 60 * 60 * 1000;
const SWEEP_AHEAD_S = 24 * 60 * 60;

const asyncRoute = (fn) => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);
const base64url = (input) => Buffer.from(input).toString('base64url');

// Service-account credentials from GOOGLE_PLAY_SERVICE_ACCOUNT: the JSON
// itself, or a path to the JSON file. Null when unset or unreadable.
function readServiceAccount(value) {
  const raw = (value || '').trim();
  if (!raw) return null;
  try {
    const json = raw.startsWith('{') ? raw : require('fs').readFileSync(raw, 'utf8');
    const parsed = JSON.parse(json);
    return parsed.client_email && parsed.private_key ? parsed : null;
  } catch (err) {
    console.warn(`[google-play] Could not read the service account: ${err.message}`);
    return null;
  }
}

function createGooglePlay({ config, db, auth, fetchImpl }) {
  const doFetch = fetchImpl || fetch;
  const account = config.googlePlayServiceAccount;
  const configured = Boolean(account && config.googlePlayPackage);
  const planOfProduct = {
    [config.googlePlayProductMonthly]: 'monthly',
    [config.googlePlayProductYearly]: 'yearly',
  };

  let cachedToken = null; // { value, expiresAt }

  // OAuth access token for the service account (JWT bearer grant), reused
  // until a minute before it expires.
  async function accessToken() {
    const now = Math.floor(Date.now() / 1000);
    if (cachedToken && cachedToken.expiresAt - 60 > now) return cachedToken.value;
    const header = base64url(JSON.stringify({ alg: 'RS256', typ: 'JWT' }));
    const claims = base64url(JSON.stringify({
      iss: account.client_email,
      scope: SCOPE,
      aud: TOKEN_URL,
      iat: now,
      exp: now + 3600,
    }));
    const signature = crypto.createSign('RSA-SHA256')
      .update(`${header}.${claims}`)
      .sign(account.private_key, 'base64url');
    const res = await doFetch(TOKEN_URL, {
      method: 'POST',
      headers: { 'content-type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams({
        grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
        assertion: `${header}.${claims}.${signature}`,
      }).toString(),
    });
    if (!res.ok) throw new Error(`Google token request failed: HTTP ${res.status}`);
    const data = await res.json();
    cachedToken = { value: data.access_token, expiresAt: now + (data.expires_in || 3600) };
    return cachedToken.value;
  }

  // `purchases.subscriptionsv2.get` for [purchaseToken]; null when Google
  // doesn't know the token (fake, or from another app).
  async function fetchPurchase(purchaseToken) {
    const url = `${API}/${encodeURIComponent(config.googlePlayPackage)}`
      + `/purchases/subscriptionsv2/tokens/${encodeURIComponent(purchaseToken)}`;
    const res = await doFetch(url, { headers: { authorization: `Bearer ${await accessToken()}` } });
    if (res.status === 400 || res.status === 404 || res.status === 410) return null;
    if (!res.ok) throw new Error(`Google Play API answered HTTP ${res.status}`);
    return res.json();
  }

  // What [purchase] means for us: plan, status, period end, owner.
  function readPurchase(purchase) {
    const items = Array.isArray(purchase.lineItems) ? purchase.lineItems : [];
    const item = items.find((i) => planOfProduct[i.productId]) || null;
    const expiry = item && item.expiryTime ? Date.parse(item.expiryTime) : NaN;
    const ids = purchase.externalAccountIdentifiers || {};
    return {
      planId: item ? planOfProduct[item.productId] : null,
      status: STATUS_OF[purchase.subscriptionState] || 'incomplete',
      currentPeriodEnd: Number.isFinite(expiry) ? Math.floor(expiry / 1000) : null,
      accountId: ids.obfuscatedExternalAccountId || null,
    };
  }

  // Checks [purchaseToken] with Google and records it for [userId].
  // Returns `{ ok: true }` or `{ ok: false, status, error }`.
  async function verifyAndSave(userId, purchaseToken) {
    const purchase = await fetchPurchase(purchaseToken);
    if (!purchase) return { ok: false, status: 400, error: 'Unknown purchase token' };
    const info = readPurchase(purchase);
    if (!info.planId) return { ok: false, status: 400, error: 'Not a Premium subscription' };
    // The app tags each purchase with the account id: one bought from
    // another account can't be claimed here.
    if (info.accountId && info.accountId !== userId) {
      return { ok: false, status: 409, error: 'This purchase belongs to another account' };
    }
    const owner = db.findUserIdByGoogleToken(purchaseToken);
    if (owner && owner !== userId) {
      return { ok: false, status: 409, error: 'This purchase belongs to another account' };
    }
    db.saveSubscription({
      userId,
      planId: info.planId,
      status: info.status,
      googlePurchaseToken: purchaseToken,
      currentPeriodEnd: info.currentPeriodEnd,
    });
    return { ok: true };
  }

  // Re-checks a token we already store (notification or sweep). A token we
  // don't know yet is matched to its account through the purchase's tag.
  async function refreshToken(purchaseToken) {
    let userId = db.findUserIdByGoogleToken(purchaseToken);
    if (!userId) {
      const purchase = await fetchPurchase(purchaseToken);
      const tagged = purchase && readPurchase(purchase).accountId;
      if (!tagged || !db.getAccount(tagged)) return;
      userId = tagged;
    }
    const result = await verifyAndSave(userId, purchaseToken);
    if (!result.ok) console.warn(`[google-play] Token refresh for ${userId}: ${result.error}`);
  }

  async function sweep() {
    const due = db.googleTokensEndingBefore(Math.floor(Date.now() / 1000) + SWEEP_AHEAD_S);
    for (const token of due) {
      try {
        await refreshToken(token);
      } catch (err) {
        console.warn(`[google-play] Sweep failed for one token: ${err.message}`);
      }
    }
  }

  const productOfPlan = Object.fromEntries(
    Object.entries(planOfProduct).map(([product, plan]) => [plan, product])
  );

  // Stops the renewals of [userId]'s Google Play subscription (no refund:
  // it runs to the end of the paid period), before the account is deleted.
  async function cancelFor(userId) {
    const row = db.raw
      .prepare('SELECT plan_id, status, google_purchase_token FROM subscriptions WHERE user_id = ?')
      .get(userId);
    if (!row || !row.google_purchase_token || ['canceled', 'incomplete'].includes(row.status)) return;
    if (!configured) {
      const err = new Error('Google Play billing is not configured; cannot cancel the subscription');
      err.status = 503;
      throw err;
    }
    const url = `${API}/${encodeURIComponent(config.googlePlayPackage)}`
      + `/purchases/subscriptions/${encodeURIComponent(productOfPlan[row.plan_id])}`
      + `/tokens/${encodeURIComponent(row.google_purchase_token)}:cancel`;
    const res = await doFetch(url, {
      method: 'POST',
      headers: { authorization: `Bearer ${await accessToken()}` },
    });
    // 410: the subscription is already over.
    if (!res.ok && res.status !== 410) {
      throw new Error(`Google Play cancel answered HTTP ${res.status}`);
    }
  }

  const notConfigured = (res) =>
    res.status(503).json({ error: 'Google Play billing is not configured on this server' });

  const router = express.Router();

  router.post('/billing/google/verify', auth.requireAccount, asyncRoute(async (req, res) => {
    if (!configured) return notConfigured(res);
    const { purchaseToken } = req.body || {};
    if (typeof purchaseToken !== 'string' || !purchaseToken || purchaseToken.length > 4096) {
      return res.status(400).json({ error: 'Missing purchaseToken' });
    }
    const result = await verifyAndSave(req.account.id, purchaseToken);
    if (!result.ok) return res.status(result.status).json({ error: result.error });
    res.json({ subscription: db.getSubscriptionStatus(req.account.id) });
  }));

  router.post('/billing/google/rtdn', asyncRoute(async (req, res) => {
    if (!configured || !config.googlePlayRtdnToken) return notConfigured(res);
    const given = Buffer.from(String(req.query.token || ''));
    const expected = Buffer.from(config.googlePlayRtdnToken);
    if (given.length !== expected.length || !crypto.timingSafeEqual(given, expected)) {
      return res.status(401).json({ error: 'Bad token' });
    }
    let notification = null;
    try {
      const data = req.body && req.body.message && req.body.message.data;
      notification = JSON.parse(Buffer.from(data || '', 'base64').toString('utf8'));
    } catch (_) {
      // Malformed: acknowledged below so Pub/Sub doesn't retry forever.
    }
    const sub = notification && notification.subscriptionNotification;
    if (sub && sub.purchaseToken) await refreshToken(sub.purchaseToken);
    res.status(204).end();
  }));

  // Hourly renewal check; unref'd so it never keeps the process (or a test) alive.
  function startSweep() {
    if (!configured) return null;
    const timer = setInterval(() => {
      sweep().catch((err) => console.warn(`[google-play] Sweep failed: ${err.message}`));
    }, SWEEP_EVERY_MS);
    timer.unref();
    return timer;
  }

  return { router, configured, sweep, startSweep, cancelFor };
}

module.exports = { createGooglePlay, readServiceAccount };
