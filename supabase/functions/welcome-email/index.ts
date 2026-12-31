// Sends one welcome email to each new member through Brevo.
// Called by pg_cron every 5 minutes with the x-mwalimu-cron-secret header.
// The Brevo key is kept in Vault (get_brevo_key). Secrets: INDEXING_CRON_SECRET, SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY.
// Until the key is saved it does nothing, and members who joined in the last 48 hours stay waiting.

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json' } });

const SITE = 'https://mwalimu.site';
const LINKS: [string, string][] = [
  ['O level and A level notes', '/resources/secondary-notes'],
  ['Secondary exam papers', '/resources/secondary-exam-papers'],
  ['Schemes of work', '/resources/secondary-schemes-of-work'],
  ['Primary notes', '/resources/primary-notes'],
  ['Primary exam papers', '/resources/primary-exam-papers'],
  ['Teaching jobs in Uganda', '/jobs'],
];

export function welcomeEmail(to: string) {
  const intro = ['Hello,', 'Welcome to Mwalimu.site. Your account is ready, and everything is free to download.', 'Here is where to start:'];
  const outro = [
    'New resources are added every week. If you know a colleague or student who would find them useful, please share Mwalimu.site with them.',
    'Is there something you need but cannot find? Reply to this email and tell us the class and subject.',
    'If you did not create this account, reply and we will delete it.',
  ];
  const p = (t: string) => `<p style="margin:0 0 16px">${t}</p>`;
  return {
    sender: { name: 'Mwalimu.site', email: 'hello@mwalimu.site' },
    replyTo: { name: 'Mwalimu.site', email: 'adminmwalimu@gmail.com' },
    to: [{ email: to }],
    subject: 'Welcome to Mwalimu.site',
    textContent: [...intro, LINKS.map(([t, u]) => `- ${t}: ${SITE}${u}`).join('\n'), ...outro, 'Thank you,\nThe Mwalimu.site team'].join('\n\n'),
    htmlContent: `<!doctype html><html><body style="margin:0;padding:24px;font-family:Arial,sans-serif;font-size:16px;line-height:1.5;color:#1d2b24"><div style="max-width:560px;margin:0 auto">${
      intro.map(p).join('')}<ul style="margin:0 0 16px;padding-left:22px">${
      LINKS.map(([t, u]) => `<li style="margin:0 0 8px"><a href="${SITE}${u}" style="color:#0b6b45">${t}</a></li>`).join('')}</ul>${
      outro.map(p).join('')}${p('Thank you,<br>The Mwalimu.site team')}</div></body></html>`,
    tags: ['welcome'],
  };
}

async function db(path: string, method: string, body: unknown) {
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
  const res = await fetch(`${Deno.env.get('SUPABASE_URL')}/rest/v1/${path}`, {
    method, headers: { apikey: key, Authorization: `Bearer ${key}`, 'Content-Type': 'application/json' }, body: JSON.stringify(body),
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`db ${path.split('?')[0]} ${res.status}: ${text.slice(0, 200)}`);
  return text ? JSON.parse(text) : null;
}

// 'retry' only when Brevo clearly refused the email. If the connection broke it may have been sent.
async function send(apiKey: string, to: string): Promise<{ status: string; error: string | null }> {
  try {
    const res = await fetch('https://api.brevo.com/v3/smtp/email', {
      method: 'POST', headers: { 'api-key': apiKey, 'Content-Type': 'application/json' },
      body: JSON.stringify(welcomeEmail(to)), signal: AbortSignal.timeout(15000),
    });
    if (res.ok) return { status: 'sent', error: null };
    const temporary = res.status === 401 || res.status === 402 || res.status === 403 || res.status === 429;
    return { status: temporary ? 'retry' : 'failed', error: `brevo ${res.status}: ${(await res.text()).slice(0, 200)}` };
  } catch (e) {
    return { status: 'failed', error: `connection: ${String(e).slice(0, 200)}` };
  }
}

export async function handler(req: Request): Promise<Response> {
  const secret = Deno.env.get('INDEXING_CRON_SECRET');
  if (!secret || req.headers.get('x-mwalimu-cron-secret') !== secret) return json({ error: 'unauthorized' }, 401);
  const apiKey: string = await db('rpc/get_brevo_key', 'POST', {});
  if (!apiKey) return json({ status: 'not_configured' });

  // Check the key first, so a wrong key does not use up a member's three attempts.
  const account = await fetch('https://api.brevo.com/v3/account', { headers: { 'api-key': apiKey }, signal: AbortSignal.timeout(15000) });
  if (!account.ok) return json({ status: 'brevo_refused', code: account.status, message: (await account.text()).slice(0, 200) }, 502);

  const people: { user_id: string; email: string }[] = await db('rpc/claim_welcome_emails', 'POST', {});
  const count: Record<string, number> = { sent: 0, retry: 0, failed: 0 };
  for (const person of people) {
    const result = await send(apiKey, person.email);
    count[result.status]++;
    await db(`welcome_emails?user_id=eq.${person.user_id}`, 'PATCH', { ...result, updated_at: new Date().toISOString() });
  }
  return json({ status: 'ok', ...count });
}

if (typeof Deno !== 'undefined') Deno.serve(handler);
