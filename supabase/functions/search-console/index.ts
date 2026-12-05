// search-console — reads Google Search Console for mwalimu.site with the same service account as
// google-indexing-sync (GOOGLE_SERVICE_ACCOUNT_JSON). Used for SEO reports and sitemap submission.
// Protected by the INDEXING_CRON_SECRET header; body is JSON: { action, ...options }.
//   { action: "sites" }                                   properties the robot can access
//   { action: "sitemaps" }                                submitted sitemaps and their status
//   { action: "submit_sitemap", sitemap? }                (re)submit https://mwalimu.site/sitemap.xml
//   { action: "queries", days?, dimensions?, rowLimit?, filters? }   search analytics
//   { action: "inspect", url }                            URL Inspection (index status of one page)

/* ---------- Google auth (service-account JWT → access token) ---------- */

const b64url = (data: ArrayBuffer | string) => {
  const bytes = typeof data === 'string' ? new TextEncoder().encode(data) : new Uint8Array(data);
  let s = '';
  for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
};

async function googleAccessToken(sa: { client_email: string; private_key: string; token_uri?: string }, scope: string): Promise<string> {
  const pem = sa.private_key.replace(/-----[^-]+-----/g, '').replace(/\s+/g, '');
  const der = Uint8Array.from(atob(pem), c => c.charCodeAt(0));
  const key = await crypto.subtle.importKey('pkcs8', der, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['sign']);
  const now = Math.floor(Date.now() / 1000);
  const tokenUri = sa.token_uri || 'https://oauth2.googleapis.com/token';
  const unsigned = b64url(JSON.stringify({ alg: 'RS256', typ: 'JWT' })) + '.' + b64url(JSON.stringify({
    iss: sa.client_email, scope, aud: tokenUri, iat: now, exp: now + 3600,
  }));
  const sig = await crypto.subtle.sign('RSASSA-PKCS1-v1_5', key, new TextEncoder().encode(unsigned));
  const res = await fetch(tokenUri, {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({ grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer', assertion: unsigned + '.' + b64url(sig) }),
  });
  const body = await res.json();
  if (!res.ok || !body.access_token) throw new Error(`Google token error ${res.status}: ${body.error_description || body.error || 'unknown'}`);
  return body.access_token;
}

const SITEMAP = 'https://mwalimu.site/sitemap.xml';
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json' } });

async function pickProperty(token: string): Promise<string> {
  const res = await fetch('https://www.googleapis.com/webmasters/v3/sites', { headers: { Authorization: `Bearer ${token}` } });
  const body = await res.json();
  if (!res.ok) throw new Error(`sites ${res.status}: ${body?.error?.message || ''}`);
  const sites: string[] = (body.siteEntry || []).map((s: { siteUrl: string }) => s.siteUrl);
  return sites.find(s => s === 'sc-domain:mwalimu.site') || sites.find(s => s.includes('mwalimu.site')) || '';
}

async function google(token: string, url: string, init: RequestInit = {}) {
  const res = await fetch(url, { ...init, headers: { Authorization: `Bearer ${token}`, 'Content-Type': 'application/json', ...(init.headers || {}) } });
  const text = await res.text();
  let body: unknown = text;
  try { body = text ? JSON.parse(text) : {}; } catch { /* keep text */ }
  return { status: res.status, body };
}

const day = (offset: number) => new Date(Date.now() - offset * 86400000).toISOString().slice(0, 10);

async function handler(req: Request): Promise<Response> {
  const secret = Deno.env.get('INDEXING_CRON_SECRET');
  if (!secret || req.headers.get('x-mwalimu-cron-secret') !== secret) return json({ error: 'unauthorized' }, 401);
  const raw = Deno.env.get('GOOGLE_SERVICE_ACCOUNT_JSON');
  if (!raw) return json({ status: 'not_configured' });
  const opts = await req.json().catch(() => ({}));
  const token = await googleAccessToken(JSON.parse(raw), 'https://www.googleapis.com/auth/webmasters');

  if (opts.action === 'sites') return json(await google(token, 'https://www.googleapis.com/webmasters/v3/sites'));

  const property = opts.property || await pickProperty(token);
  if (!property) return json({ status: 'no_property', message: 'The service account cannot see mwalimu.site in Search Console yet.' });
  const base = `https://www.googleapis.com/webmasters/v3/sites/${encodeURIComponent(property)}`;

  switch (opts.action) {
    case 'sitemaps':
      return json({ property, ...(await google(token, `${base}/sitemaps`)) });
    case 'submit_sitemap': {
      const map = opts.sitemap || SITEMAP;
      return json({ property, sitemap: map, ...(await google(token, `${base}/sitemaps/${encodeURIComponent(map)}`, { method: 'PUT' })) });
    }
    case 'queries': {
      const days = Number(opts.days || 28);
      const query = {
        startDate: opts.startDate || day(days + 2), endDate: opts.endDate || day(2),
        dimensions: opts.dimensions || ['query'], rowLimit: Math.min(Number(opts.rowLimit || 100), 1000),
        ...(opts.filters ? { dimensionFilterGroups: [{ filters: opts.filters }] } : {}),
        dataState: 'all',
      };
      return json({ property, query, ...(await google(token, `${base}/searchAnalytics/query`, { method: 'POST', body: JSON.stringify(query) })) });
    }
    case 'inspect':
      return json({ property, ...(await google(token, 'https://searchconsole.googleapis.com/v1/urlInspection/index:inspect', {
        method: 'POST', body: JSON.stringify({ inspectionUrl: opts.url, siteUrl: property, languageCode: 'en-UG' }),
      })) });
    default:
      return json({ error: 'unknown action' }, 400);
  }
}

Deno.serve(req => handler(req).catch(e => json({ status: 'failed', message: String(e?.message || e) }, 500)));
