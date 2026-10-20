// Google Play Billing: purchase verification, real-time notifications, the
// renewal sweep and cancellation on account deletion, against the real app
// with an in-memory database and a fake Google (token + Play Developer API).
const test = require('node:test');
const assert = require('node:assert/strict');
const crypto = require('crypto');
const { createApp } = require('../src/app');
const baseConfig = require('../src/config');
const { openDatabase } = require('../src/db');

const { privateKey } = crypto.generateKeyPairSync('rsa', { modulusLength: 2048 });
const serviceAccount = {
  client_email: 'play@test.iam.gserviceaccount.com',
  private_key: privateKey.export({ type: 'pkcs8', format: 'pem' }),
};

function setup() {
  // purchaseToken -> subscriptionsv2 answer
  const purchases = new Map();
  const cancelled = [];
  const realFetch = fetch;
  const fakeFetch = async (url, options = {}) => {
    const u = String(url);
    const json = (status, body) => new Response(JSON.stringify(body), { status });
    if (u === 'https://oauth2.googleapis.com/token') {
      const assertion = new URLSearchParams(options.body).get('assertion');
      assert.equal(assertion.split('.').length, 3, 'signed JWT');
      return json(200, { access_token: 'ya29.test', expires_in: 3600 });
    }
    if (u.startsWith('https://androidpublisher.googleapis.com/')) {
      assert.equal(options.headers.authorization, 'Bearer ya29.test');
      const cancel = u.match(/\/purchases\/subscriptions\/([^/]+)\/tokens\/([^/]+):cancel$/);
      if (cancel) {
        cancelled.push({ product: cancel[1], token: decodeURIComponent(cancel[2]) });
        return new Response(null, { status: 204 });
      }
      const token = decodeURIComponent(u.split('/tokens/')[1]);
      return purchases.has(token) ? json(200, purchases.get(token)) : json(404, { error: {} });
    }
    return realFetch(url, options);
  };
  const db = openDatabase(':memory:');
  const config = {
    ...baseConfig,
    publicUrl: 'https://duastella.com',
    eventsAiKey: '',
    googlePlayPackage: 'com.duastella.app',
    googlePlayServiceAccount: serviceAccount,
    googlePlayProductMonthly: 'premium_monthly',
    googlePlayProductYearly: 'premium_yearly',
    googlePlayRtdnToken: 'rtdn-secret',
  };
  const mailer = { configured: true, async sendLoginCode() {} };
  const app = createApp(config, { db, mailer, stripe: null, fetch: fakeFetch });
  return { app, db, purchases, cancelled };
}

const inDays = (days) => new Date(Date.now() + days * 86400000).toISOString();

const purchase = (accountId, { state = 'SUBSCRIPTION_STATE_ACTIVE', product = 'premium_yearly', expiry = inDays(365) } = {}) => ({
  subscriptionState: state,
  lineItems: [{ productId: product, expiryTime: expiry }],
  externalAccountIdentifiers: accountId ? { obfuscatedExternalAccountId: accountId } : undefined,
});

async function withServer(app, fn) {
  const srv = app.listen(0);
  await new Promise((resolve) => srv.once('listening', resolve));
  const url = `http://localhost:${srv.address().port}/api`;
  const call = async (method, path, body, token) => {
    const res = await fetch(url + path, {
      method,
      headers: { 'content-type': 'application/json', ...(token ? { authorization: `Bearer ${token}` } : {}) },
      body: body ? JSON.stringify(body) : undefined,
    });
    const text = await res.text();
    return { status: res.status, body: text ? JSON.parse(text) : null };
  };
  try {
    await fn(call);
  } finally {
    srv.close();
  }
}

// A signed-in account: { id, token }.
function signIn(db, email) {
  const account = db.findOrCreateAccount(email);
  const token = crypto.randomBytes(32).toString('base64url');
  db.createSession(crypto.createHash('sha256').update(token).digest('hex'), account.id);
  return { id: account.id, token };
}

const rtdn = (purchaseToken) => ({
  message: {
    data: Buffer.from(JSON.stringify({
      packageName: 'com.duastella.app',
      subscriptionNotification: { notificationType: 2, purchaseToken, subscriptionId: 'premium_yearly' },
    })).toString('base64'),
  },
});

