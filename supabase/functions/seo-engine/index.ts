// seo-engine — the self-running SEO loop for mwalimu.site.
//
// Called by pg_cron with { "task": "<name>" } and the x-mwalimu-cron-secret header.
// Tasks (schedules live in supabase/migrations/*_seo_autopilot_schedule.sql):
//   collect   daily    Google Search Console search data → seo_search_daily
//   inspect   hourly   Google URL Inspection for sitemap pages → seo_url_status; boosts pages
//                      that stay unindexed so the site links to them more prominently
//   enrich    20 min   reads each uploaded PDF/Word/image with Gemini → resource_seo summary,
//                      topics, sample questions, FAQ shown on the resource's page
//   hubs      daily    writes intros/FAQs for class & subject pages → hub_seo
//   gaps      weekly   finds searches the site has no files for → seo_wishlist (admin dashboard)
//   optimize  weekly   tests better titles/descriptions on pages close to page 1 → seo_overrides,
//                      keeps winners and reverts losers after 4 weeks
//   health    daily    checks the live site, sitemap and Google; reverts overrides that break
//   report    weekly   summary for the admin dashboard → seo_reports; resubmits the sitemap
//
// Secrets: GOOGLE_SERVICE_ACCOUNT_JSON (Search Console owner), INDEXING_CRON_SECRET, and for writing:
// CLOUDFLARE_ACCOUNT_ID + CLOUDFLARE_API_TOKEN (Workers AI, same as Mwalimu AI) with GEMINI_API_KEY as fallback,
// and MWALIMU_FILES_KEY to read files kept in Cloudflare R2.

const SITE = 'https://mwalimu.site';
const PROPERTY = 'sc-domain:mwalimu.site';
const GEMINI_MODEL = 'gemini-2.5-flash';
const CF_MODEL = '@cf/meta/llama-3.3-70b-instruct-fp8-fast';
const BUCKET = 'mwalimu-resources';
const TIME_BUDGET_MS = 110_000;

/* =========================================================================================
   Shared helpers
   ========================================================================================= */

const env = (k: string) => Deno.env.get(k) || '';
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json' } });
const sleep = (ms: number) => new Promise(r => setTimeout(r, ms));
const dayStr = (offsetDays: number) => new Date(Date.now() - offsetDays * 86400000).toISOString().slice(0, 10);

// Must stay identical to slugFor() in functions/_lib/site.js.
export function slugFor(title: string, id: string): string {
  let base = String(title || '').normalize('NFKD').replace(/[̀-ͯ]/g, '')
    .toLowerCase().replace(/&/g, ' and ').replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
  if (base.length > 70) { base = base.slice(0, 70); const cut = base.lastIndexOf('-'); if (cut > 30) base = base.slice(0, cut); }
  return (base ? base + '-' : '') + id;
}

// Must stay in step with functions/_lib/curriculum.js.
export function classLong(code: string): string | null {
  const m = String(code || '').toUpperCase().match(/^([PS])([1-7])$/);
  return m ? `${m[1] === 'P' ? 'Primary' : 'Senior'} ${m[2]}` : null;
}
export const subjectSlug = (s: string) => String(s || '').toLowerCase().replace(/&/g, ' and ').replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
export function hubPath(cls: string, subject?: string): string | null {
  const long = classLong(cls);
  return long ? '/resources/' + long.toLowerCase().replace(' ', '-') + (subject ? '-' + subjectSlug(subject) : '') : null;
}

/* ---------- Supabase REST (service role) ---------- */

