// End-to-end encrypted sync between a person's devices. The app encrypts
// every change record on the device with a key only the person's devices
// hold; this server only stores the ciphertext and hands it back.
//
//   POST /api/sync/push  (Bearer token) { records: [{ id, updatedAt, deviceId, nonce, ciphertext }] }
//                        -> { accepted, skipped, cursor }
//   GET  /api/sync/pull?since=<cursor>&limit=<n>  (Bearer token)
//                        -> { records: [{ id, updatedAt, deviceId, nonce, ciphertext }], cursor, more }
//
// `id` is an opaque record id chosen by the app (it should not reveal the
// table or contents), `updatedAt` the change time in epoch milliseconds,
// `deviceId` the device that made it, `nonce` and `ciphertext` base64.
// Nothing else is stored: no table names, no field values, no keys.
//
// One blob is kept per (account, id): a push replaces it only when its
// `updatedAt` is newer (ties go to the larger `deviceId`), so the server
// follows the same last-writer-wins rule as the app. Each stored blob gets a
// new, increasing `cursor`; pull returns the blobs whose cursor is greater
// than `since`, oldest first, in pages.
const express = require('express');

const ID_PATTERN = /^[A-Za-z0-9._:-]{1,128}$/;
const BASE64_PATTERN = /^[A-Za-z0-9+/_-]+={0,2}$/;
// Base64 of a 12-byte (AES-GCM) to 24-byte (XChaCha20) nonce, with room.
const MIN_NONCE = 8;
const MAX_NONCE = 64;
// One encrypted change record (base64 characters). Day plans and templates
// are a few KB; this leaves plenty of room.
const MAX_CIPHERTEXT = 128 * 1024;
const MAX_RECORDS_PER_PUSH = 500;
const BODY_LIMIT = '4mb';
const DEFAULT_PAGE = 500;
const MAX_PAGE = 1000;
// A pull page stops growing past this many ciphertext characters.
const PAGE_BYTES = 4 * 1024 * 1024;
// A change may not claim to be more than a day in the future, so one device
// with a wrong clock can't win every later conflict.
const MAX_CLOCK_SKEW_MS = 86400000;

// The record at [index], checked; or a string saying what is wrong.
function parseRecord(value, index, now) {
  if (!value || typeof value !== 'object') return `records[${index}] must be an object`;
  const { id, updatedAt, deviceId, nonce, ciphertext } = value;
  if (typeof id !== 'string' || !ID_PATTERN.test(id)) return `records[${index}].id is invalid`;
  if (!Number.isSafeInteger(updatedAt) || updatedAt <= 0 || updatedAt > now + MAX_CLOCK_SKEW_MS) {
    return `records[${index}].updatedAt must be epoch milliseconds, not in the future`;
  }
  if (typeof deviceId !== 'string' || !ID_PATTERN.test(deviceId)) {
    return `records[${index}].deviceId is invalid`;
  }
  if (typeof nonce !== 'string' || nonce.length < MIN_NONCE || nonce.length > MAX_NONCE
    || !BASE64_PATTERN.test(nonce)) {
    return `records[${index}].nonce must be base64`;
  }
  if (typeof ciphertext !== 'string' || !ciphertext || ciphertext.length > MAX_CIPHERTEXT
    || !BASE64_PATTERN.test(ciphertext)) {
    return `records[${index}].ciphertext must be base64, at most ${MAX_CIPHERTEXT} characters`;
  }
  return { id, updatedAt, deviceId, nonce, ciphertext };
}

function createSync({ config, db, auth }) {
  // Requests (push and pull) per account in a one-minute window.
  const requests = new Map();
  function allowed(accountId, now) {
    const entry = requests.get(accountId);
    if (!entry || now - entry.start >= 60000) {
      requests.set(accountId, { start: now, count: 1 });
      if (requests.size > 10000) requests.clear();
      return true;
    }
    entry.count += 1;
    return entry.count <= config.syncRequestsPerMinute;
  }

  function rateLimit(req, res, next) {
    if (allowed(req.account.id, Date.now())) return next();
    res.set('Retry-After', '60');
    res.status(429).json({ error: 'Too many sync requests, try again in a minute' });
  }

  const router = express.Router();

  router.post('/sync/push', express.json({ limit: BODY_LIMIT }), auth.requireAccount, rateLimit, (req, res) => {
    const list = req.body && req.body.records;
    if (!Array.isArray(list) || list.length > MAX_RECORDS_PER_PUSH) {
      return res.status(400).json({ error: `records must be an array of at most ${MAX_RECORDS_PER_PUSH}` });
    }
    const now = Date.now();
    const records = [];
    for (let i = 0; i < list.length; i += 1) {
      const record = parseRecord(list[i], i, now);
      if (typeof record === 'string') return res.status(400).json({ error: record });
      records.push(record);
    }
    const result = db.pushSyncRecords(req.account.id, records, config.syncMaxAccountBytes);
    if (result.tooLarge) {
      return res.status(413).json({ error: 'Sync storage limit reached for this account' });
    }
    res.json({ accepted: result.accepted, skipped: result.skipped, cursor: result.cursor });
  });

  router.get('/sync/pull', auth.requireAccount, rateLimit, (req, res) => {
    const since = req.query.since === undefined || req.query.since === '' ? 0 : Number(req.query.since);
    if (!Number.isSafeInteger(since) || since < 0) {
      return res.status(400).json({ error: 'since must be a cursor from an earlier push or pull' });
    }
    const asked = req.query.limit === undefined ? DEFAULT_PAGE : Number(req.query.limit);
    if (!Number.isSafeInteger(asked) || asked < 1) {
      return res.status(400).json({ error: 'limit must be a positive integer' });
    }
    const limit = Math.min(asked, MAX_PAGE);
    // One extra row tells whether there is more after this page.
    const rows = db.pullSyncRecords(req.account.id, since, limit + 1);
    const records = [];
    let size = 0;
    let cursor = since;
    for (const row of rows) {
      if (records.length === limit || (records.length && size + row.ciphertext.length > PAGE_BYTES)) break;
      size += row.ciphertext.length;
      cursor = row.seq;
      records.push({
        id: row.record_id,
        updatedAt: row.updated_at,
        deviceId: row.device_id,
        nonce: row.nonce,
        ciphertext: row.ciphertext,
      });
    }
    res.json({ records, cursor, more: records.length < rows.length });
  });

  return { router };
}

module.exports = { createSync, parseRecord };
