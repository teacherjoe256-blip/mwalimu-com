// mwalimu.site Telegram upload bot.
// Forward a document to the bot: it reads class, subject, term and type from the file
// name and caption, asks with buttons for anything it cannot tell, stores the file in the
// same bucket as the admin dashboard and publishes it on mwalimu.site straight away.
// Documents whose details are all found automatically go live with no questions; the bot
// only stops to ask when it cannot tell the class, subject or type, or when the file
// looks like a duplicate. Once those answers are given, the document goes live too.
//
// Secrets (Supabase > Edge Functions > Secrets):
//   TELEGRAM_BOT_TOKEN    token from @BotFather
//   TELEGRAM_ALLOWED_IDS  comma-separated Telegram user IDs (and channel IDs) allowed to upload
//   MWALIMU_FILES_KEY     key for saving files to Cloudflare R2 through mwalimu.site/api/files

const BUCKET = "mwalimu-resources"; // old Supabase Storage bucket, only for deleting files saved before the move to R2
const FILES_API = "https://mwalimu.site/api/files"; // Cloudflare R2, through the website (worker/files.js)
const MAX_BYTES = 20 * 1024 * 1024; // Telegram bots can download files up to 20 MB
const EXT_MIME: Record<string, string> = {
  pdf: "application/pdf",
  doc: "application/msword",
  docx: "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
  ppt: "application/vnd.ms-powerpoint",
  pptx: "application/vnd.openxmlformats-officedocument.presentationml.presentation",
  xls: "application/vnd.ms-excel",
  xlsx: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
  odt: "application/vnd.oasis.opendocument.text",
  ods: "application/vnd.oasis.opendocument.spreadsheet",
  odp: "application/vnd.oasis.opendocument.presentation",
};

export const CLASSES = ["P1", "P2", "P3", "P4", "P5", "P6", "P7", "S1", "S2", "S3", "S4", "S5", "S6"];
export const SUBJECTS: Record<string, string[]> = {
  primary: ["English", "Literacy", "Mathematics", "Science", "Social Studies", "Religious Education"],
  secondary: [
    "Biology", "Chemistry", "Physics", "Mathematics", "English", "Literature in English", "Geography", "History",
    "ICT", "Agriculture", "Entrepreneurship", "Economics", "Christian Religious Education",
    "Islamic Religious Education", "Kiswahili", "General Paper", "Subsidiary Mathematics", "Physical Education",
    "Art and Design", "Technology and Design", "Nutrition and Food Technology",
  ],
};
export const TYPES: [string, string][] = [
  ["schemes-of-work", "Scheme of work"],
  ["lesson-plans", "Lesson plans"],
  ["notes", "Notes"],
  ["exercises", "Exercises / worksheets"],
  ["tests", "Tests / examinations"],
  ["other", "Other"],
];
const TYPE_LABEL = Object.fromEntries(TYPES);
const CLASS_NAME = (c: string) => (c[0] === "P" ? "Primary " : "Senior ") + c.slice(1);

export type Details = {
  level?: string;
  classLevel?: string;
  subject?: string;
  term?: string | null;
  type?: string;
  title?: string;
  fixing?: boolean;
  titleAsked?: boolean;
};

const NUM: Record<string, string> = { one: "1", two: "2", three: "3", four: "4", five: "5", six: "6", seven: "7", i: "1", ii: "2", iii: "3", iv: "4", v: "5", vi: "6", vii: "7" };
const WORDNUM = "(one|two|three|four|five|six|seven|[1-7])";

// Order matters: longer / more specific names first.
const SUBJECT_PATTERNS: [string, RegExp][] = [
  ["Subsidiary Mathematics", /\b(sub ?maths?|subsidiary (maths?|mathematics)|sub math(ematic)?s?)\b/],
  ["Literature in English", /\b(literature|lit)\b/],
  ["Christian Religious Education", /\b(cre|christian religious( education)?)\b/],
  ["Islamic Religious Education", /\b(ire|islamic( religious( education)?)?)\b/],
  ["Nutrition and Food Technology", /\b(food (and|&) nutrition|nutrition|food tech(nology)?)\b/],
  ["Technology and Design", /\b(technology and design|tech(nical)? drawing|td)\b/],
  ["Art and Design", /\b(fine art|art and design|art)\b/],
  ["Physical Education", /\b(physical education|pe)\b/],
  ["General Paper", /\b(general paper|gp)\b/],
  ["Social Studies", /\b(social studies|sst)\b/],
  ["Religious Education", /\b(religious education|re)\b/],
  ["Biology", /\b(biology|bio)\b/],
  ["Chemistry", /\b(chemistry|chem)\b/],
  ["Physics", /\b(physics|phy|phys)\b/],
  ["Mathematics", /\b(mathematics|maths?|mtc|mth)\b/],
  ["Literacy", /\b(literacy)\b/],
  ["English", /\b(english|eng)\b/],
  ["Geography", /\b(geography|geog|geo)\b/],
  ["History", /\b(history|hist)\b/],
  ["ICT", /\b(ict|computer( studies)?)\b/],
  ["Agriculture", /\b(agriculture|agric|agr)\b/],
  ["Entrepreneurship", /\b(entrepreneurship|entrep|ent)\b/],
  ["Economics", /\b(economics|econ)\b/],
  ["Kiswahili", /\b(kiswahili|swahili)\b/],
  ["Science", /\b(integrated science|science|sci)\b/],
];