async function rest(path: string, init: RequestInit = {}): Promise<any> {
  const key = env('SUPABASE_SERVICE_ROLE_KEY');
  const res = await fetch(`${env('SUPABASE_URL')}/rest/v1/${path}`, {
    ...init,
    headers: { apikey: key, Authorization: `Bearer ${key}`, 'Content-Type': 'application/json', ...(init.headers || {}) },
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`db ${path.split('?')[0]} ${res.status}: ${text.slice(0, 300)}`);
  return text ? JSON.parse(text) : null;
}
const select = (path: string) => rest(path);
// Supabase returns at most 1,000 rows per request; page through longer lists.
async function selectAll(path: string): Promise<any[]> {
  const out: any[] = [];
  for (let offset = 0; ; offset += 1000) {
    const page: any[] = await rest(`${path}${path.includes('?') ? '&' : '?'}limit=1000&offset=${offset}`);
    out.push(...page);
    if (page.length < 1000) return out;
  }
}
const rpc = (fn: string, args: unknown) => rest(`rpc/${fn}`, { method: 'POST', body: JSON.stringify(args) });
type Agg = { key: string; clicks: number; impressions: number; avg_position: number };
const agg = async (from: string, to: string, dim: 'page' | 'query'): Promise<Agg[]> =>
  (await rpc('seo_agg', { p_from: from, p_to: to, p_dim: dim }) || []).map((r: any) => ({ ...r, clicks: Number(r.clicks), impressions: Number(r.impressions), avg_position: Number(r.avg_position || 0) }));
async function upsert(table: string, rows: unknown[], onConflict?: string) {
  for (let i = 0; i < rows.length; i += 500) {
    await rest(`${table}${onConflict ? `?on_conflict=${onConflict}` : ''}`, {
      method: 'POST', headers: { Prefer: 'resolution=merge-duplicates,return=minimal' }, body: JSON.stringify(rows.slice(i, i + 500)),
    });
  }
}
const patch = (table: string, filter: string, values: unknown) =>
  rest(`${table}?${filter}`, { method: 'PATCH', headers: { Prefer: 'return=minimal' }, body: JSON.stringify(values) });

/* ---------- Google auth ---------- */

const b64url = (data: ArrayBuffer | string) => {
  const bytes = typeof data === 'string' ? new TextEncoder().encode(data) : new Uint8Array(data);
  let s = ''; for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
};
let cachedToken: { token: string; exp: number } | null = null;
async function googleToken(): Promise<string> {
  if (cachedToken && cachedToken.exp > Date.now() + 60_000) return cachedToken.token;
  const sa = JSON.parse(env('GOOGLE_SERVICE_ACCOUNT_JSON'));
  const der = Uint8Array.from(atob(sa.private_key.replace(/-----[^-]+-----/g, '').replace(/\s+/g, '')), c => c.charCodeAt(0));
  const key = await crypto.subtle.importKey('pkcs8', der, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['sign']);
  const now = Math.floor(Date.now() / 1000);
  const aud = sa.token_uri || 'https://oauth2.googleapis.com/token';
  const unsigned = b64url(JSON.stringify({ alg: 'RS256', typ: 'JWT' })) + '.' +
    b64url(JSON.stringify({ iss: sa.client_email, scope: 'https://www.googleapis.com/auth/webmasters', aud, iat: now, exp: now + 3600 }));
  const sig = await crypto.subtle.sign('RSASSA-PKCS1-v1_5', key, new TextEncoder().encode(unsigned));
  const res = await fetch(aud, { method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({ grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer', assertion: unsigned + '.' + b64url(sig) }) });
  const body = await res.json();
  if (!body.access_token) throw new Error('Google token: ' + (body.error_description || body.error));
  cachedToken = { token: body.access_token, exp: Date.now() + 3500_000 };
  return body.access_token;
}
async function gsc(path: string, init: RequestInit = {}): Promise<any> {
  const res = await fetch(path.startsWith('http') ? path : `https://www.googleapis.com/webmasters/v3/sites/${encodeURIComponent(PROPERTY)}${path}`, {
    ...init, headers: { Authorization: `Bearer ${await googleToken()}`, 'Content-Type': 'application/json', ...(init.headers || {}) },
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`Google ${res.status}: ${text.slice(0, 300)}`);
  return text ? JSON.parse(text) : {};
}

/* ---------- AI writing: Cloudflare Workers AI first, Gemini as fallback ---------- */

function parseJson(text: string): any {
  const t = text.replace(/^```(?:json)?\s*|\s*```$/g, '').trim();
  try { return JSON.parse(t); } catch { /* fall through */ }
  const m = t.match(/\{[\s\S]*\}/);
  if (m) return JSON.parse(m[0]);
  throw new Error('AI returned non-JSON');
}

const cfBase = () => `https://api.cloudflare.com/client/v4/accounts/${env('CLOUDFLARE_ACCOUNT_ID')}/ai`;

async function cloudflareAI(prompt: string, maxTokens: number): Promise<any> {
  const res = await fetch(`${cfBase()}/run/${CF_MODEL}`, {
    method: 'POST',
    headers: { Authorization: `Bearer ${env('CLOUDFLARE_API_TOKEN')}`, 'Content-Type': 'application/json' },
    body: JSON.stringify({
      messages: [
        { role: 'system', content: 'You write accurate, plain-English web copy for Mwalimu.site, a platform for teachers in Uganda. Reply with a single JSON object only.' },
        { role: 'user', content: prompt },
      ],
      max_tokens: maxTokens, temperature: 0.3, response_format: { type: 'json_object' },
    }),
  });
  const body = await res.json().catch(() => ({}));
  if (!res.ok || body.success === false) throw new Error(`Cloudflare AI ${res.status}: ${JSON.stringify(body.errors || body).slice(0, 200)}`);
  const r = body.result?.response;
  return typeof r === 'string' ? parseJson(r) : r;
}

async function geminiAI(prompt: string, maxTokens: number): Promise<any> {
  const res = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'x-goog-api-key': env('GEMINI_API_KEY') },
    body: JSON.stringify({ contents: [{ role: 'user', parts: [{ text: prompt }] }],
      generationConfig: { responseMimeType: 'application/json', temperature: 0.3, maxOutputTokens: maxTokens, thinkingConfig: { thinkingBudget: 0 } } }),
  });
  const body = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(`Gemini ${res.status}: ${body?.error?.message?.slice(0, 150) || ''}`);
  return parseJson(body?.candidates?.[0]?.content?.parts?.map((p: any) => p.text || '').join('') || '');
}

async function llm(prompt: string, maxTokens = 1500): Promise<any> {
  const errors: string[] = [];
  for (const [name, fn] of [['cloudflare', cloudflareAI], ['gemini', geminiAI]] as const) {
    if (name === 'cloudflare' && !env('CLOUDFLARE_API_TOKEN')) continue;
    if (name === 'gemini' && !env('GEMINI_API_KEY')) continue;
    for (let attempt = 0; attempt < 2; attempt++) {
      try { return await fn(prompt, maxTokens); }
      catch (e) { errors.push(String((e as Error).message || e)); if (!/429|5\d\d|non-JSON/.test(String(e))) break; await sleep(3000); }
    }
  }
  throw new Error('AI unavailable: ' + errors.join(' | ').slice(0, 400));
}

// The converter returns "# file / ## Metadata (author, dates…) / ## Contents / ### Page N …".
// Keep only the document's own text.
export function bodyText(md: string): string {
  const at = md.search(/^## Contents\s*$/m);
  const t = at >= 0 ? md.slice(at).replace(/^## Contents\s*$/m, '') : md.replace(/^## Metadata[\s\S]*?(?=^## |$(?![\s\S]))/m, '');
  return t.replace(/^#{1,4} *(Page|Sheet|Slide) *\d+.*$/gim, '').replace(/^# .*$/m, '').replace(/[ \t]+\n/g, '\n').replace(/\n{3,}/g, '\n\n').trim();
}

// Scanned PDFs and photos have no text layer; Gemini can read them as images (needs Gemini billing).
async function geminiReadFile(bytes: Uint8Array, mime: string, prompt: string): Promise<any> {
  let bin = '';
  for (let i = 0; i < bytes.length; i += 0x8000) bin += String.fromCharCode(...bytes.subarray(i, i + 0x8000));
  const res = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent`, {
    method: 'POST', headers: { 'Content-Type': 'application/json', 'x-goog-api-key': env('GEMINI_API_KEY') },
    body: JSON.stringify({ contents: [{ role: 'user', parts: [{ inline_data: { mime_type: mime, data: btoa(bin) } }, { text: prompt }] }],
      generationConfig: { responseMimeType: 'application/json', temperature: 0.2, maxOutputTokens: 1500, thinkingConfig: { thinkingBudget: 0 } } }),
  });
  const body = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(`Gemini ${res.status}: ${body?.error?.message?.slice(0, 120) || ''}`);
  return parseJson(body?.candidates?.[0]?.content?.parts?.map((p: any) => p.text || '').join('') || '');
}

// Convert a PDF / Word / PowerPoint / Excel / image file to text with Cloudflare's converter.
async function fileToText(bytes: Uint8Array, name: string, mime: string): Promise<string> {
  const form = new FormData();
  form.append('files', new Blob([bytes as BlobPart], { type: mime || 'application/octet-stream' }), name);
  const res = await fetch(`${cfBase()}/tomarkdown`, { method: 'POST', headers: { Authorization: `Bearer ${env('CLOUDFLARE_API_TOKEN')}` }, body: form });
  const body = await res.json().catch(() => ({}));
  if (!res.ok || body.success === false) throw new Error(`converter ${res.status}: ${JSON.stringify(body.errors || body).slice(0, 200)}`);
  const doc = (body.result || [])[0] || {};
  if (doc.format === 'error') throw new Error('converter: ' + String(doc.error || doc.data).slice(0, 200));
  return String(doc.data || '');
}

/* ---------- Live site ---------- */

async function sitemapUrls(): Promise<string[]> {
  const res = await fetch(`${SITE}/sitemap.xml`, { headers: { 'Cache-Control': 'no-cache' } });
  if (!res.ok) throw new Error('sitemap ' + res.status);
  return [...(await res.text()).matchAll(/<loc>([^<]+)<\/loc>/g)].map(m => m[1].replace(/&amp;/g, '&'));
}

function pageMeta(html: string) {
  const pick = (re: RegExp) => (html.match(re)?.[1] || '').replace(/&amp;/g, '&').replace(/&#39;/g, "'").replace(/&quot;/g, '"').trim();
  return {
    title: pick(/<title>([\s\S]*?)<\/title>/i),
    description: pick(/<meta name="description" content="([^"]*)"/i),
    h1: pick(/<h1[^>]*>([\s\S]*?)<\/h1>/i).replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' '),
    lede: pick(/<p class="lede">([\s\S]*?)<\/p>/i).replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').slice(0, 600),
    canonical: pick(/<link rel="canonical" href="([^"]+)"/i),
    hasLd: /application\/ld\+json/.test(html),
  };
}

/* =========================================================================================
   Tasks
   ========================================================================================= */

type Ctx = { started: number; out: Record<string, unknown> };
const timeLeft = (c: Ctx) => TIME_BUDGET_MS - (Date.now() - c.started);

/* ---------- Search Console headline numbers ---------- */
// Google leaves rare searches out of any request that asks for the query, to protect searchers'
// privacy, so adding up seo_search_daily gives far less than Search Console shows. Totals therefore
// come from requests without the query.
type Totals = { clicks: number; impressions: number; position: number | null };
export function sumDays(rows: any[], from: string, to: string): Totals {
  const d = rows.filter(r => r.keys[0] >= from && r.keys[0] <= to);
  const clicks = d.reduce((s, r) => s + r.clicks, 0), impressions = d.reduce((s, r) => s + r.impressions, 0);
  return { clicks, impressions, position: impressions ? +(d.reduce((s, r) => s + r.position * r.impressions, 0) / impressions).toFixed(1) : null };
}
async function searchRows(startDate: string, endDate: string, dimension: 'date' | 'page'): Promise<any[]> {
  const body = await gsc('/searchAnalytics/query', { method: 'POST', body: JSON.stringify({
    startDate, endDate, dimensions: [dimension], rowLimit: 25000, dataState: 'all' }) });
  return body.rows || [];
}
async function googleTotals() {
  const end = dayStr(1);
  const rows = await searchRows(dayStr(90), end, 'date');
  return { end, updated: new Date().toISOString(),
    last7: sumDays(rows, dayStr(7), end), prev7: sumDays(rows, dayStr(14), dayStr(8)), last90: sumDays(rows, dayStr(90), end) };
}

/* ---------- collect: Search Console → seo_search_daily ---------- */
async function collect(c: Ctx) {
  const [latest] = await select('seo_search_daily?select=date&order=date.desc&limit=1');
  // First run backfills 16 months (Google's maximum); later runs re-read the last 5 days,
  // because Google keeps revising the most recent days.
  const start = latest ? dayStr(6) : dayStr(480);
  const end = dayStr(1);
  let startRow = 0, total = 0;
  while (timeLeft(c) > 15_000) {
    const body = await gsc('/searchAnalytics/query', { method: 'POST', body: JSON.stringify({
      startDate: start, endDate: end, dimensions: ['date', 'query', 'page'], rowLimit: 25000, startRow, dataState: 'all',
    }) });
    const rows = (body.rows || []).map((r: any) => ({
      date: r.keys[0], query: r.keys[1].slice(0, 500), page: r.keys[2], clicks: r.clicks, impressions: r.impressions, ctr: r.ctr, position: r.position,
    }));
    if (rows.length) await upsert('seo_search_daily', rows);
    total += rows.length;
    if (rows.length < 25000) break;
    startRow += 25000;
  }
  c.out.rows = total; c.out.range = [start, end];
  // Refresh the dashboard's headline numbers every day, not only when the weekly report is written.
  const [last] = await select('seo_reports?select=week_start,report&order=week_start.desc&limit=1');
  if (last) await patch('seo_reports', `week_start=eq.${last.week_start}`, { report: { ...last.report, google: await googleTotals() } });
}

/* ---------- inspect: URL Inspection → seo_url_status, boosting ---------- */
async function inspect(c: Ctx) {
  const urls = await sitemapUrls();
  const known: any[] = await selectAll('seo_url_status?select=url,in_sitemap');
  const knownSet = new Set(known.map(k => k.url));
  const inMap = new Set(urls);
  const fresh = urls.filter(u => !knownSet.has(u)).map(url => ({ url, in_sitemap: true }));
  if (fresh.length) await upsert('seo_url_status', fresh);
  const gone = known.filter(k => k.in_sitemap && !inMap.has(k.url)).map(k => k.url);
  for (const u of gone) await patch('seo_url_status', `url=eq.${encodeURIComponent(u)}`, { in_sitemap: false, boosted: false });
  const back = known.filter(k => !k.in_sitemap && inMap.has(k.url)).map(k => k.url);
  for (const u of back) await patch('seo_url_status', `url=eq.${encodeURIComponent(u)}`, { in_sitemap: true });

  const d3 = new Date(Date.now() - 3 * 86400000).toISOString();
  const d30 = new Date(Date.now() - 30 * 86400000).toISOString();
  const due: any[] = await select(`seo_url_status?select=url,first_seen,indexed,inspections&in_sitemap=eq.true` +
    `&or=(last_inspected.is.null,and(indexed.eq.false,last_inspected.lt.${d3}),last_inspected.lt.${d30})` +
    `&order=last_inspected.asc.nullsfirst&limit=60`);

  let done = 0;
  for (const row of due) {
    if (timeLeft(c) < 8_000) break;
    try {
      const r = await gsc('https://searchconsole.googleapis.com/v1/urlInspection/index:inspect', {
        method: 'POST', body: JSON.stringify({ inspectionUrl: row.url, siteUrl: PROPERTY, languageCode: 'en' }),
      });
      const s = r.inspectionResult?.indexStatusResult || {};
      const indexed = s.verdict === 'PASS';
      const ageDays = (Date.now() - new Date(row.first_seen).getTime()) / 86400000;
      await patch('seo_url_status', `url=eq.${encodeURIComponent(row.url)}`, {
        last_inspected: new Date().toISOString(), verdict: s.verdict || null, coverage_state: s.coverageState || null,
        google_canonical: s.googleCanonical || null, last_crawl: s.lastCrawlTime || null, indexed,
        // Pages still not indexed a week after appearing get linked from the homepage and resources page.
        boosted: !indexed && ageDays >= 7,
        inspections: (row.inspections || 0) + 1,
      });
      done++;
    } catch (e) {
      if (String(e).includes('429')) break; // daily quota (2,000) reached
      c.out.lastError = String(e);
    }
  }
  c.out = { ...c.out, sitemap: urls.length, newUrls: fresh.length, removed: gone.length, inspected: done };
}

/* ---------- enrich: read uploaded files → resource_seo ---------- */
const READABLE = /\.(pdf|docx?|pptx?|xlsx?|odt|png|jpe?g|webp)$/i;
const MAX_FILE_BYTES = 12_000_000;
const PER_RUN = 4;

async function enrich(c: Ctx) {
  const resources: any[] = await selectAll('resources?select=id,title,class_level,subject,term,resource_type,description,file_path,file_name,mime_type,file_size_bytes,updated_at&is_published=eq.true&order=created_at.desc');
  const done: any[] = await selectAll('resource_seo?select=resource_id,source_updated_at,status,generated_at,error');
  const doneMap = new Map(done.map(d => [d.resource_id, d]));
  const todo = resources.filter(r => {
    const d = doneMap.get(r.id);
    if (!d) return true;
    if (d.status === 'error') return Date.now() - new Date(d.generated_at).getTime() > 6 * 3600_000;   // retry later
    if (d.status === 'skipped' && /scanned|image reading/.test(d.error || '')) return Date.now() - new Date(d.generated_at).getTime() > 7 * 86400000;
    return d.status !== 'skipped' && !!r.updated_at && !!d.source_updated_at && new Date(r.updated_at) > new Date(d.source_updated_at);
  });
  let ok = 0, failed = 0, processed = 0;
  const now = () => new Date().toISOString();
  for (const r of todo) {
    if (processed >= PER_RUN || timeLeft(c) < 45_000) break;
    processed++;
    const name = String(r.file_name || r.file_path || '');
    try {
      if (!r.file_path || !READABLE.test(name) || Number(r.file_size_bytes || 0) > MAX_FILE_BYTES) {
        await upsert('resource_seo', [{ resource_id: r.id, status: 'skipped', error: `not readable (${name}, ${r.file_size_bytes} bytes)`, source_updated_at: r.updated_at, generated_at: now() }]);
        continue;
      }
      const bytes = await storageDownload(r.file_path);
      const text = bodyText(await fileToText(bytes, name.split('/').pop()!, r.mime_type));
      const instructions = `Write the description for a teaching resource page on Mwalimu.site (Uganda, NCDC curriculum, UNEB exams).
Title: ${r.title}
Class: ${classLong(r.class_level) || r.class_level} (${r.class_level})
Subject: ${r.subject}
Term: ${r.term || 'not stated'}
Type: ${r.resource_type}
Uploader's note: ${r.description || 'none'}

Return JSON with exactly these keys:
{"unreadable": false,
 "summary": "90-150 words describing what this document actually contains: topics, kind of tasks or content, the class and term it suits, how a teacher or student can use it. Mention the class in full (e.g. Senior 6) and the subject.",
 "topics": ["up to 10 short syllabus topic names that really appear in the document"],
 "sample_questions": ["if it is a test, exam, exercise or worksheet: up to 4 questions taken from it, shortened if long; otherwise []"],
 "faq": [{"q": "a question a teacher might search about this resource", "a": "1-2 sentences answered from the document"}]}
Give 2 or 3 faq items. STRICT: every topic, question and statement must come from the document itself — never guess or use general knowledge of the subject. Do not mention authors, file formats, software, phone numbers or school contacts. If the document has too little readable content, return {"unreadable": true}.`;
      let out: any;
      if (text.replace(/\s/g, '').length >= 300) {
        out = await llm(`${instructions}\n\nDOCUMENT TEXT (may be cut short):\n"""\n${text.slice(0, 14000)}\n"""`, 1400);
      } else if (env('GEMINI_API_KEY') && /\.(pdf|png|jpe?g|webp)$/i.test(name)) {
        const mime = /\.pdf$/i.test(name) ? 'application/pdf' : /\.png$/i.test(name) ? 'image/png' : /\.webp$/i.test(name) ? 'image/webp' : 'image/jpeg';
        try { out = await geminiReadFile(bytes, mime, instructions); }
        catch (e) { out = { unreadable: true, reason: 'scanned file; image reading unavailable: ' + String(e).slice(0, 120) }; }
      } else {
        out = { unreadable: true, reason: 'no text layer (scanned)' };
      }
      if (out?.unreadable) {
        await upsert('resource_seo', [{ resource_id: r.id, status: 'skipped', error: String(out.reason || 'not enough readable content').slice(0, 300), source_updated_at: r.updated_at, generated_at: now() }]);
        continue;
      }
      const clean = (a: unknown, n: number, len: number) => (Array.isArray(a) ? a : []).map(x => String(x).replace(/\+?\d[\d\s-]{8,}\d/g, '').trim()).filter(Boolean).slice(0, n).map(x => x.slice(0, len));
      const summary = String(out.summary || '').replace(/\+?\d[\d\s-]{8,}\d/g, '').trim();
      if (summary.length < 60) throw new Error('summary too short');
      await upsert('resource_seo', [{
        resource_id: r.id, status: 'ok', error: null, summary: summary.slice(0, 1500),
        topics: clean(out.topics, 10, 80), sample_questions: clean(out.sample_questions, 4, 400),
        faq: normFaq(out),
        source_updated_at: r.updated_at, generated_at: now(),
      }]);
      ok++;
    } catch (e) {
      failed++;
      c.out.lastError = String(e).slice(0, 300);
      await upsert('resource_seo', [{ resource_id: r.id, status: 'error', error: String(e).slice(0, 300), source_updated_at: null, generated_at: now() }]);
    }
  }
  c.out = { ...c.out, pending: todo.length - processed, enriched: ok, failed };
}

// Files uploaded before 18 Dec 2026 are in Supabase Storage; newer ones are in Cloudflare R2, read through
// mwalimu.site/api/files with the same key the Telegram bot uses (secret MWALIMU_FILES_KEY).
async function storageDownload(path: string): Promise<Uint8Array> {
  const key = env('SUPABASE_SERVICE_ROLE_KEY');
  const res = await fetch(`${env('SUPABASE_URL')}/storage/v1/object/${BUCKET}/${path.split('/').map(encodeURIComponent).join('/')}`,
    { headers: { apikey: key, Authorization: `Bearer ${key}` } });
  if (res.ok) return new Uint8Array(await res.arrayBuffer());
  await res.body?.cancel();
  const filesKey = env('MWALIMU_FILES_KEY');
  if (!filesKey) throw new Error('storage ' + res.status);
  const r2 = await fetch(`${SITE}/api/files?path=${encodeURIComponent(path)}`, { headers: { 'X-Files-Key': filesKey } });
  if (!r2.ok) throw new Error(`storage ${res.status}, r2 ${r2.status}`);
  return new Uint8Array(await r2.arrayBuffer());
}

/* ---------- hubs: intros for class & subject pages → hub_seo ---------- */
async function hubs(c: Ctx) {
  const resources: any[] = await selectAll('resources?select=id,title,class_level,subject,resource_type&is_published=eq.true');
  const summaries: any[] = await selectAll('resource_seo?select=resource_id,topics&status=eq.ok');
  const topicsBy = new Map(summaries.map(s => [s.resource_id, s.topics || []]));
  const existing: any[] = await selectAll('hub_seo?select=path,content_hash,generated_at,queries');
  const exMap = new Map(existing.map(e => [e.path, e]));
  const wish: any[] = await selectAll('seo_wishlist?select=topic,class_level,subject,example_queries&has_content=eq.true');

  const groups = new Map<string, { cls: string; subject?: string; items: any[] }>();
  for (const r of resources) {
    for (const subj of [undefined, r.subject]) {
      const path = hubPath(r.class_level, subj);
      if (!path) continue;
      if (!groups.has(path)) groups.set(path, { cls: r.class_level, subject: subj, items: [] });
      groups.get(path)!.items.push(r);
    }
  }
  let written = 0;
  for (const [path, g] of groups) {
    if (timeLeft(c) < 20_000) break;
    const queries = wish.filter(w => w.class_level === g.cls && (!g.subject || w.subject === g.subject)).flatMap(w => w.example_queries || []).slice(0, 15);
    const hash = await sha(JSON.stringify(['v4', g.items.map(i => i.id).sort(), queries]));
    const prev = exMap.get(path);
    if (prev && prev.content_hash === hash) continue;
    const topic = `${classLong(g.cls)}${g.subject ? ' ' + g.subject : ''}`;
    const list = g.items.slice(0, 60).map(i => `- ${i.title} (${i.resource_type}; topics: ${(topicsBy.get(i.id) || []).slice(0, 6).join(', ') || 'n/a'})`).join('\n');
    const out = await llm(`Write the introduction for the "${topic}" page on Mwalimu.site, a free resource library for teachers and students in Uganda.
These are the resources currently on the page:
${list}
${queries.length ? `People reach this page by searching: ${queries.join('; ')}` : ''}

Return JSON: {"intro": "80-130 words. Describe what this collection offers for ${topic} in Uganda — resource types and topics actually listed above. Use the names people search with naturally (e.g. ${topic}, the class code, the exam name if relevant). Do not invent resources, numbers or dates.",
"q1": "a question a teacher in Uganda might ask about ${topic} resources", "a1": "1-2 sentence answer",
"q2": "...", "a2": "...", "q3": "...", "a3": "..."}
The three questions must be answerable from the list above (what is available, how to download free after sign-in, which classes/terms are covered).`, 1200);
    await upsert('hub_seo', [{ path, intro: String(out.intro || '').trim().slice(0, 1200),
      faq: normFaq(out),
      queries, content_hash: hash, generated_at: new Date().toISOString() }]);
    written++;
  }
  c.out = { ...c.out, hubs: groups.size, written };
}
// Models sometimes name the keys question/answer or nest the list differently.
const stripPhones = (t: string) => t.replace(/\+?\d[\d\s-]{8,}\d/g, '').trim();
function normFaq(out: any): { q: string; a: string }[] {
  let list = Array.isArray(out?.faq) ? out.faq : Array.isArray(out?.faqs) ? out.faqs : Array.isArray(out?.FAQ) ? out.FAQ : [];
  if (!list.length) list = [1, 2, 3, 4].map(i => ({ q: out?.[`q${i}`], a: out?.[`a${i}`] })).filter(f => f.q && f.a);
  return list.map((f: any) => ({ q: String(f?.q ?? f?.question ?? '').trim(), a: String(f?.a ?? f?.answer ?? '').trim() }))
    .filter((f: any) => f.q && f.a).slice(0, 3).map((f: any) => ({ q: f.q.slice(0, 200), a: stripPhones(f.a).slice(0, 500) }));
}
async function sha(s: string) {
  return [...new Uint8Array(await crypto.subtle.digest('SHA-256', new TextEncoder().encode(s)))].map(b => b.toString(16).padStart(2, '0')).join('').slice(0, 24);
}

/* ---------- gaps: searches without content → seo_wishlist ---------- */
const SUBJECTS: [string, RegExp][] = [
  ['Subsidiary Mathematics', /\b(sub(sidiary)?\s*(math|maths|mathematics|mtc)|submath)\b/],
  ['Mathematics', /\b(math|maths|mathematics|mtc)\b/],
  ['Chemistry', /\b(chem|chemistry)\b/], ['Biology', /\b(bio|biology)\b/], ['Physics', /\b(phy|phys|physics)\b/],
  ['Literature in English', /\b(lit|literature)\b/], ['English', /\b(eng|english)\b/],
  ['Geography', /\b(geo|geog|geography)\b/], ['History', /\b(hist|history)\b/], ['ICT', /\b(ict|computer)\b/],
  ['Agriculture', /\b(agric|agriculture)\b/], ['Entrepreneurship', /\b(ent|entrep|entrepreneurship)\b/],
  ['Economics', /\b(econ|economics)\b/], ['Christian Religious Education', /\b(cre|christian religious)\b/],
  ['Islamic Religious Education', /\b(ire|islamic religious)\b/], ['Religious Education', /\b(re|religious education)\b/],
  ['Kiswahili', /\b(kiswahili|swahili)\b/], ['General Paper', /\b(gp|general paper)\b/],
  ['Physical Education', /\b(pe|physical education)\b/], ['Art and Design', /\b(art|fine art)\b/],
  ['Social Studies', /\b(sst|social studies)\b/], ['Science', /\b(science|sci)\b/], ['Literacy', /\bliteracy\b/],
];
const WORDNUM: Record<string, string> = { one: '1', two: '2', three: '3', four: '4', five: '5', six: '6', seven: '7' };

export function parseTopic(q: string): { cls: string; subject: string } | null {
  const s = ' ' + q.toLowerCase().replace(/[.\-_/]/g, ' ').replace(/\b(one|two|three|four|five|six|seven)\b/g, w => WORDNUM[w]) + ' ';
  let cls = '';
  const m = s.match(/\b(senior|s)\s*([1-6])\b/) || s.match(/\b(primary|p)\s*([1-7])\b/);
  if (m) cls = (m[1][0] === 's' ? 'S' : 'P') + m[2];
  else if (/\bple\b/.test(s)) cls = 'P7';
  else if (/\buace\b|\ba level\b|\balevel\b/.test(s)) cls = 'S6';
  else if (/\buce\b|\bo level\b|\bolevel\b/.test(s)) cls = 'S4';
  const subj = SUBJECTS.find(([, re]) => re.test(s));
  if (!cls || !subj) return null;
  return { cls, subject: subj[0] };
}

async function gaps(c: Ctx) {
  const since = dayStr(30);
  const rows = (await agg(since, dayStr(1), 'query')).map((r: Agg) => ({ query: r.key, impressions: r.impressions }));
  const resources: any[] = await selectAll('resources?select=class_level,subject&is_published=eq.true');
  const have = new Set(resources.map(r => `${r.class_level}|${r.subject}`));
  const byTopic = new Map<string, { cls: string; subject: string; impressions: number; queries: Map<string, number> }>();
  for (const r of rows) {
    const t = parseTopic(r.query);
    if (!t) continue;
    const key = `${t.cls}|${t.subject}`;
    if (!byTopic.has(key)) byTopic.set(key, { ...t, impressions: 0, queries: new Map() });
    const a = byTopic.get(key)!;
    a.impressions += r.impressions;
    a.queries.set(r.query, (a.queries.get(r.query) || 0) + r.impressions);
  }
  const now = new Date().toISOString();
  const out = [...byTopic.values()].map(a => ({
    topic: `${classLong(a.cls)} ${a.subject}`, class_level: a.cls, subject: a.subject, impressions: a.impressions,
    example_queries: [...a.queries.entries()].sort((x, y) => y[1] - x[1]).slice(0, 8).map(x => x[0]),
    has_content: have.has(`${a.cls}|${a.subject}`), last_seen: now,
  }));
  if (out.length) await upsert('seo_wishlist', out);
  // Topics that now have files are marked as covered.
  const all: any[] = await selectAll('seo_wishlist?select=topic,class_level,subject,has_content');
  for (const w of all) {
    const covered = have.has(`${w.class_level}|${w.subject}`);
    if (covered !== w.has_content) await patch('seo_wishlist', `topic=eq.${encodeURIComponent(w.topic)}`, { has_content: covered });
  }
  c.out = { ...c.out, topics: out.length, missing: out.filter(o => !o.has_content).length };
}

/* ---------- optimize: title/description experiments → seo_overrides ---------- */
type Stat = { clicks: number; impressions: number; ctr: number; position: number; days: number };
async function pageStats(url: string, from: string, to: string): Promise<Stat> {
  const row = (await agg(from, to, 'page')).find(r => r.key === url);
  const clicks = row?.clicks || 0, impressions = row?.impressions || 0, position = row?.avg_position || 0;
  const days = Math.max(1, (new Date(to).getTime() - new Date(from).getTime()) / 86400000 + 1);
  return { clicks, impressions, ctr: impressions ? clicks / impressions : 0, position, days };
}

async function optimize(c: Ctx) {
  // 1) Judge experiments that have run for 4+ weeks.
  const testing: any[] = await select('seo_overrides?select=*&status=eq.testing');
  let kept = 0, reverted = 0;
  for (const t of testing) {
    const age = (Date.now() - new Date(t.started_at).getTime()) / 86400000;
    if (age < 28) continue;
    const after = await pageStats(SITE + t.path, new Date(new Date(t.started_at).getTime() + 3 * 86400000).toISOString().slice(0, 10), dayStr(2));
    const before: Stat = t.baseline;
    let decision = '';
    if (after.impressions < 30 && age < 70) continue;            // not enough data yet
    if (after.impressions < 30) decision = 'kept';               // inconclusive after 10 weeks: harmless, keep
    else if (after.ctr >= before.ctr * 0.95 && after.clicks / after.days >= (before.clicks / before.days) * 0.9) decision = 'kept';
    else decision = 'reverted';
    await patch('seo_overrides', `path=eq.${encodeURIComponent(t.path)}`, { status: decision, result: after, decided_at: new Date().toISOString() });
    decision === 'kept' ? kept++ : reverted++;
  }

  // 2) Start new experiments on pages Google shows but people rarely click.
  const from = dayStr(30), to = dayStr(2);
  const pages = (await agg(from, to, 'page')).filter(r => r.key.startsWith(SITE + '/'));
  const overrides: any[] = await selectAll('seo_overrides?select=path,started_at,decided_at,status');
  const recent = new Map(overrides.map(o => [o.path, o]));
  const candidates = pages.map(r => ({ url: r.key, clicks: r.clicks, impressions: r.impressions, position: r.avg_position, ctr: r.clicks / Math.max(1, r.impressions) }))
    .filter(p => {
      const path = new URL(p.url).pathname + new URL(p.url).search;
      if (new URL(p.url).search) return false;                       // only canonical, query-free pages
      const o = recent.get(path);
      if (o && (o.status === 'testing' || (Date.now() - new Date(o.decided_at || o.started_at).getTime()) / 86400000 < 60)) return false;
      return p.impressions >= 40 && p.position >= 2.5 && p.position <= 25 && p.ctr < 0.08;
    })
    .sort((a, b) => b.impressions - a.impressions).slice(0, 8);

  let started = 0;
  for (const p of candidates) {
    if (timeLeft(c) < 20_000) break;
    const path = new URL(p.url).pathname;
    const res = await fetch(p.url);
    if (!res.ok) continue;
    const meta = pageMeta(await res.text());
    const topQueries = ((await rpc('seo_page_queries', { p_page: p.url, p_from: from, p_to: to, p_limit: 12 })) || []).map((q: any) => `${q.query} (${q.impressions})`);
    const out = await llm(`Improve the Google search snippet for this page on Mwalimu.site (teachers' platform in Uganda).
URL: ${p.url}
Current title: ${meta.title}
Current description: ${meta.description}
Page heading: ${meta.h1}
Page summary: ${meta.lede}
Searches that show this page (with impressions): ${topQueries.join('; ')}
It appears at average position ${p.position.toFixed(1)} with a click-through rate of ${(p.ctr * 100).toFixed(1)}%.

Return JSON {"title": "...", "description": "..."}.
Rules: title 45-62 characters, starts with the main search phrase people use, ends with "| Mwalimu" only if it fits. Description 120-155 characters, says exactly what the visitor gets (free download, class, subject, exam, deadline for jobs) and invites the click. Must stay 100% accurate to the current page — no new facts, numbers, dates or claims. Use Ugandan terms (Senior 6, UACE, UCE, PLE) where relevant.`, 400);
    const title = String(out.title || '').trim(), description = String(out.description || '').trim();
    if (title.length < 20 || title.length > 75 || description.length < 70 || description.length > 170) continue;
    await upsert('seo_overrides', [{ path, title, description, status: 'testing',
      previous: { title: meta.title, description: meta.description },
      baseline: { clicks: p.clicks, impressions: p.impressions, ctr: p.ctr, position: p.position, days: 29 },
      queries: topQueries.slice(0, 8), started_at: new Date().toISOString(), decided_at: null, result: null }]);
    started++;
  }
  c.out = { ...c.out, kept, reverted, started, candidates: candidates.length };
}

/* ---------- health: live checks, auto-rollback ---------- */
async function health(c: Ctx) {
  const checks: { check_name: string; ok: boolean; detail: string }[] = [];
  const add = (check_name: string, ok: boolean, detail = '') => checks.push({ check_name, ok, detail: detail.slice(0, 500) });

  let urls: string[] = [];
  try { urls = await sitemapUrls(); add('sitemap', urls.length > 11, `${urls.length} URLs`); }
  catch (e) { add('sitemap', false, String(e)); }

  const sample = [SITE + '/', ...urls.filter(u => u !== SITE + '/').sort(() => Math.random() - 0.5).slice(0, 5)];
  for (const u of sample) {
    try {
      const res = await fetch(u);
      const m = pageMeta(await res.text());
      const ok = res.status === 200 && !!m.title && (u === SITE + '/' || m.hasLd);
      add('page', ok, `${res.status} ${u}${ok ? '' : ' (missing title or structured data)'}`);
    } catch (e) { add('page', false, `${u}: ${e}`); }
  }

  // Every live title experiment must actually render; anything broken is rolled back.
  const live: any[] = await selectAll('seo_overrides?select=path,title,status&status=in.(testing,kept)');
  for (const o of live) {
    try {
      const res = await fetch(SITE + o.path);
      const m = pageMeta(await res.text());
      if (res.status >= 400) {
        await patch('seo_overrides', `path=eq.${encodeURIComponent(o.path)}`, { status: 'reverted', decided_at: new Date().toISOString(), result: { reason: `page returned ${res.status}` } });
        add('override', false, `rolled back ${o.path}: page returned ${res.status}`);
      } else if (m.title !== o.title) add('override', false, `${o.path}: title not applied`);
    } catch (e) { add('override', false, `${o.path}: ${e}`); }
  }

  try {
    const s = await gsc('/sitemaps');
    const sm = (s.sitemap || []).find((x: any) => x.path === SITE + '/sitemap.xml');
    add('search_console_sitemap', !!sm && Number(sm.errors || 0) === 0, sm ? `errors ${sm.errors}, warnings ${sm.warnings}, last read ${sm.lastDownloaded}` : 'sitemap not submitted');
    if (!sm) await gsc(`/sitemaps/${encodeURIComponent(SITE + '/sitemap.xml')}`, { method: 'PUT' });
  } catch (e) { add('search_console_access', false, String(e)); }

  try {
    const failing: any[] = await select('mwalimu_indexing_state?select=url,last_status&last_status=gte.400&limit=5');
    add('job_notifier', failing.length === 0, failing.length ? `${failing.length}+ job URLs refused by Google (e.g. status ${failing[0].last_status})` : 'ok');
  } catch (e) { add('job_notifier', false, String(e)); }

  const runs: any[] = await select(`seo_runs?select=task,status,started_at&started_at=gte.${new Date(Date.now() - 2 * 86400000).toISOString()}&status=eq.failed`);
  add('engine_runs', runs.length === 0, runs.length ? `failed tasks in the last 2 days: ${[...new Set(runs.map(r => r.task))].join(', ')}` : 'ok');

  await rest('seo_health', { method: 'POST', headers: { Prefer: 'return=minimal' }, body: JSON.stringify(checks) });
  await rest('rpc/seo_prune', { method: 'POST', body: '{}' }).catch(() => null);
  c.out = { ...c.out, checks: checks.length, failing: checks.filter(x => !x.ok).map(x => `${x.check_name}: ${x.detail}`) };
}

/* ---------- report: weekly summary → seo_reports ---------- */
async function report(c: Ctx) {
  const end = dayStr(2), start = dayStr(8), pEnd = dayStr(9), pStart = dayStr(15);
  const byPage = async (from: string, to: string): Promise<Agg[]> => (await searchRows(from, to, 'page'))
    .map(r => ({ key: r.keys[0], clicks: r.clicks, impressions: r.impressions, avg_position: r.position }));
  const [qNow, pNow, pPrev, days, google] = await Promise.all([
    agg(start, end, 'query'), byPage(start, end), byPage(pStart, pEnd), searchRows(pStart, end, 'date'), googleTotals()]);
  const top = (rows: Agg[], key: 'query' | 'page', n = 10) => rows
    .map(r => ({ [key]: r.key, clicks: r.clicks, impressions: r.impressions, position: +r.avg_position.toFixed(1) }))
    .sort((a: any, b: any) => b.clicks - a.clicks || b.impressions - a.impressions).slice(0, n);
  const pagesNow = new Map(top(pNow, 'page', 1000).map((p: any) => [p.page, p]));
  const pagesPrev = new Map(top(pPrev, 'page', 1000).map((p: any) => [p.page, p]));
  const movers = [...pagesNow.values()].filter((p: any) => pagesPrev.has(p.page) && p.impressions >= 5)
    .map((p: any) => ({ page: p.page, from: (pagesPrev.get(p.page) as any).position, to: p.position, change: +((pagesPrev.get(p.page) as any).position - p.position).toFixed(1) }))
    .sort((a, b) => b.change - a.change);

  const status: any[] = await selectAll('seo_url_status?select=url,indexed,boosted,coverage_state,in_sitemap,first_seen&in_sitemap=eq.true');
  const weekAgo = new Date(Date.now() - 7 * 86400000).toISOString();
  const overrides: any[] = await selectAll('seo_overrides?select=path,title,status,started_at,decided_at,previous');
  const wishlist: any[] = await select('seo_wishlist?select=topic,impressions,example_queries&has_content=eq.false&order=impressions.desc&limit=10');
  const enriched: any[] = await selectAll(`resource_seo?select=resource_id&status=eq.ok&generated_at=gte.${weekAgo}`);
  const healthRows: any[] = await select(`seo_health?select=check_name,detail,checked_at&ok=eq.false&checked_at=gte.${weekAgo}&order=checked_at.desc&limit=20`);
  const reasons = new Map<string, number>();
  for (const s of status.filter(s => !s.indexed && s.coverage_state)) reasons.set(s.coverage_state, (reasons.get(s.coverage_state) || 0) + 1);

  const r = {
    period: { start, end },
    totals: { thisWeek: sumDays(days, start, end), lastWeek: sumDays(days, pStart, pEnd) },
    google,
    topQueries: top(qNow, 'query', 15),
    topPages: top(pNow, 'page', 10),
    rising: movers.slice(0, 5), falling: movers.slice(-5).reverse().filter(m => m.change < 0),
    indexing: {
      pages: status.length, indexed: status.filter(s => s.indexed).length,
      newThisWeek: status.filter(s => s.first_seen >= weekAgo).length,
      boosted: status.filter(s => s.boosted).length,
      notIndexedReasons: Object.fromEntries(reasons),
    },
    experiments: {
      running: overrides.filter(o => o.status === 'testing').length,
      startedThisWeek: overrides.filter(o => o.started_at >= weekAgo).map(o => ({ path: o.path, from: o.previous?.title, to: o.title })),
      keptThisWeek: overrides.filter(o => o.status === 'kept' && o.decided_at >= weekAgo).map(o => o.path),
      revertedThisWeek: overrides.filter(o => o.status === 'reverted' && o.decided_at >= weekAgo).map(o => o.path),
    },
    enrichedThisWeek: enriched.length,
    uploadWishlist: wishlist,
    problems: healthRows,
  };
  const week_start = dayStr((new Date().getUTCDay() + 6) % 7);   // this week's Monday
  await upsert('seo_reports', [{ week_start, report: r, created_at: new Date().toISOString() }]);
  // Weekly nudge for Google to re-read the sitemap.
  await gsc(`/sitemaps/${encodeURIComponent(SITE + '/sitemap.xml')}`, { method: 'PUT' }).catch(() => null);
  c.out = { ...c.out, week_start, clicks: r.totals.thisWeek.clicks, impressions: r.totals.thisWeek.impressions };
}

/* =========================================================================================
   Entry point
   ========================================================================================= */

// Diagnostic: what the converter extracts from one resource's file.
async function peek(c: Ctx, args: any = {}) {
  const [r] = await select(`resources?select=file_path,file_name,mime_type&id=eq.${args.id}`);
  const text = await fileToText(await storageDownload(r.file_path), String(r.file_name || 'file').split('/').pop()!, r.mime_type);
  c.out = { length: text.length, body: bodyText(text).length, head: text.slice(0, 1500) };
}

const TASKS: Record<string, (c: Ctx, args?: any) => Promise<void>> = { collect, inspect, enrich, hubs, gaps, optimize, health, report, peek };

async function handler(req: Request): Promise<Response> {
  const secret = env('INDEXING_CRON_SECRET');
  if (!secret || req.headers.get('x-mwalimu-cron-secret') !== secret) return json({ error: 'unauthorized' }, 401);
  const body = await req.json().catch(() => ({}));
  const { task } = body;
  const fn = TASKS[task];
  if (!fn) return json({ error: 'unknown task', tasks: Object.keys(TASKS) }, 400);

  const c: Ctx = { started: Date.now(), out: {} };
  const [run] = await rest('seo_runs', { method: 'POST', headers: { Prefer: 'return=representation' }, body: JSON.stringify({ task, status: 'running' }) });
  try {
    await fn(c, body);
    await patch('seo_runs', `id=eq.${run.id}`, { status: 'ok', finished_at: new Date().toISOString(), details: c.out });
    return json({ task, status: 'ok', ...c.out });
  } catch (e) {
    const message = String((e as Error)?.message || e).slice(0, 500);
    await patch('seo_runs', `id=eq.${run.id}`, { status: 'failed', finished_at: new Date().toISOString(), details: { ...c.out, error: message } });
    return json({ task, status: 'failed', error: message }, 500);
  }
}

if (!Deno.env.get('SEO_ENGINE_TEST')) Deno.serve(handler);
