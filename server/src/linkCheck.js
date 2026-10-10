// Link checker for AI-suggested events: a URL counts as alive only if it
// answers with a 2xx/3xx status. HEAD is tried first; many sites reject or
// mishandle HEAD, so anything else falls back to a GET.
const { isIP } = require('net');

const USER_AGENT = 'Mozilla/5.0 (compatible; DuastellaLinkCheck/1.0)';

// The URLs come from the AI, so never let them point the server at itself or
// at its private network.
function isPrivateHost(hostname) {
  const host = hostname.replace(/^\[|\]$/g, '').toLowerCase();
  if (host === 'localhost' || host.endsWith('.localhost') || host.endsWith('.local')) return true;
  const version = isIP(host);
  if (version === 4) {
    const [a, b] = host.split('.').map(Number);
    return a === 0 || a === 10 || a === 127 || (a === 169 && b === 254)
      || (a === 172 && b >= 16 && b <= 31) || (a === 192 && b === 168) || (a === 100 && b >= 64 && b <= 127);
  }
  if (version === 6) {
    return host === '::' || host === '::1' || host.startsWith('fc') || host.startsWith('fd')
      || host.startsWith('fe80') || host.startsWith('::ffff:');
  }
  return false;
}

const isAliveStatus = (status) => status >= 200 && status < 400;

async function request(fetchImpl, url, method, timeoutMs) {
  const response = await fetchImpl(url, {
    method,
    redirect: 'follow',
    headers: { 'user-agent': USER_AGENT, accept: 'text/html,*/*;q=0.8' },
    signal: AbortSignal.timeout(timeoutMs),
  });
  // Don't download the page; the status is all we need.
  if (response.body && typeof response.body.cancel === 'function') {
    response.body.cancel().catch(() => {});
  }
  return response.status;
}

async function isLinkAlive(fetchImpl, url, timeoutMs) {
  let parsed;
  try {
    parsed = new URL(url);
  } catch (err) {
    return false;
  }
  if (parsed.protocol !== 'http:' && parsed.protocol !== 'https:') return false;
  if (isPrivateHost(parsed.hostname)) return false;
  try {
    if (isAliveStatus(await request(fetchImpl, url, 'HEAD', timeoutMs))) return true;
  } catch (err) {
    // Fall through to GET.
  }
  try {
    return isAliveStatus(await request(fetchImpl, url, 'GET', timeoutMs));
  } catch (err) {
    return false;
  }
}

// Returns the items whose `url` is alive, in their original order. At most
// `concurrency` URLs are checked at once, and each distinct URL only once.
async function filterLiveLinks(items, { fetchImpl, timeoutMs, concurrency }) {
  const urls = [...new Set(items.map((item) => item.url))];
  const alive = new Map();
  let next = 0;
  const worker = async () => {
    while (next < urls.length) {
      const url = urls[next];
      next += 1;
      alive.set(url, await isLinkAlive(fetchImpl, url, timeoutMs));
    }
  };
  const workers = Array.from({ length: Math.max(1, Math.min(concurrency, urls.length)) }, worker);
  await Promise.all(workers);
  return items.filter((item) => alive.get(item.url) === true);
}

module.exports = { filterLiveLinks, isLinkAlive };