const TYPE_PATTERNS: [string, RegExp][] = [
  ["schemes-of-work", /\b(schemes?( of work)?|sow)\b/],
  ["lesson-plans", /\blesson ?plans?\b/],
  ["tests", /\b(exams?|examinations?|tests?|papers?|bot|mot|eot|mock|uneb|uce|uace|ple|quiz|marking (guide|scheme)|answers?|mid ?term|end of (term|year)|beginning of term|assessments?|aoi|activit(y|ies) of integration)\b/],
  ["exercises", /\b(exercises?|worksheets?|assignments?|homework|holiday (work|package|assignment)|revision questions|questions)\b/],
  ["notes", /\b(notes?|summary|summaries|handouts?|lessons?|topics?|textbook|chapter)\b/],
];

export function normalize(s: string): string {
  return (s || "")
    .toLowerCase()
    .replace(/\.(pdf|docx?|pptx?|xlsx?|od[tsp])$/i, "")
    .replace(/https?:\/\/\S+|t\.me\/\S+|@\w+/g, " ")
    .replace(/[_\-.,;:()[\]{}|/\\+]+/g, " ")
    .replace(/([a-z])(\d)/g, "$1 $2") // "s2" -> "s 2", "term1" -> "term 1"
    .replace(/(\d)([a-z])/g, "$1 $2")
    .replace(/\s+/g, " ")
    .trim();
}

export function detect(raw: string): Details {
  const t = " " + normalize(raw) + " ";
  const d: Details = {};

  // class
  let m = t.match(new RegExp(`\\b(?:senior|sen|form|s)\\s?${WORDNUM}\\b`));
  if (m && +(NUM[m[1]] || m[1]) <= 6) d.classLevel = "S" + (NUM[m[1]] || m[1]);
  if (!d.classLevel) {
    m = t.match(new RegExp(`\\b(?:primary|pri|p)\\s?${WORDNUM}\\b`));
    if (m) d.classLevel = "P" + (NUM[m[1]] || m[1]);
  }
  if (!d.classLevel) {
    if (/\buace\b/.test(t)) d.classLevel = "S6";
    else if (/\buce\b/.test(t)) d.classLevel = "S4";
    else if (/\bple\b/.test(t)) d.classLevel = "P7";
  }
  if (d.classLevel) d.level = d.classLevel[0] === "P" ? "primary" : "secondary";

  // term
  m = t.match(/\b(?:term|t)\s?(1|2|3|one|two|three|iii|ii|i)\b/) ;
  if (m) d.term = "term-" + (NUM[m[1]] || m[1]);
  else if ((m = t.match(/\b(first|second|third)\s+term\b/))) d.term = "term-" + { first: 1, second: 2, third: 3 }[m[1] as "first"];

  // subject: earliest match in the text wins
  let best: [number, string] | null = null;
  for (const [name, re] of SUBJECT_PATTERNS) {
    const r = new RegExp(re.source, "g");
    let x: RegExpExecArray | null;
    while ((x = r.exec(t))) {
      if (!best || x.index < best[0]) best = [x.index, name];
      break;
    }
  }
  if (best) d.subject = best[1];
  if (d.subject && !d.level) {
    const inPrimary = SUBJECTS.primary.includes(d.subject), inSecondary = SUBJECTS.secondary.includes(d.subject);
    if (inPrimary && !inSecondary) d.level = "primary";
    if (inSecondary && !inPrimary) d.level = "secondary";
  }

  // type: first pattern (by priority) that matches
  for (const [type, re] of TYPE_PATTERNS) if (re.test(t)) { d.type = type; break; }
  return d;
}

// Caption wins over the file name for every field it states.
export function detectAll(caption: string, fileName: string): Details {
  const a = detect(caption || ""), b = detect(fileName || "");
  const d: Details = { ...b };
  for (const k of Object.keys(a) as (keyof Details)[]) if (a[k] !== undefined) (d as any)[k] = a[k];
  if (a.classLevel) d.level = a.level;
  d.title = makeTitle(fileName);
  return clean(d);
}

// Drop values that do not fit together (e.g. a primary-only subject for S2).
export function clean(d: Details): Details {
  if (d.classLevel) d.level = d.classLevel[0] === "P" ? "primary" : "secondary";
  if (d.subject && d.level && !SUBJECTS[d.level].includes(d.subject)) {
    if (d.level === "secondary" && d.subject === "Science") d.subject = undefined;
    else if (d.level === "primary" && d.subject === "Literature in English") d.subject = "English";
    else d.subject = undefined;
  }
  return d;
}

