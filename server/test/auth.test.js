// Sign-in, sessions, account-bound checkout and account deletion, against
// the real app with an in-memory database, a fake mailer and a fake Stripe.
const test = require('node:test');
const assert = require('node:assert/strict');
const { createApp } = require('../src/app');
const baseConfig = require('../src/config');
const { openDatabase } = require('../src/db');

function setup() {
  const sent = [];
  const sessions = [];
  const cancelled = [];
  const mailer = { configured: true, async sendLoginCode(m) { sent.push(m); } };
  const stripe = {
    checkout: { sessions: { async create(p) { sessions.push(p); return { id: 'cs_1', url: 'https://stripe.test/cs_1' }; } } },
    subscriptions: { async cancel(id) { cancelled.push(id); } },
  };
  const db = openDatabase(':memory:');
  const config = { ...baseConfig, publicUrl: 'https://duastella.com', eventsAiKey: '' };
  const app = createApp(config, { db, mailer, stripe });
  return { app, db, sent, sessions, cancelled };
}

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

const otherCode = (code) => (code === '000000' ? '111111' : '000000');

test('sign in with an emailed code, keeping an earlier install purchase', async () => {
  const { app, db, sent } = setup();
  db.saveSubscription({ userId: 'install-123', planId: 'lifetime', status: 'active' });
  await withServer(app, async (call) => {
    assert.equal((await call('POST', '/auth/code', { email: 'bad' })).status, 400);
    assert.equal((await call('POST', '/auth/code', { email: ' Ana@Example.com ', language: 'es' })).status, 204);
    assert.equal(sent.length, 1);
    assert.equal(sent[0].email, 'ana@example.com');
    assert.equal(sent[0].language, 'es');
    assert.match(sent[0].code, /^\d{6}$/);
    assert.equal((await call('POST', '/auth/code', { email: 'ana@example.com' })).status, 429, 'resend too soon');

    const { code } = sent[0];
    assert.equal((await call('POST', '/auth/verify', { email: 'ana@example.com', code: otherCode(code) })).status, 400);
    const ok = await call('POST', '/auth/verify', { email: 'ANA@example.com', code, installId: 'install-123' });
    assert.equal(ok.status, 200);
    assert.match(ok.body.account.id, /^acc_/);
    assert.equal((await call('POST', '/auth/verify', { email: 'ana@example.com', code })).status, 400, 'single use');

    const me = await call('GET', '/auth/me', null, ok.body.token);
    assert.equal(me.status, 200);
    assert.equal(me.body.subscription.premium, true);
    assert.equal(me.body.subscription.plan, 'lifetime');
    assert.equal((await call('GET', '/auth/me', null, 'x'.repeat(43))).status, 401);

    assert.equal((await call('POST', '/auth/logout', null, ok.body.token)).status, 204);
    assert.equal((await call('GET', '/auth/me', null, ok.body.token)).status, 401);
  });
});

test('five wrong guesses lock the code', async () => {
  const { app, sent } = setup();
  await withServer(app, async (call) => {
    await call('POST', '/auth/code', { email: 'lock@x.com' });
    const { code } = sent[0];
    for (let i = 0; i < 5; i++) await call('POST', '/auth/verify', { email: 'lock@x.com', code: otherCode(code) });
    assert.equal((await call('POST', '/auth/verify', { email: 'lock@x.com', code })).status, 429);
  });
});

test('checkout belongs to the signed-in account, or to the email from the website', async () => {
  const { app, db, sent, sessions } = setup();
  await withServer(app, async (call) => {
    assert.equal((await call('POST', '/checkout', { planId: 'monthly' })).status, 401);

    await call('POST', '/auth/code', { email: 'ana@example.com' });
    const { body } = await call('POST', '/auth/verify', { email: 'ana@example.com', code: sent[0].code });
    const fromApp = await call('POST', '/checkout', { planId: 'monthly' }, body.token);
    assert.equal(fromApp.status, 201);
    assert.equal(fromApp.body.userId, body.account.id);
    assert.equal(sessions[0].client_reference_id, body.account.id);
    assert.equal(sessions[0].customer_email, 'ana@example.com');

    const fromWeb = await call('POST', '/checkout', { planId: 'yearly', email: 'Web@Buyer.com' });
    assert.equal(fromWeb.status, 201);
    assert.equal(fromWeb.body.userId, db.getAccountByEmail('web@buyer.com').id);
  });
});

