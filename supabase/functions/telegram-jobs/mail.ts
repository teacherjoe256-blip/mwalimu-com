// Writing emails to members in the jobs bot (/email and /weekly), for the administrators only.
// The bot saves the draft; the news-mail function does the sending.

type Tools = { rest: (path: string, init?: RequestInit) => Promise<any>; tg: (method: string, body: Record<string, unknown>) => Promise<any>; say: (chat: number, text: string, more?: Record<string, unknown>) => Promise<any>; esc: (s: unknown) => string; url: () => string };
type Draft = { id: string; kind: "news" | "notice" | "weekly"; subject: string | null; body: string | null; status: string; asking: "subject" | "body" | null; chat_id: number; bot_message_id: number | null; user_id: number };

const ADMIN = "adminmwalimu@gmail.com";
const NAMES = { news: "📣 News or advert", notice: "🚨 Important message", weekly: "📚 Weekly email" };
const members = (n: number) => (n === 1 ? "1 member" : `${n} members`);

export function mailTools({ rest, tg, say, esc, url }: Tools) {
  const rpc = (name: string, body: unknown = {}) => rest("rpc/" + name, { method: "POST", body: JSON.stringify(body) });
  const save = (id: string, fields: Record<string, unknown>) => rest(`email_campaigns?id=eq.${id}&status=eq.draft`, { method: "PATCH", body: JSON.stringify({ ...fields, updated_at: new Date().toISOString() }) });
  const count = (kind: string): Promise<number> => rpc("email_audience_count", { p_kind: kind });
  const kb = (rows: unknown[][]) => ({ reply_markup: { inline_keyboard: rows } });
  async function call(action: string, body: unknown): Promise<any> {
    const secret = await rpc("get_mwalimu_auto_jobs_cron_secret");
    const r = await fetch(`${url()}/functions/v1/news-mail?action=${action}`, { method: "POST", headers: { "Content-Type": "application/json", "x-mwalimu-cron-secret": secret }, body: JSON.stringify(body) });
    return r.json().catch(() => ({ ok: false }));
  }
  const edit = (chat: number, message: number, text: string, rows: unknown[][] = []) =>
    tg("editMessageText", { chat_id: chat, message_id: message, text, parse_mode: "HTML", link_preview_options: { is_disabled: true }, ...kb(rows) });
  const stopAsking = (chat: number) => rest(`email_campaigns?chat_id=eq.${chat}&asking=not.is.null`, { method: "PATCH", body: JSON.stringify({ asking: null }) });

  async function preview(d: Draft): Promise<{ text: string; rows: unknown[][] }> {
    const n = await count(d.kind), body = d.body || "";
    return {
      text: `<b>${NAMES[d.kind]}</b>\nGoes to: ${d.kind === "notice" ? `all ${members(n)}` : `${members(n)} on the news list`}\n\n<b>${esc(d.subject)}</b>\n\n${esc(body.length > 3000 ? body.slice(0, 3000) + "…" : body)}`,
      rows: [[{ text: `📨 Send to ${members(n)}`, callback_data: `M|s|${d.id}` }], [{ text: "👀 Send me a test first", callback_data: `M|t|${d.id}` }],
        [{ text: "✏️ Subject", callback_data: `M|es|${d.id}` }, { text: "✏️ Message", callback_data: `M|eb|${d.id}` }], [{ text: "✖️ Cancel", callback_data: `M|c|${d.id}` }]],
    };
  }
  async function showPreview(d: Draft) {
    const view = await preview(d);
    const r = await say(d.chat_id, view.text, kb(view.rows));
    if (r.ok) await save(d.id, { bot_message_id: r.result.message_id });
  }

  async function start(chat: number) {
    await stopAsking(chat);
    const [news, all] = await Promise.all([count("news"), count("notice")]);
    return say(chat, `✉️ <b>Write an email</b>\n\n📣 <b>News or advert</b>, such as Mwalimu AI: goes to the ${members(news)} on the news list.\n\n🚨 <b>Important message</b>: goes to all ${members(all)}, even those who said no to news. Use it only for things everyone must know, never for adverts.`,
      kb([[{ text: "📣 News or advert", callback_data: "M|n|news" }], [{ text: "🚨 Important message", callback_data: "M|n|notice" }]]));
  }

  async function weekly(chat: number, message?: number) {
    const [{ weekly_on: on }] = await rest("email_settings?select=weekly_on");
    const n = await count("weekly");
    const text = `📚 <b>Weekly email of new resources</b>\n\nIt is <b>${on ? "on" : "off"}</b>. ${on ? "It goes out every Friday at about 6 pm" : "When it is on, it goes out every Friday at about 6 pm"} to the ${members(n)} on the news list. Nothing is sent in a week with no new resources.`;
    const rows = [[{ text: `👀 Send a sample to ${ADMIN}`, callback_data: "M|w|sample" }], [{ text: on ? "⏸ Turn it off" : "✅ Turn it on", callback_data: `M|w|${on ? "off" : "on"}` }]];
    return message ? edit(chat, message, text, rows) : say(chat, text, kb(rows));
  }

  // True when the text was the answer to a question about an email.
  async function onText(chat: number, text: string): Promise<boolean> {
    const since = new Date(Date.now() - 30 * 60000).toISOString();
    const [d]: Draft[] = await rest(`email_campaigns?chat_id=eq.${chat}&status=eq.draft&asking=not.is.null&updated_at=gt.${encodeURIComponent(since)}&select=*&order=updated_at.desc&limit=1`);
    if (!d) return false;
    if (d.asking === "subject") {
      d.subject = text.replace(/\s+/g, " ").trim();
      if (d.subject.length > 120) { await say(chat, "⚠️ That subject is too long. Send a shorter one, up to about 10 words."); return true; }
    } else d.body = text.trim();
    const next = d.body ? null : "body";
    await save(d.id, { subject: d.subject, body: d.body, asking: next });
    if (next) await say(chat, "Now send me the <b>message</b>.\n\nLeave an empty line between paragraphs. You can include web links.");
    else await showPreview(d);
    return true;
  }

  async function onTap(cb: any) {
    const [, op, id] = String(cb.data).split("|");
    const chat = cb.message.chat.id, message = cb.message.message_id;
    const ack = (text = "", alert = false) => tg("answerCallbackQuery", { callback_query_id: cb.id, text, show_alert: alert });
    if (op === "w") {
      if (id === "sample") {
        await ack("Sending the sample…");
        const r = await call("weekly", { sample: true });
        return say(chat, r.status === "sent" ? `📨 The sample is on its way to ${ADMIN}.` : r.why === "nothing new" ? "There are no new resources from the last 7 days to show." : "⚠️ The sample was not sent. Please try again.");
      }
      // Starting again must not announce everything uploaded while it was off.
      const [{ weekly_upto: upto }] = await rest("email_settings?select=weekly_upto");
      const weekAgo = Date.now() - 7 * 86400000;
      await rest("email_settings?only_one=is.true", { method: "PATCH", body: JSON.stringify(id === "on" ? { weekly_on: true, ...(Date.parse(upto) < weekAgo ? { weekly_upto: new Date(weekAgo).toISOString() } : {}) } : { weekly_on: false }) });
      await ack(id === "on" ? "It is on ✅" : "It is off");
      return weekly(chat, message);
    }
    if (op === "n") {
      if (id !== "news" && id !== "notice") return ack();
      await ack();
      await stopAsking(chat);
      await rest("email_campaigns", { method: "POST", body: JSON.stringify({ kind: id, asking: "subject", chat_id: chat, user_id: cb.from.id }) });
      return edit(chat, message, `<b>${NAMES[id]}</b>\n\nSend me the <b>subject</b>. It is the line people see before they open the email.`);
    }
    if (!/^[0-9a-f-]{36}$/.test(id || "")) return ack();
    const [d]: Draft[] = await rest(`email_campaigns?id=eq.${id}&select=*`);
    if (!d || String(d.user_id) !== String(cb.from.id)) return ack("This email is no longer available.");
    if (d.status !== "draft") return ack(d.status === "cancelled" ? "This one was cancelled." : "This email was already sent.", true);
    switch (op) {
      case "es": case "eb":
        await ack();
        await stopAsking(chat);
        await save(d.id, { asking: op === "es" ? "subject" : "body" });
        return say(chat, op === "es" ? "Send me the new <b>subject</b>." : "Send me the whole new <b>message</b>. It replaces the old one.");
      case "t": {
        await ack("Sending the test…");
        const r = await call("test", { id: d.id });
        return say(chat, r.ok ? `👀 Test sent to ${ADMIN}. Check it, then tap Send above.` : "⚠️ The test was not sent. Please try again.");
      }
      case "s": {
        const n = await count(d.kind);
        if (!n) return ack("Nobody is on the news list yet.", true);
        await ack();
        return edit(chat, message, `Send <b>${esc(d.subject)}</b> to <b>${members(n)}</b> now?\n\nEmails can't be taken back.${n > 150 ? `\n\nAbout 150 go out each day, so this takes ${Math.ceil(n / 150)} days.` : ""}`,
          [[{ text: "✅ Yes, send it", callback_data: `M|y|${d.id}` }], [{ text: "⬅️ Back", callback_data: `M|v|${d.id}` }]]);
      }
      case "v": { await ack(); const view = await preview(d); return edit(chat, message, view.text, view.rows); }
      case "y": {
        const n = await rpc("queue_email", { p_id: d.id });
        if (n == null) return ack("This email was already sent.", true);
        await ack("Sending…");
        await edit(chat, message, `📨 Sending <b>${esc(d.subject)}</b> to ${members(n)}. I'll tell you when it is done.`);
        return call("run", {}); // the 5-minute schedule finishes it if this is interrupted
      }
      case "c":
        await save(d.id, { status: "cancelled", asking: null });
        await ack("Cancelled");
        return edit(chat, message, `✖️ Cancelled: ${esc(d.subject || "email")}`);
      default: return ack();
    }
  }
  return { start, weekly, onText, onTap, stopAsking };
}