export function makeTitle(fileName: string): string {
  let s = (fileName || "").replace(/\.[a-z0-9]{2,5}$/i, "");
  s = s.replace(/https?:\/\/\S+|t\.me\/\S+|@\w+/g, " ").replace(/[_]+|(?<=\w)[-.](?=\w)/g, " ").replace(/\s+/g, " ").trim();
  const words = s.replace(/\b(doc|docx|img|wa|file|scan|scanned|document|copy|final|new)\b/gi, "").replace(/[^a-z]/gi, "");
  if (words.length < 4) return "";
  if (s === s.toLowerCase() || s === s.toUpperCase()) {
    s = s.toLowerCase().replace(/\b[a-z]/g, (c) => c.toUpperCase()).replace(/\b(S|P)(\d)\b/gi, (_, a, b) => a.toUpperCase() + b);
  }
  return s.replace(/\b([SsPp]) (\d)\b/g, (_, a, b) => a.toUpperCase() + b).slice(0, 180);
}

export function autoTitle(d: Details): string {
  const short: Record<string, string> = { "schemes-of-work": "Scheme of Work", "lesson-plans": "Lesson Plans", notes: "Notes", exercises: "Exercises", tests: "Examination", other: "Resource" };
  return d.title || [d.classLevel, d.subject, d.term ? "Term " + d.term.slice(-1) : "", short[d.type || "other"]].filter(Boolean).join(" ");
}

export function describe(d: Details): string {
  const type = (TYPE_LABEL[d.type || "other"] || "Resource").replace(" / ", " and ");
  return `${type} for ${CLASS_NAME(d.classLevel!)} ${d.subject}${d.term ? ", Term " + d.term.slice(-1) : ""}.`;
}

// Next question to ask, or null when the document can be saved.
export function nextNeed(d: Details): "class" | "subject" | "term" | "type" | "title" | null {
  if (!d.classLevel) return "class";
  if (!d.subject) return "subject";
  if (d.fixing && d.term === undefined) return "term";
  if (!d.type) return "type";
  if (d.fixing && !d.titleAsked) return "title";
  return null;
}

// ---------------------------------------------------------------- runtime

const env = (k: string) => (typeof Deno !== "undefined" ? Deno.env.get(k) || "" : "");
const SB_URL = () => env("SUPABASE_URL");
const SB_KEY = () => env("SUPABASE_SERVICE_ROLE_KEY");
const TOKEN = () => env("TELEGRAM_BOT_TOKEN");
const FILES_KEY = () => env("MWALIMU_FILES_KEY");
const ALLOWED = () => new Set(env("TELEGRAM_ALLOWED_IDS").split(/[\s,]+/).filter(Boolean));

const isOwner = (id: unknown) => id != null && ALLOWED().has(String(id));

async function isMember(id: unknown): Promise<boolean> {
  if (id == null) return false;
  if (isOwner(id)) return true;
  const rows = await rest(`telegram_users?user_id=eq.${Number(id)}&select=user_id`);
  return rows.length > 0;
}

// Use a one-time invite code. Returns true when the person now has access.
async function redeem(code: string, from: any): Promise<boolean> {
  const now = new Date().toISOString();
  const used = await rest(`telegram_invites?code=eq.${code}&used_by=is.null&expires_at=gt.${encodeURIComponent(now)}`, {
    method: "PATCH", body: JSON.stringify({ used_by: from.id, used_at: now }),
  });
  if (!used.length) return false;
  const name = [from.first_name, from.last_name].filter(Boolean).join(" ") || null;
  await rest("telegram_users", {
    method: "POST", headers: { Prefer: "resolution=merge-duplicates,return=representation" },
    body: JSON.stringify({ user_id: from.id, name, username: from.username || null, invite_code: code }),
  });
  await tg("sendMessage", { chat_id: used[0].created_by, parse_mode: "HTML", text: `👤 <b>${esc(name || "Someone")}</b>${from.username ? " (@" + esc(from.username) + ")" : ""} joined with your invite link. Use /users to remove access.` });
  return true;
}

let BOT_NAME = "";
async function botName(): Promise<string> {
  if (!BOT_NAME) BOT_NAME = (await tg("getMe", {})).result?.username || "MwalimuUploads_bot";
  return BOT_NAME;
}

async function webhookSecret(): Promise<string> {
  const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode("mwalimu-telegram-webhook:" + TOKEN()));
  return Array.from(new Uint8Array(buf)).map((b) => b.toString(16).padStart(2, "0")).join("").slice(0, 48);
}

