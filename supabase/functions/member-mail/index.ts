// Emails members ask for, sent through Brevo. Called by the website:
//   POST ?action=reset    { email }      emails a link to /reset-password (forgot-password.js)
//   POST ?action=connect  { code, key }  saves the Brevo key from the one-time page connect-email.html
// The Brevo key is kept in Vault (get_brevo_key). Deploy with JWT verification off.

const SITE = 'https://mwalimu.site';
const HEADERS = { 'Access-Control-Allow-Origin': SITE, 'Access-Control-Allow-Headers': 'content-type', 'Access-Control-Allow-Methods': 'POST', 'Cache-Control': 'no-store' };
const reply = (body: unknown, status = 200) => Response.json(body, { status, headers: HEADERS });
const env = (name: string) => Deno.env.get(name) || '';

async function supabase(path: string, body: unknown) {
  const key = env('SUPABASE_SERVICE_ROLE_KEY');
  const res = await fetch(env('SUPABASE_URL') + path, {
    method: 'POST', headers: { apikey: key, Authorization: `Bearer ${key}`, 'Content-Type': 'application/json' },
    body: JSON.stringify(body), signal: AbortSignal.timeout(15000),
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`${path} ${res.status}: ${text.slice(0, 200)}`);
  return text ? JSON.parse(text) : null;
}

async function sha256(text: string) {
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(text));
  return Array.from(new Uint8Array(digest)).map(b => b.toString(16).padStart(2, '0')).join('');
}

export function resetEmail(to: string, link: string) {
  const lines = ['Hello,', 'You asked to reset your Mwalimu.site password. Choose a new one here:'];
  const after = ['The link works once and expires in 1 hour.', 'If you did not ask for this, ignore this email. Your password stays the same.', 'The Mwalimu.site team'];
  const p = (t: string) => `<p style="margin:0 0 16px">${t}</p>`;
  return {
    sender: { name: 'Mwalimu.site', email: 'hello@mwalimu.site' },
    replyTo: { name: 'Mwalimu.site', email: 'adminmwalimu@gmail.com' },
    to: [{ email: to }], subject: 'Reset your Mwalimu.site password', tags: ['password-reset'],
    textContent: [...lines, link, ...after].join('\n\n'),
    htmlContent: `<!doctype html><html><body style="margin:0;padding:24px;font-family:Arial,sans-serif;font-size:16px;line-height:1.5;color:#1d2b24"><div style="max-width:560px;margin:0 auto">${
      lines.map(p).join('')}<p style="margin:0 0 20px"><a href="${link}" style="display:inline-block;background:#244c3b;color:#ffffff;font-weight:bold;text-decoration:none;padding:13px 24px;border-radius:999px">Choose a new password</a></p>${
      after.map(p).join('')}</div></body></html>`,
  };
}

async function reset(req: Request): Promise<Response> {
  const input = await req.json().catch(() => ({}));
  const email = String(input?.email || '').trim().toLowerCase();
  if (email.length > 254 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) return reply({ ok: false, error: 'Type your email address first.' }, 400);
  const unavailable = () => reply({ ok: false, error: 'We could not send the email right now. Please write to adminmwalimu@gmail.com and we will help you.' }, 503);
  try {
    const key = await supabase('/rest/v1/rpc/get_brevo_key', {});
    if (!key) return unavailable();
    const ip = (req.headers.get('x-forwarded-for') || '').split(',')[0].trim() || 'unknown';
    const claim = await supabase('/rest/v1/rpc/claim_password_reset', { p_email: email, p_ip_hash: await sha256(ip) });
    if (claim === 'busy') return reply({ ok: false, error: 'Too many requests. Please try again in an hour.' }, 429);
    if (claim === 'send') {
      const link = await supabase('/auth/v1/admin/generate_link', { type: 'recovery', email });
      const token = link.hashed_token || link.properties?.hashed_token;
      if (!token) throw new Error('generate_link gave no token');
      const res = await fetch('https://api.brevo.com/v3/smtp/email', {
        method: 'POST', headers: { 'api-key': key, 'Content-Type': 'application/json' },
        // After the "#", so the token never reaches the website's logs.
        body: JSON.stringify(resetEmail(email, `${SITE}/reset-password#${token}`)), signal: AbortSignal.timeout(15000),
      });
      if (!res.ok) throw new Error(`brevo ${res.status}: ${(await res.text()).slice(0, 200)}`);
    }
    // The same answer whether or not the address has an account.
    return reply({ ok: true });
  } catch (e) {
    console.error('reset failed', (e as Error).message);
    return unavailable();
  }
}

async function connect(req: Request): Promise<Response> {
  const input = await req.json().catch(() => ({}));
  const code = String(input?.code || ''), key = String(input?.key || '').trim();
  if (!/^[A-Za-z0-9_-]{32,64}$/.test(code)) return reply({ ok: false, error: 'This link is not valid.' }, 403);
  if (/^xsmtpsib-/.test(key)) return reply({ ok: false, error: 'That is an SMTP key. Copy the API key instead; it starts with xkeysib-.' }, 400);
  if (!/^xkeysib-[A-Za-z0-9-]{40,120}$/.test(key)) return reply({ ok: false, error: 'That does not look like a Brevo API key. It starts with xkeysib-.' }, 400);
  try {
    const res = await fetch('https://api.brevo.com/v3/senders', { headers: { 'api-key': key }, signal: AbortSignal.timeout(15000) });
    const body = await res.json().catch(() => ({}));
    if (!res.ok) {
      const blocked = /ip address/i.test(body.message || '');
      return reply({ ok: false, error: blocked
        ? 'Brevo is blocking unknown IP addresses. In Brevo, open Security, then Authorized IPs, turn the blocking off, and try again.'
        : 'Brevo does not accept this key. Create a new API key in Brevo and paste it here.' }, 400);
    }
    if (!(body.senders || []).some((s: { email: string; active: boolean }) => s.email === 'hello@mwalimu.site' && s.active)) {
      return reply({ ok: false, error: 'This key belongs to a Brevo account without mwalimu.site. Use the J-Clean Laundry services account.' }, 400);
    }
    if (!await supabase('/rest/v1/rpc/save_brevo_key', { p_code_sha256: await sha256(code), p_key: key })) {
      return reply({ ok: false, error: 'This link has expired or was already used. Ask for a new one.' }, 403);
    }
    return reply({ ok: true });
  } catch (e) {
    console.error('connect failed', (e as Error).message);
    return reply({ ok: false, error: 'It did not save. Please try again.' }, 502);
  }
}

export async function handler(req: Request): Promise<Response> {
  if (req.method === 'OPTIONS') return new Response(null, { status: 204, headers: HEADERS });
  const action = new URL(req.url).searchParams.get('action');
  if (req.method === 'POST' && action === 'reset') return reset(req);
  if (req.method === 'POST' && action === 'connect') return connect(req);
  return reply({ ok: false, error: 'Not found' }, 404);
}

if (typeof Deno !== 'undefined') Deno.serve(handler);
