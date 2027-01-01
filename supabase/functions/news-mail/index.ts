// News emails for members, sent through Brevo (the key is in Vault, get_brevo_key). Deploy with JWT verification off.
//   ?action=stop    { token, again? }  public: unsubscribe.html, and the unsubscribe button inside email apps
//   ?action=run                        sends the next waiting emails and keeps the Brevo list up to date (cron, every 5 minutes)
//   ?action=weekly  { sample? }        builds the weekly email of new resources (cron, Friday evening)
//   ?action=test    { id }             sends a draft to the administrator only
// run, weekly and test need the x-mwalimu-cron-secret header. Emails are written in the jobs bot (telegram-jobs/mail.ts).

const SITE = "https://mwalimu.site";
const ADMIN = "adminmwalimu@gmail.com";
const env = (k: string) => Deno.env.get(k) || "";
const HEADERS = { "Access-Control-Allow-Origin": SITE, "Access-Control-Allow-Headers": "content-type", "Access-Control-Allow-Methods": "POST", "Cache-Control": "no-store" };
const reply = (body: unknown, status = 200) => Response.json(body, { status, headers: HEADERS });

async function rest(path: string, method = "GET", body?: unknown) {
  const key = env("SUPABASE_SERVICE_ROLE_KEY");
  const r = await fetch(`${env("SUPABASE_URL")}/rest/v1/${path}`, {
    method, headers: { apikey: key, Authorization: `Bearer ${key}`, "Content-Type": "application/json", Prefer: "return=representation" },
    body: body === undefined ? undefined : JSON.stringify(body),
  });
  const text = await r.text();
  if (!r.ok) throw new Error(`database ${path.split("?")[0]} ${r.status}: ${text.slice(0, 200)}`);
  return text ? JSON.parse(text) : null;
}
const rpc = (name: string, body: unknown = {}) => rest("rpc/" + name, "POST", body);

let key = "";
const brevo = (path: string, body?: unknown) => fetch("https://api.brevo.com/v3/" + path, {
  method: body ? "POST" : "GET", headers: { "api-key": key, "Content-Type": "application/json" },
  body: body ? JSON.stringify(body) : undefined, signal: AbortSignal.timeout(15000),
});

// ---------------------------------------------------------------- what an email looks like

const esc = (s: string) => s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const LINK = /\[([^\]\n]+)\]\((https?:\/\/[^\s)]+)\)|\bhttps?:\/\/[^\s<>]+[^\s<>.,;:!?)'"]/g;

function inline(text: string): string {
  let out = "", at = 0;
  for (const m of text.matchAll(LINK)) {
    out += esc(text.slice(at, m.index)) + `<a href="${esc(m[2] || m[0])}" style="color:#0b6b45">${esc(m[1] || m[0])}</a>`;
    at = m.index! + m[0].length;
  }
  return out + esc(text.slice(at));
}

// Plain text in, HTML out: a blank line starts a paragraph, "- " makes a list, [words](link) makes a link,
// and a link alone on its line becomes a button.
export function toHtml(body: string): string {
  return body.trim().split(/\n\s*\n/).map((block) => {
    const button = block.trim().match(/^\[([^\]\n]+)\]\((https?:\/\/[^\s)]+)\)$/);
    if (button) return `<p style="margin:0 0 20px"><a href="${esc(button[2])}" style="display:inline-block;background:#244c3b;color:#ffffff;font-weight:bold;text-decoration:none;padding:13px 24px;border-radius:999px">${esc(button[1])}</a></p>`;
    let html = "", items: string[] = [], lines: string[] = [];
    const flush = () => {
      if (lines.length) html += `<p style="margin:0 0 16px">${lines.map(inline).join("<br>")}</p>`;
      if (items.length) html += `<ul style="margin:0 0 16px;padding-left:22px">${items.map((i) => `<li style="margin:0 0 8px">${inline(i)}</li>`).join("")}</ul>`;
      lines = []; items = [];
    };
    for (const line of block.split("\n")) {
      const item = line.match(/^\s*[-•]\s+(.*)$/);
      if (item ? lines.length : items.length) flush();
      if (item) items.push(item[1]); else if (line.trim()) lines.push(line.trim());
    }
    flush();
    return html;
  }).join("");
}

