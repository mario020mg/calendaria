const test = require('node:test');
const assert = require('node:assert/strict');

const { normalizeEvent, parseWeekdays, buildPrompt } = require('../src/events');

const range = { from: '2026-11-01', to: '2026-11-30' };
const base = { name: 'Chess open', date: '2026-11-07', place: 'Club, Madrid', url: 'https://example.com/e' };

test('weekdays: none, all or invalid means any day', () => {
  assert.equal(parseWeekdays(undefined), null);
  assert.equal(parseWeekdays([]), null);
  assert.equal(parseWeekdays([1, 2, 3, 4, 5, 6, 7]), null);
  assert.equal(parseWeekdays(['x', 9, 0]), null);
  assert.deepEqual(parseWeekdays([7, 6, 6]), [6, 7]);
});

test('an event on a day that was not chosen is dropped', () => {
  // 2026-11-07 is a Saturday, 2026-11-09 a Monday.
  assert.ok(normalizeEvent(base, { ...range, weekdays: [6, 7] }));
  assert.equal(normalizeEvent({ ...base, date: '2026-11-09' }, { ...range, weekdays: [6, 7] }), null);
  assert.ok(normalizeEvent({ ...base, date: '2026-11-09' }, range));
});

test('time and address are kept when the AI gives them', () => {
  const e = normalizeEvent({ ...base, time: '9:30', address: 'Calle Mayor 1, Madrid' }, range);
  assert.equal(e.time, '09:30');
  assert.equal(e.address, 'Calle Mayor 1, Madrid');
  const none = normalizeEvent({ ...base, time: 'all day', address: '' }, range);
  assert.equal(none.time, null);
  assert.equal(none.address, null);
});

test('the prompt names the days and the distance', () => {
  const prompt = buildPrompt({
    objective: { title: 'Play chess', description: '' },
    city: 'Madrid',
    onlineOnly: false,
    language: 'es',
    from: '2026-11-01',
    to: '2026-11-30',
    today: '2026-10-27',
    weekdays: [6, 7],
    radiusKm: 25,
  });
  assert.match(prompt, /Saturday, Sunday/);
  assert.match(prompt, /within about 25 km of Madrid/i);
  assert.match(prompt, /between 2026-11-01 and 2026-11-30/);
});
