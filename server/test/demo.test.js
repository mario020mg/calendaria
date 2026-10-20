// The free demo (`POST /api/ai/demo`): signed in only, one successful call
// per email (kept after the account is deleted), and a failed call doesn't
// use it up. The AI provider is a fake `fetch`.
const test = require('node:test');
const assert = require('node:assert/strict');
const { createApp } = require('../src/app');
const baseConfig = require('../src/config');
const { openDatabase } = require('../src/db');
const { parseDemo, demoSystemPrompt } = require('../src/ai');

const answer = {
  objective: { name: 'Eat 100 hot dogs', deadline: '2027-03-01', unit: 'hot dogs', goal: 100 },
  profile: ['Stomach capacity for big meals', 'Fast chewing technique'],
  metrics: [{ builds: 'Stomach capacity', name: 'Practice meals', action: 'One timed practice meal', unit: 'meals', target: 40, minutesPerRep: 30 }],
  steps: [{ title: 'Build capacity', until: '2026-12-01', detail: 'Start small.' }],
};

function setup(replies) {
  const sent = [];
  const prompts = [];
  const mailer = { configured: true, async sendLoginCode(m) { sent.push(m); } };
  const fetch = async (url, init) => {
    prompts.push(JSON.parse(init.body));
    const reply = replies.shift();
    if (reply === 'fail') return { ok: false, status: 500, statusText: 'boom', json: async () => ({}) };
    return { ok: true, status: 200, json: async () => ({ content: [{ type: 'text', text: reply }] }) };
  };
  const db = openDatabase(':memory:');
  const config = { ...baseConfig, aiKey: 'test-key', aiProvider: 'anthropic', eventsAiKey: '' };
  const app = createApp(config, { db, mailer, stripe: null, fetch });
  return { app, sent, prompts };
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

async function signIn(call, sent, email) {
  await call('POST', '/auth/code', { email });
  const { code } = sent[sent.length - 1];
  return (await call('POST', '/auth/verify', { email, code })).body.token;
}

test('one free demo per email; failures give it back', async () => {
  const { app, sent, prompts } = setup(['fail', 'not json', JSON.stringify(answer), JSON.stringify(answer)]);
  await withServer(app, async (call) => {
    const body = { objective: 'Eat 100 hot dogs', language: 'es' };
    assert.equal((await call('POST', '/ai/demo', body)).status, 401);

    let token = await signIn(call, sent, 'ana@example.com');
    assert.equal((await call('POST', '/ai/demo', { objective: '  ' }, token)).status, 400);
    assert.equal((await call('POST', '/ai/demo', body, token)).status, 502, 'provider error');
    assert.equal((await call('POST', '/ai/demo', body, token)).status, 502, 'unusable answer');

    const ok = await call('POST', '/ai/demo', body, token);
    assert.equal(ok.status, 200);
    assert.equal(ok.body.demo.objective.name, 'Eat 100 hot dogs');
    assert.equal(ok.body.demo.metrics[0].target, 40);
    assert.match(prompts[2].system, /"es"/);
    assert.equal(prompts[2].messages[0].content, 'Eat 100 hot dogs');

    assert.equal((await call('POST', '/ai/demo', body, token)).status, 409);

    // Deleting the account and signing up again doesn't give a new one.
    assert.equal((await call('DELETE', '/auth/account', null, token)).status, 204);
    token = await signIn(call, sent, 'ana@example.com');
    assert.equal((await call('POST', '/ai/demo', body, token)).status, 409);
    assert.equal(prompts.length, 3);
  });
});

test('parseDemo keeps dates in range and drops unusable answers', () => {
  const now = new Date('2026-10-16T12:00:00Z');
  const demo = parseDemo(`Here you go: ${JSON.stringify({
    ...answer,
    objective: { ...answer.objective, deadline: '2030-01-01' },
    metrics: [...answer.metrics, { name: 'Bad', target: -3 }],
  })}`, now);
  assert.equal(demo.objective.deadline, '2027-01-14', 'out of range: 90 days from today');
  assert.equal(demo.metrics.length, 1);
  assert.equal(demo.steps[0].until, '2026-12-01');
  // Only what the app shows: no summary, weeks, events or the profile.
  assert.deepEqual(Object.keys(demo).sort(), ['metrics', 'objective', 'steps']);
  assert.match(demoSystemPrompt('es', '2026-10-16'), /ALREADY reached/);
  assert.equal(parseDemo('{"objective": {}}', now), null);
  assert.equal(parseDemo('I would rather not.', now), null);
});
