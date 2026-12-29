// DuaStella AI on the Claude CLI (AI_PROVIDER=claude-cli): only the
// accounts in AI_CLI_EMAILS may use it (it runs on a personal
// subscription); everyone else gets 503. The CLI is a fake `spawn`.
const test = require('node:test');
const assert = require('node:assert/strict');
const { EventEmitter } = require('node:events');
const { createApp } = require('../src/app');
const baseConfig = require('../src/config');
const { openDatabase } = require('../src/db');

function fakeSpawn(calls, { code = 0, out = 'hello', err = '' } = {}) {
  return (cmd, args) => {
    const child = new EventEmitter();
    child.stdout = new EventEmitter();
    child.stderr = new EventEmitter();
    child.kill = () => {};
    child.stdin = {
      end(input) {
        calls.push({ cmd, args, input });
        setImmediate(() => {
          if (out) child.stdout.emit('data', out);
          if (err) child.stderr.emit('data', err);
          child.emit('close', code);
        });
      },
    };
    return child;
  };
}

function setup(spawnOpts) {
  const sent = [];
  const calls = [];
  const mailer = { configured: true, async sendLoginCode(m) { sent.push(m); } };
  const db = openDatabase(':memory:');
  const config = {
    ...baseConfig,
    aiProvider: 'claude-cli',
    aiModel: 'claude-haiku-5-5',
    aiKey: '',
    aiCliEmails: ['me@example.com'],
    aiCliConcurrency: 2,
    eventsAiKey: '',
  };
  const app = createApp(config, { db, mailer, stripe: null, spawn: fakeSpawn(calls, spawnOpts) });
  return { app, db, sent, calls };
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

async function premiumToken(call, sent, db, email) {
  await call('POST', '/auth/code', { email });
  const { code } = sent[sent.length - 1];
  const token = (await call('POST', '/auth/verify', { email, code })).body.token;
  const account = db.raw.prepare('SELECT id FROM accounts WHERE email = ?').get(email.toLowerCase());
  db.saveSubscription({ userId: account.id, planId: 'lifetime', status: 'active' });
  return token;
}

test('only the listed email runs on the CLI; others get 503', async () => {
  const { app, db, sent, calls } = setup();
  await withServer(app, async (call) => {
    const mine = await premiumToken(call, sent, db, 'Me@Example.com');
    const ok = await call('POST', '/ai', { system: 'Be brief.', prompt: 'Hi' }, mine);
    assert.equal(ok.status, 200);
    assert.equal(ok.body.text, 'hello');
    assert.equal(calls[0].cmd, 'claude');
    assert.equal(calls[0].input, 'Hi');
    assert.deepEqual(calls[0].args.slice(0, 5), ['-p', '--model', 'claude-haiku-5-5', '--system-prompt', 'Be brief.']);

    const other = await premiumToken(call, sent, db, 'someone@example.com');
    assert.equal((await call('POST', '/ai', { prompt: 'Hi' }, other)).status, 503);
    assert.equal((await call('POST', '/ai/demo', { objective: 'Run' }, other)).status, 503);
    assert.equal(calls.length, 1, 'the other account never reached the CLI');

    const image = { mediaType: 'image/png', data: 'AAAA' };
    assert.equal((await call('POST', '/ai', { prompt: 'Hi', images: [image] }, mine)).status, 400);
  });
});

test('a usage limit from the CLI is passed on as busy', async () => {
  const { app, db, sent } = setup({ code: 1, out: '', err: 'Claude usage limit reached' });
  await withServer(app, async (call) => {
    const mine = await premiumToken(call, sent, db, 'me@example.com');
    assert.equal((await call('POST', '/ai', { prompt: 'Hi' }, mine)).status, 429);
  });
});