async function tg(method: string, body: Record<string, unknown>) {
  const r = await fetch(`https://api.telegram.org/bot${TOKEN()}/${method}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  const j = await r.json().catch(() => ({}));
  if (!j.ok && !/message is not modified/.test(j.description || "")) console.error("telegram", method, j.description);
  return j;
}

async function rest(path: string, init: RequestInit = {}) {
  const r = await fetch(`${SB_URL()}/rest/v1/${path}`, {
    ...init,
    headers: {
      apikey: SB_KEY(),
      Authorization: `Bearer ${SB_KEY()}`,
      "Content-Type": "application/json",
      Prefer: "return=representation",
      ...(init.headers || {}),
    },
  });
  const text = await r.text();
  if (!r.ok) throw new Error(`database ${r.status}: ${text.slice(0, 300)}`);
  return text ? JSON.parse(text) : null;
}

type Row = {
  id: string; file_unique_id: string; file_id: string; file_name: string | null; mime_type: string | null;
  file_size_bytes: number | null; caption: string | null; chat_id: number; bot_message_id: number | null;
  details: Details; asking: string | null; status: string; resource_id: string | null;
};

const getRow = async (id: string): Promise<Row | null> =>
  /^[0-9a-f-]{36}$/.test(id) ? (await rest(`telegram_uploads?id=eq.${id}&select=*`))[0] || null : null;
const saveRow = (id: string, patch: Partial<Row>) =>
  rest(`telegram_uploads?id=eq.${id}`, { method: "PATCH", body: JSON.stringify({ ...patch, updated_at: new Date().toISOString() }) });

const esc = (s: string) => String(s ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const chunk = <T,>(a: T[], n: number) => Array.from({ length: Math.ceil(a.length / n) }, (_, i) => a.slice(i * n, i * n + n));

function question(row: Row, need: string) {
  const d = row.details, id = row.id;
  const name = esc(row.file_name || "this document");
  const known = [d.classLevel, d.subject, d.term ? "Term " + d.term.slice(-1) : "", d.type ? TYPE_LABEL[d.type] : ""].filter(Boolean).join(" · ");
  const head = `📄 <b>${name}</b>${known ? "\n" + esc(known) : ""}\n\n`;
  if (need === "class")
    return { text: head + "Which <b>class</b> is this for?", kb: [...chunk(CLASSES.filter((c) => c[0] === "S"), 3), ...chunk(CLASSES.filter((c) => c[0] === "P"), 4)].map((r) => r.map((c) => ({ text: c, callback_data: `c|${id}|${c}` }))) };
  if (need === "subject") {
    const list = SUBJECTS[d.level || "secondary"];
    return { text: head + "Which <b>subject</b>?", kb: chunk(list.map((s, i) => ({ text: s, callback_data: `s|${id}|${i}` })), 2) };
  }
  if (need === "term")
    return { text: head + "Which <b>term</b>?", kb: [[1, 2, 3].map((n) => ({ text: "Term " + n, callback_data: `m|${id}|term-${n}` })), [{ text: "Not specified", callback_data: `m|${id}|none` }]] };
  if (need === "title")
    return {
      text: `✏️ <b>Name on the website</b>\n${esc(autoTitle(d))}\n\nType the new name and send it to me, or keep this one.`,
      kb: [[{ text: "Keep this name", callback_data: `k|${id}` }]],
    };
  return { text: head + "What <b>type</b> of document is it?", kb: chunk(TYPES.map(([v, l]) => ({ text: l, callback_data: `t|${id}|${v}` })), 2) };
}

function summary(row: Row, published: boolean) {
  const d = row.details;
  const line = [CLASS_NAME(d.classLevel!), d.subject, d.term ? "Term " + d.term.slice(-1) : "", TYPE_LABEL[d.type!]].filter(Boolean).join(" · ");
  const text = `${published ? "🌐 <b>Published</b>" : "✅ <b>Saved as draft</b>"}\n<b>${esc(autoTitle(d))}</b>\n${esc(line)}` +
    (published ? "\nNow visible on mwalimu.site/resources" : "");
  const kb = [[
    published ? { text: "Unpublish", callback_data: `u|${row.id}` } : { text: "✅ Publish", callback_data: `p|${row.id}` },
    { text: "✏️ Fix details", callback_data: `f|${row.id}` },
    { text: "🗑 Delete", callback_data: `d|${row.id}` },
  ]];
  return { text, kb };
}

async function show(row: Row, view: { text: string; kb: unknown[][] }) {
  const markup = { inline_keyboard: view.kb };
  if (row.bot_message_id) {
    const r = await tg("editMessageText", { chat_id: row.chat_id, message_id: row.bot_message_id, text: view.text, parse_mode: "HTML", reply_markup: markup });
    if (r.ok || /not modified/.test(r.description || "")) return;
  }
  const r = await tg("sendMessage", { chat_id: row.chat_id, text: view.text, parse_mode: "HTML", reply_markup: markup });
  if (r.ok) { row.bot_message_id = r.result.message_id; await saveRow(row.id, { bot_message_id: row.bot_message_id }); }
}

async function download(fileId: string): Promise<Uint8Array> {
  const info = await tg("getFile", { file_id: fileId });
  if (!info.ok) throw new Error(info.description || "Telegram would not give the file (it may be over 20 MB).");
  const file = await fetch(`https://api.telegram.org/file/bot${TOKEN()}/${info.result.file_path}`);
  if (!file.ok) throw new Error(`Download from Telegram failed (${file.status}).`);
  return new Uint8Array(await file.arrayBuffer());
}

async function sha256(bytes: Uint8Array): Promise<string> {
  const buf = await crypto.subtle.digest("SHA-256", bytes);
  return Array.from(new Uint8Array(buf)).map((b) => b.toString(16).padStart(2, "0")).join("");
}

// Is this file already on the website? Checks, in order: identical content sent through the bot,
// then the same file name and size (sent through the bot or uploaded in the admin dashboard).
async function findDuplicate(selfId: string, name: string, size: number | null, hash: string | null): Promise<string | null> {
  const live = `status=eq.saved&resource_id=not.is.null&id=neq.${selfId}&select=details,resource_id&limit=1`;
  if (hash) {
    const [r] = await rest(`telegram_uploads?content_sha256=eq.${hash}&${live}`);
    if (r) return autoTitle(r.details);
  }
  if (size) {
    const [r] = await rest(`telegram_uploads?file_name=eq.${encodeURIComponent(name)}&file_size_bytes=eq.${size}&${live}`);
    if (r) return autoTitle(r.details);
    const [res] = await rest(`resources?file_name=eq.${encodeURIComponent(name)}&file_size_bytes=eq.${size}&select=title&limit=1`);
    if (res) return res.title;
  }
  return null;
}

async function storeFile(row: Row): Promise<{ path: string; size: number; mime: string }> {
  const bytes = await download(row.file_id);
  const ext = ((row.file_name || "").split(".").pop() || "pdf").toLowerCase();
  const mime = EXT_MIME[ext] || row.mime_type || "application/octet-stream";
  const path = `${row.details.level}/${row.details.classLevel}/${crypto.randomUUID()}.${ext}`;
  const up = await fetch(`${FILES_API}?path=${encodeURIComponent(path)}`, {
    method: "PUT",
    headers: { "X-Files-Key": FILES_KEY(), "Content-Type": mime },
    body: bytes,
  });
  if (!up.ok) throw new Error(`Storage upload failed: ${(await up.text()).slice(0, 200)}`);
  return { path, size: bytes.byteLength, mime };
}

function resourceFields(d: Details) {
  return {
    level: d.level, class_level: d.classLevel, subject: d.subject, term: d.term || null,
    resource_type: d.type, title: autoTitle(d).slice(0, 180), description: describe(d),
  };
}

// Ask the next question, or save the resource and show the summary.
async function advance(row: Row) {
  row.details = clean(row.details);
  const need = nextNeed(row.details);
  if (need) {
    await saveRow(row.id, { details: row.details, asking: need });
    return show(row, question(row, need));
  }
  row.details.fixing = false;
  delete row.details.titleAsked;
  if (row.resource_id) {
    const [res] = await rest(`resources?id=eq.${row.resource_id}`, { method: "PATCH", body: JSON.stringify({ ...resourceFields(row.details), updated_at: new Date().toISOString() }) });
    await saveRow(row.id, { details: row.details, asking: null, status: "saved" });
    return show(row, summary(row, !!res?.is_published));
  }
  try {
    const f = await storeFile(row);
    const [res] = await rest("resources", {
      method: "POST",
      body: JSON.stringify({ ...resourceFields(row.details), file_path: f.path, file_name: row.file_name, mime_type: f.mime, file_size_bytes: f.size, is_published: true }),
    });
    row.resource_id = res.id;
    await saveRow(row.id, { details: row.details, asking: null, status: "saved", resource_id: res.id, error: null } as Partial<Row>);
    await show(row, summary(row, true));
  } catch (e) {
    const msg = (e as Error).message;
    await saveRow(row.id, { status: "failed", error: msg } as Partial<Row>);
    await show(row, { text: `⚠️ Could not save <b>${esc(row.file_name || "the document")}</b>\n${esc(msg)}`, kb: [[{ text: "Try again", callback_data: `r|${row.id}` }]] });
  }
}

const HELP =
  "📚 <b>Mwalimu upload bot</b>\n\n" +
  "Forward or send me documents (PDF, Word, PowerPoint, Excel, up to 20 MB). I read the class, subject, term and type from the file name and caption, and publish it on mwalimu.site right away. I only stop to ask when I can't tell something; once you answer, it goes live.\n\n" +
  "Tip: add a caption like <i>S2 Biology Term 1 notes</i> to set the details yourself.\n\n" +
  "/drafts: older drafts still waiting to be published\n/help: this message\n\nAdministrator: /invite creates a one-time invite link, /users shows or removes people.";

async function onDocument(msg: any) {
  const doc = msg.document;
  const chatId = msg.chat.id;
  const name: string = doc.file_name || "document";
  const ext = (name.split(".").pop() || "").toLowerCase();
  if (!EXT_MIME[ext]) {
    return tg("sendMessage", { chat_id: chatId, text: `⚠️ ${name}: only PDF, Word, PowerPoint, Excel and OpenDocument files can be uploaded.`, reply_to_message_id: msg.message_id });
  }
  if ((doc.file_size || 0) > MAX_BYTES) {
    return tg("sendMessage", { chat_id: chatId, text: `⚠️ ${name} is over 20 MB. Telegram doesn't let bots download files that big, so please upload this one from the admin dashboard.`, reply_to_message_id: msg.message_id });
  }
  const caption = msg.caption || "";
  const details = detectAll(caption, name);
  const existing: Row[] = await rest(`telegram_uploads?file_unique_id=eq.${encodeURIComponent(doc.file_unique_id)}&select=*`);
  let row = existing[0];
  if (row && row.status === "saved" && row.resource_id) {
    return tg("sendMessage", { chat_id: chatId, parse_mode: "HTML", text: `ℹ️ Already uploaded: <b>${esc(autoTitle(row.details))}</b>`, reply_to_message_id: msg.message_id });
  }
  const fields = { file_id: doc.file_id, file_name: name, mime_type: doc.mime_type || null, file_size_bytes: doc.file_size || null, caption, chat_id: chatId, details, bot_message_id: null, status: "pending", asking: null, resource_id: null };
  if (row) row = (await rest(`telegram_uploads?id=eq.${row.id}`, { method: "PATCH", body: JSON.stringify({ ...fields, updated_at: new Date().toISOString() }) }))[0];
  else row = (await rest("telegram_uploads", { method: "POST", body: JSON.stringify({ ...fields, file_unique_id: doc.file_unique_id }) }))[0];

  // Catch repeats: the same document posted again in the channel arrives as a new Telegram file.
  let hash: string | null = null;
  try { hash = await sha256(await download(doc.file_id)); } catch (e) { console.error("hash failed", (e as Error).message); }
  if (hash) await saveRow(row.id, { content_sha256: hash } as Partial<Row>);
  const dup = await findDuplicate(row.id, name, doc.file_size || null, hash);
  if (dup) {
    await saveRow(row.id, { status: "duplicate" });
    return tg("sendMessage", {
      chat_id: chatId, parse_mode: "HTML", reply_to_message_id: msg.message_id,
      text: `♻️ <b>Already on the website</b>, so I skipped it:\n<b>${esc(dup)}</b>\n\nIf this is really a different document, tap Upload anyway.`,
      reply_markup: { inline_keyboard: [[{ text: "Upload anyway", callback_data: `o|${row.id}` }]] },
    });
  }
  await advance(row);
}

async function botDrafts(chatId: number | null): Promise<{ row: Row; resId: string }[]> {
  const mine = chatId === null ? "" : `&chat_id=eq.${chatId}`;
  const rows: Row[] = await rest(`telegram_uploads?status=eq.saved&resource_id=not.is.null${mine}&select=*&order=created_at.desc&limit=200`);
  if (!rows.length) return [];
  const ids = rows.map((r) => r.resource_id).join(",");
  const res: { id: string; is_published: boolean }[] = await rest(`resources?id=in.(${ids})&select=id,is_published`);
  const draft = new Set(res.filter((r) => !r.is_published).map((r) => r.id));
  return rows.filter((r) => draft.has(r.resource_id!)).map((row) => ({ row, resId: row.resource_id! }));
}

async function onText(msg: any) {
  const text: string = (msg.text || "").trim();
  const chatId = msg.chat.id;
  // A typed message while the bot is waiting for a new name renames that document.
  if (text && !text.startsWith("/")) {
    const [row]: Row[] = await rest(`telegram_uploads?chat_id=eq.${chatId}&asking=eq.title&select=*&order=updated_at.desc&limit=1`);
    if (row) {
      const title = text.replace(/\s+/g, " ").slice(0, 180);
      if (title.length < 3) return tg("sendMessage", { chat_id: chatId, text: "That name is too short. Please send a longer name." });
      if (row.bot_message_id) await tg("editMessageText", { chat_id: chatId, message_id: row.bot_message_id, parse_mode: "HTML", text: `✏️ Renamed to <b>${esc(title)}</b>` });
      row.details.title = title;
      row.details.titleAsked = true;
      row.bot_message_id = null; // show the result as a new message below the user's reply
      await saveRow(row.id, { bot_message_id: null });
      return advance(row);
    }
  }
  const owner = isOwner(msg.from?.id);
  if (/^\/invite/.test(text)) {
    if (!owner) return tg("sendMessage", { chat_id: chatId, text: "Only the administrator can create invite links." });
    const code = Array.from(crypto.getRandomValues(new Uint8Array(12)), (b) => "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789"[b % 56]).join("");
    await rest("telegram_invites", { method: "POST", body: JSON.stringify({ code, created_by: msg.from.id }) });
    const link = `https://t.me/${await botName()}?start=${code}`;
    return tg("sendMessage", {
      chat_id: chatId, parse_mode: "HTML", disable_web_page_preview: true,
      text: `🔗 <b>Invite link</b> (works once, for 7 days):\n${link}\n\nSend it to the person you want to give access. When they open it and tap Start, they can upload documents. Use /users to see or remove people.`,
    });
  }
  if (/^\/users/.test(text)) {
    if (!owner) return tg("sendMessage", { chat_id: chatId, text: "Only the administrator can see the list of people." });
    const people: { user_id: number; name: string | null; username: string | null }[] = await rest("telegram_users?select=user_id,name,username&order=created_at.asc");
    if (!people.length) return tg("sendMessage", { chat_id: chatId, text: "Nobody else has access yet. Use /invite to create an invite link." });
    return tg("sendMessage", {
      chat_id: chatId, parse_mode: "HTML",
      text: `👥 <b>People with access</b> (besides you):\n` + people.map((p) => `• ${esc(p.name || "Unknown")}${p.username ? " @" + esc(p.username) : ""}`).join("\n") + "\n\nTap a name to remove their access.",
      reply_markup: { inline_keyboard: people.map((p) => [{ text: `Remove ${p.name || p.user_id}`.slice(0, 60), callback_data: `R|${p.user_id}` }]) },
    });
  }
  if (/^\/drafts/.test(text)) {
    const drafts = await botDrafts(owner ? null : chatId);
    if (!drafts.length) return tg("sendMessage", { chat_id: chatId, text: "No drafts waiting. Everything sent through the bot is published." });
    const list = drafts.slice(0, 15).map((x) => "• " + esc(autoTitle(x.row.details))).join("\n");
    return tg("sendMessage", {
      chat_id: chatId, parse_mode: "HTML",
      text: `📝 <b>${drafts.length} draft(s)</b> from the bot:\n${list}${drafts.length > 15 ? `\n…and ${drafts.length - 15} more` : ""}`,
      reply_markup: { inline_keyboard: [[{ text: `✅ Publish all ${drafts.length}`, callback_data: "A" }]] },
    });
  }
  return tg("sendMessage", { chat_id: chatId, text: HELP, parse_mode: "HTML" });
}

async function onCallback(cb: any) {
  const [op, id, val] = String(cb.data || "").split("|");
  const ack = (text = "") => tg("answerCallbackQuery", { callback_query_id: cb.id, text });
  const owner = isOwner(cb.from?.id);
  if (op === "R") {
    if (!owner) return ack("Only the administrator can do that.");
    await rest(`telegram_users?user_id=eq.${Number(id)}`, { method: "DELETE" });
    await ack("Access removed");
    return tg("sendMessage", { chat_id: cb.message.chat.id, text: "✅ Access removed. That person can no longer use the bot." });
  }
  if (op === "A") {
    const drafts = await botDrafts(owner ? null : cb.message.chat.id);
    if (drafts.length) {
      const ids = drafts.map((x) => x.resId).join(",");
      await rest(`resources?id=in.(${ids})`, { method: "PATCH", body: JSON.stringify({ is_published: true, updated_at: new Date().toISOString() }) });
      for (const x of drafts) if (x.row.bot_message_id) await show(x.row, summary(x.row, true));
    }
    await ack(`${drafts.length} published`);
    return tg("editMessageText", { chat_id: cb.message.chat.id, message_id: cb.message.message_id, text: `🌐 Published ${drafts.length} document(s).` });
  }
  const row = await getRow(id || "");
  if (!row) return ack("This upload is no longer available.");
  if (!owner && String(row.chat_id) !== String(cb.from?.id)) return ack("Not authorised.");
  row.bot_message_id = cb.message?.message_id ?? row.bot_message_id;
  const d = row.details;
  switch (op) {
    case "c": if (CLASSES.includes(val)) { d.classLevel = val; d.level = val[0] === "P" ? "primary" : "secondary"; } break;
    case "s": { const s = SUBJECTS[d.level || "secondary"][+val]; if (s) d.subject = s; break; }
    case "m": d.term = val === "none" ? null : /^term-[123]$/.test(val) ? val : null; break;
    case "t": if (TYPE_LABEL[val]) d.type = val; break;
    case "r": await ack("Trying again…"); return advance(row);
    case "k": d.titleAsked = true; break;
    case "o":
      if (row.status !== "duplicate") return ack();
      await saveRow(row.id, { status: "pending" });
      row.status = "pending";
      row.bot_message_id = null; // the skipped notice stays; questions and result come as a new message
      await tg("editMessageText", { chat_id: row.chat_id, message_id: cb.message.message_id, text: "Uploading anyway…" });
      await ack();
      return advance(row);
    case "f":
      row.details = { title: d.title, fixing: true };
      await ack();
      return advance(row);
    case "p": case "u": {
      if (!row.resource_id) return ack("Not saved yet.");
      await rest(`resources?id=eq.${row.resource_id}`, { method: "PATCH", body: JSON.stringify({ is_published: op === "p", updated_at: new Date().toISOString() }) });
      await ack(op === "p" ? "Published" : "Moved back to drafts");
      return show(row, summary(row, op === "p"));
    }
    case "d":
      await ack();
      return show(row, { text: `Delete <b>${esc(autoTitle(d))}</b> from mwalimu.site? This cannot be undone.`, kb: [[{ text: "Yes, delete", callback_data: `x|${row.id}` }, { text: "Cancel", callback_data: `v|${row.id}` }]] });
    case "v": {
      if (!row.resource_id) { await ack(); return advance(row); }
      const [res] = await rest(`resources?id=eq.${row.resource_id}&select=is_published`);
      await ack();
      return show(row, summary(row, !!res?.is_published));
    }
    case "x": {
      if (row.resource_id) {
        const [res] = await rest(`resources?id=eq.${row.resource_id}&select=file_path`);
        if (res?.file_path) {
          await fetch(`${FILES_API}?path=${encodeURIComponent(res.file_path)}`, { method: "DELETE", headers: { "X-Files-Key": FILES_KEY() } });
          await fetch(`${SB_URL()}/storage/v1/object/${BUCKET}`, {
            method: "DELETE",
            headers: { apikey: SB_KEY(), Authorization: `Bearer ${SB_KEY()}`, "Content-Type": "application/json" },
            body: JSON.stringify({ prefixes: [res.file_path] }),
          });
        }
        await rest(`resources?id=eq.${row.resource_id}`, { method: "DELETE" });
      }
      await saveRow(row.id, { status: "deleted", resource_id: null, asking: null });
      await ack("Deleted");
      return tg("editMessageText", { chat_id: row.chat_id, message_id: row.bot_message_id, text: `🗑 Deleted: ${autoTitle(d)}` });
    }
    default: return ack();
  }
  await ack();
  await advance(row);
}

async function handleUpdate(u: any) {
  const msg = u.message || u.channel_post;
  const cb = u.callback_query;
  if (cb) {
    if (!(await isMember(cb.from?.id))) return tg("answerCallbackQuery", { callback_query_id: cb.id, text: "Not authorised." });
    return onCallback(cb);
  }
  if (!msg) return;
  if (msg.chat?.type === "channel") {
    if (!ALLOWED().has(String(msg.chat.id))) return; // only channels the administrator listed
  } else if (msg.chat?.type !== "private") {
    return; // groups are ignored
  } else if (!(await isMember(msg.from?.id))) {
    const m = (msg.text || "").match(/^\/start\s+([A-Za-z0-9]{6,32})$/);
    if (m && (await redeem(m[1], msg.from))) {
      return tg("sendMessage", { chat_id: msg.chat.id, parse_mode: "HTML", text: "🎉 Welcome! You now have access.\n\n" + HELP });
    }
    if (/^\/start/.test(msg.text || ""))
      await tg("sendMessage", { chat_id: msg.chat.id, text: m ? "This invite link has expired or was already used. Ask the mwalimu.site administrator for a new one." : "This bot is private. You need an invite link from the mwalimu.site administrator." });
    return;
  }
  if (msg.document) return onDocument(msg);
  if (msg.photo) return tg("sendMessage", { chat_id: msg.chat.id, text: "Please send the document as a file (PDF or Word), not as a photo." });
  if (msg.text && msg.chat?.type === "private") return onText(msg);
}

async function setup(): Promise<Response> {
  const me = await tg("getMe", {});
  if (!me.ok) return Response.json({ ok: false, error: "TELEGRAM_BOT_TOKEN missing or invalid" }, { status: 400 });
  const url = `${SB_URL()}/functions/v1/telegram-upload`;
  const hook = await tg("setWebhook", { url, secret_token: await webhookSecret(), allowed_updates: ["message", "channel_post", "callback_query"], max_connections: 5 });
  await tg("setMyCommands", { commands: [{ command: "drafts", description: "Drafts waiting to be published" }, { command: "invite", description: "Create an invite link (administrator)" }, { command: "users", description: "People with access (administrator)" }, { command: "help", description: "How to use this bot" }] });
  await tg("setMyDescription", { description: "Private upload bot for mwalimu.site. Forward documents here to publish them on the website." });
  return Response.json({ ok: hook.ok, bot: me.result.username, webhook: hook.description, allowed_ids: ALLOWED().size });
}

if (typeof Deno !== "undefined") {
  Deno.serve(async (req) => {
    const url = new URL(req.url);
    if (req.method !== "POST") return new Response("Not found", { status: 404 });
    if (url.searchParams.get("action") === "setup") {
      const auth = req.headers.get("authorization") || "";
      if (!SB_KEY() || auth !== `Bearer ${SB_KEY()}`) return new Response("Forbidden", { status: 403 });
      return setup();
    }
    if (!TOKEN() || req.headers.get("x-telegram-bot-api-secret-token") !== (await webhookSecret())) return new Response("Forbidden", { status: 403 });
    const update = await req.json().catch(() => null);
    if (!update) return new Response("ok");
    const job = handleUpdate(update).catch((e) => console.error("update failed", e?.message || e));
    // Reply to Telegram at once; finish the upload in the background.
    // @ts-ignore EdgeRuntime exists on Supabase
    if (typeof EdgeRuntime !== "undefined") EdgeRuntime.waitUntil(job); else await job;
    return new Response("ok");
  });
}