export type Mail = { email: string; token: string | null; kind: string; subject: string; body: string };
export function build(m: Mail, test = false) {
  const stop = m.kind === "notice" ? null : `${SITE}/unsubscribe#${m.token}`;
  const why = stop ? "You are getting this because you are on the Mwalimu.site news list." : "This is an important message for everyone with a Mwalimu.site account.";
  const plain = m.body.trim().replace(/\[([^\]\n]+)\]\((https?:\/\/[^\s)]+)\)/g, "$1: $2");
  return {
    sender: { name: "Mwalimu.site", email: "hello@mwalimu.site" }, replyTo: { name: "Mwalimu.site", email: ADMIN },
    to: [{ email: m.email }], subject: (test ? "[Test] " : "") + m.subject, tags: [test ? "test" : m.kind],
    textContent: `${plain}\n\n--\n${why}${stop ? `\nUnsubscribe: ${stop}` : ""}\nMwalimu.site, Uganda`,
    htmlContent: `<!doctype html><html><body style="margin:0;padding:24px;font-family:Arial,sans-serif;font-size:16px;line-height:1.5;color:#1d2b24"><div style="max-width:560px;margin:0 auto">${toHtml(m.body)}<p style="margin:28px 0 0;padding-top:16px;border-top:1px solid #dfe6dc;font-size:13px;color:#5b6a62">${why}${stop ? ` <a href="${stop}" style="color:#5b6a62">Unsubscribe</a>` : ""}<br>Mwalimu.site, Uganda</p></div></body></html>`,
    ...(stop && !test ? { headers: { "List-Unsubscribe": `<${env("SUPABASE_URL")}/functions/v1/news-mail?action=stop&t=${m.token}>`, "List-Unsubscribe-Post": "List-Unsubscribe=One-Click" } } : {}),
  };
}

// ---------------------------------------------------------------- the weekly email

type Resource = { id: string; title: string; subject: string | null; class_level: string | null };
function slugFor(title: string, id: string) { // identical to functions/_lib/site.js
  let base = String(title || "").normalize("NFKD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/&/g, " and ")
    .replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "");
  if (base.length > 70) {
    base = base.slice(0, 70);
    const cut = base.lastIndexOf("-");
    if (cut > 30) base = base.slice(0, cut);
  }
  return (base ? base + "-" : "") + id;
}
export function weekly(list: Resource[]): { subject: string; body: string } {
  const clean = (t: string) => { const s = t.replace(/[\[\]()]/g, " ").replace(/\s+/g, " ").trim(); return s.length > 90 ? s.slice(0, 90).replace(/\s+\S*$/, "") + "…" : s; };
  const seen = new Set<string>();
  const different = list.filter((x) => { const k = clean(x.title).replace(/\s+\d$/, "").toLowerCase(); return !seen.has(k) && !!seen.add(k); }); // the same file uploaded twice
  const count = new Map<string, number>();
  for (const x of different) if (x.subject) count.set(x.subject, (count.get(x.subject) || 0) + 1);
  const subjects = [...count].sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]));
  // Take turns between subjects, so one big upload does not fill the whole list.
  const bySubject = new Map<string, Resource[]>();
  for (const x of different) bySubject.set(x.subject || "", [...(bySubject.get(x.subject || "") || []), x]);
  const shown: Resource[] = [];
  for (let i = 0; shown.length < Math.min(10, different.length); i++) for (const group of bySubject.values()) if (group[i] && shown.length < 10) shown.push(group[i]);
  const n = different.length, things = n === 1 ? "1 new resource" : `${n} new resources`;
  const names = subjects.slice(0, 6).map(([s, c]) => (subjects.length > 1 ? `${s} (${c})` : s)).join(", ") + (subjects.length > 6 ? " and more" : "");
  return {
    subject: `${things} for teachers this week`,
    body: [`Hello,`, `We added ${things} to Mwalimu.site this week${names ? `: ${names}` : ""}. They are free to download.`,
      (n > shown.length ? "Some of them:\n" : "") + shown.map((x) => `- [${clean(x.title)}](${SITE}/resources/${slugFor(x.title, x.id)})${x.class_level || x.subject ? `, ${[x.class_level, x.subject].filter(Boolean).join(" ")}` : ""}`).join("\n"),
      `[See all resources](${SITE}/resources)`, "Is there something you need but cannot find? Reply to this email and tell us the class and subject.", "Thank you,\nThe Mwalimu.site team"].join("\n\n"),
  };
}

