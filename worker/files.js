// Resource files (PDFs, Word documents…) for mwalimu.site, kept in Cloudflare R2.
//
//   GET    /api/files?path=<file_path>  download, for any signed-in user (Supabase session token),
//                                        or R2 only for the bot's key (used by the seo-engine function)
//   PUT    /api/files?path=<file_path>  upload   (admin session, or the Telegram bot's key)
//   DELETE /api/files?path=<file_path>  delete   (admin session, or the Telegram bot's key)
//
// file_path is the value stored in public.resources.file_path, e.g. "primary/P7/<uuid>.pdf".
// Files uploaded before the move to R2 still live in Supabase Storage; a download falls
// back to Supabase when R2 does not have the file yet.
//
// The bot's key is a secret held by the Supabase Edge Function (MWALIMU_FILES_KEY);
// only its SHA-256 hash is stored here, in wrangler.jsonc (FILES_KEY_SHA256).

const SUPABASE_URL = 'https://ilzbxafrtxfurccqdpub.supabase.co';
const SUPABASE_KEY = 'sb_publishable_xodjAhF80sHdlo_8TyDCEA_B2ZCA5t_';
const SUPABASE_BUCKET = 'mwalimu-resources';
const MAX_BYTES = 50 * 1024 * 1024;
const PATH = /^[a-z]+\/[A-Za-z0-9]+\/[0-9a-f-]{36}\.[a-z0-9]{1,8}$/;

const json = (body, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json', 'Cache-Control': 'no-store' } });

const bearer = (request) => (request.headers.get('Authorization') || '').replace(/^Bearer\s+/i, '').trim();

async function sha256(text) {
  const buf = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(text));
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, '0')).join('');
}

// The signed-in Supabase user for this token, or null.
async function userFor(token) {
  if (!token) return null;
  const r = await fetch(`${SUPABASE_URL}/auth/v1/user`, { headers: { apikey: SUPABASE_KEY, Authorization: `Bearer ${token}` } });
  return r.ok ? r.json() : null;
}

async function isBot(request, env) {
  const key = request.headers.get('X-Files-Key') || '';
  return !!(key && env.FILES_KEY_SHA256 && (await sha256(key)) === env.FILES_KEY_SHA256);
}

async function canWrite(request, env) {
  if (await isBot(request, env)) return true;
  const user = await userFor(bearer(request));
  return user?.app_metadata?.role === 'admin';
}

async function download(path, request, env) {
  if (await isBot(request, env)) {
    // Server-side reads (the SEO engine): R2 only; it reads older files from Supabase Storage itself.
    const obj = await env.FILES.get(path);
    if (!obj) return json({ error: 'The file could not be found.' }, 404);
    const headers = new Headers({ 'Cache-Control': 'private, no-store' });
    obj.writeHttpMetadata(headers);
    headers.set('Content-Length', String(obj.size));
    return new Response(obj.body, { headers });
  }
  const token = bearer(request);
  const user = await userFor(token);
  if (!user) return json({ error: 'Please sign in to download resources.' }, 401);
  // Row-level security decides which resources this user may see (published ones, or all for admins).
  const rows = await fetch(`${SUPABASE_URL}/rest/v1/resources?file_path=eq.${encodeURIComponent(path)}&select=id&limit=1`, {
    headers: { apikey: SUPABASE_KEY, Authorization: `Bearer ${token}` },
  }).then((r) => (r.ok ? r.json() : []));
  if (!rows.length) return json({ error: 'This resource is not available.' }, 404);

  const obj = await env.FILES.get(path);
  if (obj) {
    const headers = new Headers({ 'Cache-Control': 'private, no-store' });
    obj.writeHttpMetadata(headers);
    headers.set('Content-Length', String(obj.size));
    return new Response(obj.body, { headers });
  }
  // Not moved to R2 yet: fetch it from Supabase Storage with the user's own session.
  const signed = await fetch(`${SUPABASE_URL}/storage/v1/object/sign/${SUPABASE_BUCKET}/${path}`, {
    method: 'POST',
    headers: { apikey: SUPABASE_KEY, Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
    body: JSON.stringify({ expiresIn: 60 }),
  });
  if (!signed.ok) return json({ error: 'The file could not be found.' }, 404);
  const { signedURL } = await signed.json();
  const file = await fetch(`${SUPABASE_URL}/storage/v1${signedURL}`);
  if (!file.ok) return json({ error: 'The file could not be downloaded.' }, 502);
  return new Response(file.body, {
    headers: { 'Content-Type': file.headers.get('Content-Type') || 'application/octet-stream', 'Cache-Control': 'private, no-store' },
  });
}

async function upload(path, request, env) {
  if (!(await canWrite(request, env))) return json({ error: 'Administrator permission is required.' }, 403);
  const size = Number(request.headers.get('Content-Length') || 0);
  if (size > MAX_BYTES) return json({ error: 'Files must be 50 MB or smaller.' }, 413);
  if (await env.FILES.head(path)) return json({ error: 'A file is already stored at this path.' }, 409);
  const body = await request.arrayBuffer();
  if (!body.byteLength) return json({ error: 'The file is empty.' }, 400);
  if (body.byteLength > MAX_BYTES) return json({ error: 'Files must be 50 MB or smaller.' }, 413);
  const type = request.headers.get('Content-Type') || 'application/octet-stream';
  await env.FILES.put(path, body, { httpMetadata: { contentType: type } });
  return json({ path, size: body.byteLength });
}

async function remove(path, request, env) {
  if (!(await canWrite(request, env))) return json({ error: 'Administrator permission is required.' }, 403);
  await env.FILES.delete(path);
  return json({ deleted: path });
}

export async function handleFiles(request, env) {
  if (!env.FILES) return json({ error: 'File storage is not connected.' }, 503);
  const path = new URL(request.url).searchParams.get('path') || '';
  if (!PATH.test(path)) return json({ error: 'Invalid file path.' }, 400);
  switch (request.method) {
    case 'GET': return download(path, request, env);
    case 'PUT': return upload(path, request, env);
    case 'DELETE': return remove(path, request, env);
    default: return json({ error: 'Method not allowed.' }, 405);
  }
}