test('a verified Google Play purchase makes the account Premium', async () => {
  const { app, db, purchases } = setup();
  const ana = signIn(db, 'ana@x.com');
  const bob = signIn(db, 'bob@x.com');
  purchases.set('tok-ana', purchase(ana.id));
  purchases.set('tok-monthly', purchase(null, { product: 'premium_monthly' }));
  purchases.set('tok-other-product', purchase(ana.id, { product: 'coins' }));
  await withServer(app, async (call) => {
    assert.equal((await call('POST', '/billing/google/verify', { purchaseToken: 'tok-ana' })).status, 401);
    assert.equal((await call('POST', '/billing/google/verify', {}, ana.token)).status, 400);
    assert.equal((await call('POST', '/billing/google/verify', { purchaseToken: 'fake' }, ana.token)).status, 400);
    assert.equal((await call('POST', '/billing/google/verify', { purchaseToken: 'tok-other-product' }, ana.token)).status, 400);

    // Tagged with Ana's account: Bob can't claim it.
    assert.equal((await call('POST', '/billing/google/verify', { purchaseToken: 'tok-ana' }, bob.token)).status, 409);
    const ok = await call('POST', '/billing/google/verify', { purchaseToken: 'tok-ana' }, ana.token);
    assert.equal(ok.status, 200);
    assert.equal(ok.body.subscription.premium, true);
    assert.equal(ok.body.subscription.plan, 'yearly');
    assert.equal(ok.body.subscription.store, 'google');

    // An untagged token already recorded for Ana can't move to Bob either.
    assert.equal((await call('POST', '/billing/google/verify', { purchaseToken: 'tok-monthly' }, ana.token)).status, 200);
    assert.equal((await call('POST', '/billing/google/verify', { purchaseToken: 'tok-monthly' }, bob.token)).status, 409);
    assert.equal(db.getSubscriptionStatus(bob.id).premium, false);
  });
});

test('notifications and the sweep follow cancellations and renewals', async () => {
  const { app, db, purchases } = setup();
  const ana = signIn(db, 'ana@x.com');
  purchases.set('tok', purchase(ana.id, { expiry: inDays(30) }));
  await withServer(app, async (call) => {
    await call('POST', '/billing/google/verify', { purchaseToken: 'tok' }, ana.token);
    assert.equal((await call('POST', '/billing/google/rtdn?token=wrong', rtdn('tok'))).status, 401);

    // Cancelled: Premium until the paid period ends.
    purchases.set('tok', purchase(ana.id, { state: 'SUBSCRIPTION_STATE_CANCELED', expiry: inDays(30) }));
    assert.equal((await call('POST', '/billing/google/rtdn?token=rtdn-secret', rtdn('tok'))).status, 204);
    assert.equal(db.getSubscriptionStatus(ana.id).premium, true);

    // Expired: no more Premium.
    purchases.set('tok', purchase(ana.id, { state: 'SUBSCRIPTION_STATE_EXPIRED', expiry: inDays(-1) }));
    await call('POST', '/billing/google/rtdn?token=rtdn-secret', rtdn('tok'));
    assert.equal(db.getSubscriptionStatus(ana.id).premium, false);

    // A notification for a token we've never seen finds its account by tag.
    purchases.set('tok-new', purchase(ana.id));
    await call('POST', '/billing/google/rtdn?token=rtdn-secret', rtdn('tok-new'));
    assert.equal(db.getSubscriptionStatus(ana.id).premium, true);
    // Malformed messages are acknowledged, not retried forever.
    assert.equal((await call('POST', '/billing/google/rtdn?token=rtdn-secret', { message: { data: '!!' } })).status, 204);
  });
});

test('the sweep picks up a renewal without a notification', async () => {
  const { db, purchases } = setup();
  const ana = signIn(db, 'ana@x.com');
  const past = Math.floor(Date.now() / 1000) - 60;
  db.saveSubscription({ userId: ana.id, planId: 'monthly', status: 'active', googlePurchaseToken: 'tok', currentPeriodEnd: past });
  assert.equal(db.getSubscriptionStatus(ana.id).premium, false);
  purchases.set('tok', purchase(ana.id, { product: 'premium_monthly', expiry: inDays(30) }));

  const { createGooglePlay } = require('../src/googlePlay');
  const play = createGooglePlay({
    config: { ...baseConfig, googlePlayPackage: 'com.duastella.app', googlePlayServiceAccount: serviceAccount, googlePlayProductMonthly: 'premium_monthly', googlePlayProductYearly: 'premium_yearly' },
    db,
    auth: { requireAccount: (req, res, next) => next() },
    fetchImpl: async (url) => {
      const u = String(url);
      if (u.includes('oauth2')) return new Response(JSON.stringify({ access_token: 'ya29.test' }));
      const token = decodeURIComponent(u.split('/tokens/')[1]);
      return new Response(JSON.stringify(purchases.get(token)));
    },
  });
  await play.sweep();
  assert.equal(db.getSubscriptionStatus(ana.id).premium, true);
});

test('deleting the account stops the Google Play renewals', async () => {
  const { app, db, purchases, cancelled } = setup();
  const ana = signIn(db, 'ana@x.com');
  purchases.set('tok', purchase(ana.id));
  await withServer(app, async (call) => {
    await call('POST', '/billing/google/verify', { purchaseToken: 'tok' }, ana.token);
    assert.equal((await call('DELETE', '/auth/account', null, ana.token)).status, 204);
    assert.deepEqual(cancelled, [{ product: 'premium_yearly', token: 'tok' }]);
    assert.equal(db.getAccount(ana.id), null);
  });
});