async function runWeekly(sample: boolean) {
  const [settings] = await rest("email_settings?select=*");
  if (!sample && !settings.weekly_on) return { sent: false, why: "switched off" };
  const now = new Date().toISOString(), since = sample ? new Date(Date.now() - 7 * 86400000).toISOString() : settings.weekly_upto;
  const list: Resource[] = await rest(`resources?is_published=eq.true&created_at=gt.${encodeURIComponent(since)}&created_at=lte.${encodeURIComponent(now)}&select=id,title,subject,class_level&order=created_at.desc&limit=1000`);
  if (!list.length) return { sent: false, why: "nothing new" };
  const mail = weekly(list);
  if (sample) return { ...(await send({ ...mail, email: ADMIN, token: "sample", kind: "weekly" }, true)), ...mail };
  if (!(await rpc("email_audience_count", { p_kind: "weekly" }))) return { sent: false, why: "nobody on the list yet" };
  // Move the marker first, so two runs can't both send.
  if (!(await rest(`email_settings?weekly_upto=eq.${encodeURIComponent(since)}`, "PATCH", { weekly_upto: now })).length) return { sent: false, why: "already sent" };
  const [campaign] = await rest("email_campaigns", "POST", { kind: "weekly", ...mail });
  const people = await rpc("queue_email", { p_id: campaign.id });
  return { queued: people, ...(await run()) };
}

// ---------------------------------------------------------------- sending

// Tried again only when Brevo clearly refused it. If the connection broke, it may have been sent.
async function send(m: Mail, test = false): Promise<{ status: string; error: string | null }> {
  try {
    const r = await brevo("smtp/email", build(m, test));
    if (r.ok) return { status: "sent", error: null };
    return { status: [401, 402, 403, 429].includes(r.status) ? "queued" : "failed", error: `brevo ${r.status}: ${(await r.text()).slice(0, 200)}` };
  } catch (e) { return { status: "failed", error: `connection: ${String(e).slice(0, 200)}` }; }
}

// Copies answers to the Brevo list, and picks up people who unsubscribed from an email written in Brevo.
async function syncList() {
  const [{ brevo_list_id: list }] = await rest("email_settings?select=brevo_list_id");
  if (!list) return;
  for (const p of await rpc("unsynced_email_news")) {
    const r = p.wants ? await brevo("contacts", { email: p.email, listIds: [list], updateEnabled: true, emailBlacklisted: false })
      : await brevo(`contacts/lists/${list}/contacts/remove`, { emails: [p.email] });
    // 400/404 on removal: the person was never on the list.
    if (r.ok || (!p.wants && (r.status === 400 || r.status === 404))) await rest(`email_news?user_id=eq.${p.user_id}&updated_at=eq.${encodeURIComponent(p.updated_at)}`, "PATCH", { synced: true });
    else console.error("brevo list", r.status, (await r.text()).slice(0, 200));
  }
  const gone: string[] = [];
  for (let offset = 0; ; offset += 500) {
    const r = await brevo(`contacts/lists/${list}/contacts?limit=500&offset=${offset}`);
    if (!r.ok) throw new Error("brevo list " + r.status);
    const contacts: { email: string; emailBlacklisted: boolean }[] = (await r.json()).contacts || [];
    gone.push(...contacts.filter((c) => c.emailBlacklisted).map((c) => c.email.toLowerCase()));
    if (contacts.length < 500) break;
  }
  if (gone.length) await rpc("stop_email_news", { p_emails: gone });
}