test('event suggestions need a session', async () => {
  const { app, db, sent } = setup();
  await withServer(app, async (call) => {
    const body = { objectives: ['Chess'], onlineOnly: true };
    assert.equal((await call('POST', '/events/suggest', body)).status, 401);
    await call('POST', '/auth/code', { email: 'p@x.com' });
    const v = await call('POST', '/auth/verify', { email: 'p@x.com', code: sent[0].code });
    assert.equal((await call('POST', '/events/suggest', body, v.body.token)).status, 403, 'not Premium');
    db.saveSubscription({ userId: v.body.account.id, planId: 'lifetime', status: 'active' });
    assert.equal((await call('POST', '/events/suggest', body, v.body.token)).status, 503, 'Premium, no AI key');
  });
});

test('deleting the account cancels the subscription and removes the data', async () => {
  const { app, db, sent, cancelled } = setup();
  await withServer(app, async (call) => {
    await call('POST', '/auth/code', { email: 'gone@x.com' });
    const v = await call('POST', '/auth/verify', { email: 'gone@x.com', code: sent[0].code });
    const id = v.body.account.id;
    db.saveSubscription({ userId: id, planId: 'yearly', status: 'active', stripeSubscriptionId: 'sub_9' });
    assert.equal((await call('DELETE', '/auth/account', null, v.body.token)).status, 204);
    assert.deepEqual(cancelled, ['sub_9']);
    assert.equal(db.getAccountByEmail('gone@x.com'), null);
    assert.equal(db.getSubscriptionStatus(id).plan, null);
    assert.equal((await call('GET', '/auth/me', null, v.body.token)).status, 401);
  });
});

test('sign in with Google checks the token audience and email', async () => {
  const sent = [];
  const exp = String(Math.floor(Date.now() / 1000) + 600);
  const iss = 'https://accounts.google.com';
  const tokens = {
    good: { iss, aud: 'web-client', email: 'G@Mail.com', email_verified: 'true', exp },
    otherApp: { iss, aud: 'someone-else', email: 'g@mail.com', email_verified: 'true', exp },
    unverified: { iss, aud: 'web-client', email: 'g@mail.com', email_verified: 'false', exp },
  };
  const fakeFetch = async (url) => {
    const t = new URL(url).searchParams.get('id_token');
    return tokens[t]
      ? { ok: true, json: async () => tokens[t] }
      : { ok: false, json: async () => ({ error: 'invalid_token' }) };
  };
  const db = openDatabase(':memory:');
  const mailer = { configured: true, async sendLoginCode(m) { sent.push(m); } };
  const config = { ...baseConfig, googleClientIds: ['web-client'], eventsAiKey: '' };
  const app = createApp(config, { db, mailer, stripe: null, fetch: fakeFetch });
  await withServer(app, async (call) => {
    assert.equal((await call('POST', '/auth/google', { idToken: 'forged' })).status, 401);
    assert.equal((await call('POST', '/auth/google', { idToken: 'otherApp' })).status, 401);
    assert.equal((await call('POST', '/auth/google', { idToken: 'unverified' })).status, 401);
    const ok = await call('POST', '/auth/google', { idToken: 'good' });
    assert.equal(ok.status, 200);
    assert.equal(ok.body.account.email, 'g@mail.com');
    // The same email signing in by code reaches the same account.
    await call('POST', '/auth/code', { email: 'g@mail.com' });
    const byCode = await call('POST', '/auth/verify', { email: 'g@mail.com', code: sent[0].code });
    assert.equal(byCode.body.account.id, ok.body.account.id);
  });
});
