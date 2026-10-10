// Email + password sign-in (website): register, log in, reset with an emailed
// code, and the rule that proving an email drops a squatter's password.
const test = require('node:test');
const assert = require('node:assert/strict');
const { createApp } = require('../src/app');
const baseConfig = require('../src/config');
const { openDatabase } = require('../src/db');

function setup(extra = {}) {
  const sent = [];
  const mailer = { configured: true, async sendLoginCode(m) { sent.push(m); } };
  const db = openDatabase(':memory:');
  const config = { ...baseConfig, publicUrl: 'https://duastella.com', eventsAiKey: '', ...extra };
  const app = createApp(config, { db, mailer, stripe: null });
  return { app, db, sent };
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

test('register, then log in with the password', async () => {
  const { app, db } = setup();
  await withServer(app, async (call) => {
    assert.equal((await call('POST', '/auth/register', { email: 'bad', password: 'longenough' })).status, 400);
    assert.equal((await call('POST', '/auth/register', { email: 'ana@example.com', password: 'short' })).status, 400);

    const reg = await call('POST', '/auth/register', { email: ' Ana@Example.com ', password: 'correct horse' });
    assert.equal(reg.status, 201);
    assert.equal(reg.body.account.email, 'ana@example.com');
    assert.equal((await call('GET', '/auth/me', null, reg.body.token)).status, 200);
    assert.equal(reg.body.account.password_hash, undefined, 'hash never leaves the server');
    assert.match(db.getAccountByEmail('ana@example.com').password_hash, /^scrypt\$/);

    assert.equal((await call('POST', '/auth/register', { email: 'ana@example.com', password: 'another one' })).status, 409);

    assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: 'wrong pass' })).status, 401);
    assert.equal((await call('POST', '/auth/login', { email: 'nobody@example.com', password: 'whatever1' })).status, 401);
    const login = await call('POST', '/auth/login', { email: 'ANA@example.com', password: 'correct horse' });
    assert.equal(login.status, 200);
    assert.equal(login.body.account.id, reg.body.account.id);
  });
});

test('an existing account (code or Google) cannot be registered again', async () => {
  const { app, db } = setup();
  db.findOrCreateAccount('ana@example.com');
  await withServer(app, async (call) => {
    assert.equal((await call('POST', '/auth/register', { email: 'ana@example.com', password: 'correct horse' })).status, 409);
    assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: 'correct horse' })).status, 401);
  });
});

test('too many wrong passwords are refused for a while', async () => {
  const { app } = setup();
  await withServer(app, async (call) => {
    await call('POST', '/auth/register', { email: 'ana@example.com', password: 'correct horse' });
    for (let i = 0; i < 10; i++) {
      assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: `wrong ${i}xx` })).status, 401);
    }
    assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: 'correct horse' })).status, 429);
  });
});

test('reset the password with an emailed code; other sessions end', async () => {
  const { app, sent } = setup();
  await withServer(app, async (call) => {
    const reg = await call('POST', '/auth/register', { email: 'ana@example.com', password: 'correct horse' });
    assert.equal((await call('POST', '/auth/code', { email: 'ana@example.com' })).status, 204);
    const { code } = sent[0];
    assert.equal((await call('POST', '/auth/password/reset', { email: 'ana@example.com', code, password: 'short' })).status, 400);
    const bad = code === '000000' ? '111111' : '000000';
    assert.equal((await call('POST', '/auth/password/reset', { email: 'ana@example.com', code: bad, password: 'new password' })).status, 400);
    const reset = await call('POST', '/auth/password/reset', { email: 'ana@example.com', code, password: 'new password' });
    assert.equal(reset.status, 200);
    assert.equal((await call('GET', '/auth/me', null, reset.body.token)).status, 200);
    assert.equal((await call('GET', '/auth/me', null, reg.body.token)).status, 401, 'old session signed out');
    assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: 'correct horse' })).status, 401);
    assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: 'new password' })).status, 200);
  });
});

test('proving the email drops a password from an unverified registration', async () => {
  const { app, sent } = setup();
  await withServer(app, async (call) => {
    const squatter = await call('POST', '/auth/register', { email: 'ana@example.com', password: 'squatter pass' });
    await call('POST', '/auth/code', { email: 'ana@example.com' });
    const owner = await call('POST', '/auth/verify', { email: 'ana@example.com', code: sent[0].code });
    assert.equal(owner.status, 200);
    assert.equal(owner.body.account.id, squatter.body.account.id);
    assert.equal((await call('GET', '/auth/me', null, squatter.body.token)).status, 401);
    assert.equal((await call('POST', '/auth/login', { email: 'ana@example.com', password: 'squatter pass' })).status, 401);
  });
});

test('auth config tells the website the Google client ID', async () => {
  await withServer(setup().app, async (call) => {
    assert.deepEqual((await call('GET', '/auth/config')).body, { googleClientId: null });
  });
  await withServer(setup({ googleWebClientId: 'web-123.apps.googleusercontent.com' }).app, async (call) => {
    assert.deepEqual((await call('GET', '/auth/config')).body, { googleClientId: 'web-123.apps.googleusercontent.com' });
  });
});
