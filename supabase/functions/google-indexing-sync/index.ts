// google-indexing-sync — tells Google straight away when a teaching job page appears or goes away,
// using the Google Indexing API (which Google supports specifically for JobPosting pages).
//
// Runs every 15 minutes from pg_cron (see supabase/migrations/*_google_indexing_sync.sql).
// Each run compares the jobs in mwalimu_site_content with what Google was last told
// (public.mwalimu_indexing_state) and sends only the differences:
//   • new open job                       → URL_UPDATED  (Google crawls the new page)
//   • job closed (deadline passed)       → URL_UPDATED  (Google recrawls, sees "closed"/noindex, drops it)
//   • job unpublished, hidden or deleted → URL_DELETED  (page now returns 404)
//   • job renamed (new URL)              → URL_UPDATED for the new URL, URL_DELETED for the old one
//
// Secrets (Supabase → Edge Functions → Secrets):
//   GOOGLE_SERVICE_ACCOUNT_JSON  the service-account key file contents (until it is set, runs do nothing)
//   INDEXING_CRON_SECRET         shared with pg_cron via Vault; other callers are refused

const SITE = 'https://mwalimu.site';
const DAILY_LIMIT = 180;   // Google's default quota is 200 notifications a day; keep a margin.
const PER_RUN_LIMIT = 60;

type Job = { id: string; title: string; is_published: boolean; admin_hidden: boolean | null; deadline: string | null; created_at: string };
type State = { url: string; content_id: string | null; last_type: string; notified_at: string | null };
type Task = { url: string; content_id: string | null; type: 'URL_UPDATED' | 'URL_DELETED'; record: string };

// Must stay identical to slugFor() in functions/_lib/site.js and window.mwSlug in mwalimu-slug.js.
export function slugFor(title: string, id: string): string {
  let base = String(title || '')
    .normalize('NFKD').replace(/[̀-ͯ]/g, '')
    .toLowerCase().replace(/&/g, ' and ')
    .replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
  if (base.length > 70) {
    base = base.slice(0, 70);
    const cut = base.lastIndexOf('-');
    if (cut > 30) base = base.slice(0, cut);
  }
  return (base ? base + '-' : '') + id;
}

export function kampalaToday(): string {
  return new Intl.DateTimeFormat('en-CA', { timeZone: 'Africa/Kampala', year: 'numeric', month: '2-digit', day: '2-digit' }).format(new Date());
}

// Work out what Google needs to be told. `record` is the state we store after a successful call.
export function planTasks(jobs: Job[], state: State[], today: string): Task[] {
  const known = new Map(state.map(s => [s.url, s]));
  const byId = new Map(jobs.map(j => [j.id, j]));
  const newJobs: Task[] = [], changes: Task[] = [];
  const liveUrls = new Set<string>();

  const sorted = [...jobs].sort((a, b) => (a.deadline || '9999').localeCompare(b.deadline || '9999'));
  for (const job of sorted) {
    const live = job.is_published && !job.admin_hidden && (!job.deadline || job.deadline >= today);
    if (!live) continue;
    const url = `${SITE}/jobs/${slugFor(job.title, job.id)}`;
    liveUrls.add(url);
    if (known.get(url)?.last_type !== 'URL_UPDATED') newJobs.push({ url, content_id: job.id, type: 'URL_UPDATED', record: 'URL_UPDATED' });
  }

  for (const s of state) {
    if (s.last_type !== 'URL_UPDATED' || liveUrls.has(s.url)) continue;
    const job = s.content_id ? byId.get(s.content_id) : undefined;
    const sameUrl = job && `${SITE}/jobs/${slugFor(job.title, job.id)}` === s.url;
    if (job && sameUrl && job.is_published && !job.admin_hidden) {
      // Closed but still published: the page stays up as "closed" + noindex, so ask for a recrawl.
      changes.push({ url: s.url, content_id: s.content_id, type: 'URL_UPDATED', record: 'CLOSED' });
    } else {
      changes.push({ url: s.url, content_id: s.content_id, type: 'URL_DELETED', record: 'URL_DELETED' });
    }
  }
  // Brand-new vacancies first (soonest deadline first), then removals.
  return [...newJobs, ...changes];
}

/* ---------- Google auth (service-account JWT → access token) ---------- */

const b64url = (data: ArrayBuffer | string) => {
  const bytes = typeof data === 'string' ? new TextEncoder().encode(data) : new Uint8Array(data);
  let s = '';
  for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
};