async function report(chatId: number, text: string) {
  const token = env("TELEGRAM_JOBS_BOT_TOKEN").trim() || (await rpc("get_telegram_jobs_token"));
  await fetch(`https://api.telegram.org/bot${token}/sendMessage`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ chat_id: chatId, text }) });
}

async function run() {
  await syncList(); // first, so nobody who unsubscribed in Brevo gets the next email
  const count: Record<string, number> = { sent: 0, queued: 0, failed: 0 }, until = Date.now() + 40000;
  while (Date.now() < until) {
    const batch: (Mail & { campaign_id: string; user_id: string })[] = await rpc("claim_email_sends");
    if (!batch.length) break;
    const todo = [...batch];
    await Promise.all(Array.from({ length: 5 }, async () => {
      for (let m; (m = todo.shift());) {
        const result = await send(m);
        count[result.status]++;
        await rest(`email_sends?campaign_id=eq.${m.campaign_id}&user_id=eq.${m.user_id}`, "PATCH", { ...result, updated_at: new Date().toISOString() });
      }
    }));
    if (count.queued) break; // Brevo is refusing: wait for the next run
  }
  for (const c of await rpc("finish_emails")) {
    if (c.chat_id) await report(c.chat_id, `✅ Email sent: “${c.subject}”\n\n${c.sent} sent${c.failed ? `, ${c.failed} could not be sent` : ""}.`).catch(() => {});
  }
  return count;
}

async function stop(req: Request, url: URL) {
  const input = url.searchParams.has("t") ? { token: url.searchParams.get("t") } : await req.json().catch(() => ({}));
  const token = String(input.token || "");
  if (!/^[a-f0-9]{64}$/.test(token)) return reply({ ok: false, error: "This link is not complete. Open it again from the email." }, 400);
  const found = await rest(`email_news?token=eq.${token}`, "PATCH", { wants: input.again === true, source: "unsubscribe", synced: false, updated_at: new Date().toISOString() });
  return found.length ? reply({ ok: true }) : reply({ ok: false, error: "We could not find this address. Write to adminmwalimu@gmail.com and we will take you off the list." }, 404);
}

export async function handler(req: Request): Promise<Response> {
  const url = new URL(req.url), action = url.searchParams.get("action");
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: HEADERS });
  const t = url.searchParams.get("t") || "";
  if (req.method === "GET" && action === "stop" && /^[a-f0-9]{64}$/.test(t)) return Response.redirect(`${SITE}/unsubscribe#${t}`, 302); // older email apps open the link
  if (req.method !== "POST") return reply({ error: "Not found" }, 404);
  try {
    if (action === "stop") return await stop(req, url);
    const secret = await rpc("get_mwalimu_auto_jobs_cron_secret");
    if (!secret || String(secret).length < 32 || req.headers.get("x-mwalimu-cron-secret") !== secret) return reply({ error: "Forbidden" }, 403);
    key = await rpc("get_brevo_key");
    if (!key) return reply({ ok: false, error: "No Brevo key" }, 503);
    const input = await req.json().catch(() => ({}));
    if (action === "run") return reply({ ok: true, ...(await run()) });
    if (action === "weekly") return reply({ ok: true, ...(await runWeekly(input.sample === true)) });
    if (action === "test") {
      const [c] = await rest(`email_campaigns?id=eq.${encodeURIComponent(String(input.id))}&select=kind,subject,body`);
      if (!c?.subject || !c.body) return reply({ ok: false, error: "This email is not finished." }, 400);
      const r = await send({ ...c, email: ADMIN, token: "sample" }, true);
      return reply({ ok: r.status === "sent", error: r.error }, r.status === "sent" ? 200 : 502);
    }
    return reply({ error: "Not found" }, 404);
  } catch (e) {
    console.error(action, (e as Error).message);
    return reply({ ok: false, error: "That did not work. Please try again." }, 500);
  }
}

if (typeof Deno !== "undefined") Deno.serve(handler);