export async function googleAccessToken(sa: { client_email: string; private_key: string; token_uri?: string }): Promise<string> {
  const pem = sa.private_key.replace(/-----[^-]+-----/g, '').replace(/\s+/g, '');
  const der = Uint8Array.from(atob(pem), c => c.charCodeAt(0));
  const key = await crypto.subtle.importKey('pkcs8', der, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['sign']);
  const now = Math.floor(Date.now() / 1000);
  const tokenUri = sa.token_uri || 'https://oauth2.googleapis.com/token';
  const unsigned = b64url(JSON.stringify({ alg: 'RS256', typ: 'JWT' })) + '.' + b64url(JSON.stringify({
    iss: sa.client_email, scope: 'https://www.googleapis.com/auth/indexing', aud: tokenUri, iat: now, exp: now + 3600,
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

/* ---------- Supabase (service role, server-side only) ---------- */

function rest(path: string, init: RequestInit = {}) {
  const url = Deno.env.get('SUPABASE_URL')!;
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
  return fetch(`${url}/rest/v1/${path}`, {
    ...init,
    headers: { apikey: key, Authorization: `Bearer ${key}`, 'Content-Type': 'application/json', ...(init.headers || {}) },
  });
}

async function restJson<T>(path: string): Promise<T> {
  const res = await rest(path);
  if (!res.ok) throw new Error(`Supabase ${path.split('?')[0]} ${res.status}: ${await res.text()}`);
  return res.json();
}

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json' } });

export async function handler(req: Request): Promise<Response> {
  const secret = Deno.env.get('INDEXING_CRON_SECRET');
  if (!secret || req.headers.get('x-mwalimu-cron-secret') !== secret) return json({ error: 'unauthorized' }, 401);

  const saRaw = Deno.env.get('GOOGLE_SERVICE_ACCOUNT_JSON');
  if (!saRaw) return json({ status: 'not_configured', message: 'Add the GOOGLE_SERVICE_ACCOUNT_JSON secret to start notifying Google.' });
  let sa;
  try { sa = JSON.parse(saRaw); } catch { return json({ status: 'failed', message: 'GOOGLE_SERVICE_ACCOUNT_JSON is not valid JSON' }, 500); }

  const since = new Date(Date.now() - 86400000).toISOString();
  const [jobs, state, recent] = await Promise.all([
    restJson<Job[]>('mwalimu_site_content?select=id,title,is_published,admin_hidden,deadline,created_at&content_type=eq.job'),
    restJson<State[]>('mwalimu_indexing_state?select=url,content_id,last_type,notified_at'),
    restJson<{ url: string }[]>(`mwalimu_indexing_state?select=url&notified_at=gte.${encodeURIComponent(since)}`),
  ]);

  const tasks = planTasks(jobs, state, kampalaToday());
  const budget = Math.max(0, Math.min(PER_RUN_LIMIT, DAILY_LIMIT - recent.length));
  const batch = tasks.slice(0, budget);
  if (!batch.length) return json({ status: 'ok', sent: 0, pending: tasks.length, quota_left: budget });

  const token = await googleAccessToken(sa);
  const results = [];
  for (const t of batch) {
    const res = await fetch('https://indexing.googleapis.com/v3/urlNotifications:publish', {
      method: 'POST',
      headers: { Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
      body: JSON.stringify({ url: t.url, type: t.type }),
    });
    const text = res.ok ? '' : (await res.text()).slice(0, 500);
    const ok = res.ok || (t.type === 'URL_DELETED' && res.status === 404);
    results.push({ url: t.url, type: t.type, status: res.status });
    await rest('mwalimu_indexing_state?on_conflict=url', {
      method: 'POST',
      headers: { Prefer: 'resolution=merge-duplicates' },
      body: JSON.stringify(ok
        ? { url: t.url, content_id: t.content_id, last_type: t.record, notified_at: new Date().toISOString(), last_status: res.status, last_error: null, updated_at: new Date().toISOString() }
        : { url: t.url, content_id: t.content_id, last_type: known(state, t.url) ?? 'PENDING', last_status: res.status, last_error: text, updated_at: new Date().toISOString() }),
    });
    if (res.status === 429) break; // quota reached; the rest waits for the next run
  }
  return json({ status: 'ok', sent: results.length, pending: tasks.length - results.length, results });
}

function known(state: State[], url: string) {
  return state.find(s => s.url === url)?.last_type;
}

if (typeof Deno !== 'undefined' && Deno.serve) {
  Deno.serve(req => handler(req).catch(e => json({ status: 'failed', message: String(e?.message || e) }, 500)));
}
