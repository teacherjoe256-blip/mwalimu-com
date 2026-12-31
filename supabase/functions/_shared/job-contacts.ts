// Finds how to apply for a vacancy: the school's email, phone and WhatsApp numbers.
// Used by the Mwalimu Jobs Telegram bot (telegram-jobs) and the job importer
// (mwalimu-auto-education-jobs).

// Addresses that belong to the job boards themselves, never to the school.
const BOARD_DOMAINS = /(?:^|\.)(?:lafabsolutions?\.com|greatugandajobs\.com|africareers\.net|fuzu\.com|seriousteachers\.com|brightermonday\.co\.ug|schoolguide\.co\.ug|linkedin\.com|x\.com|twitter\.com|sentry\.io|example\.(?:com|org)|mwalimu\.site)$/i;

const EMAIL = /[a-z0-9][a-z0-9._%+-]*@(?:[a-z0-9-]+\.)+[a-z]{2,}/gi;

export function normalizeEmail(value: unknown): string | null {
  const m = String(value ?? "").trim().toLowerCase().match(/^[a-z0-9][a-z0-9._%+-]*@(?:[a-z0-9-]+\.)+[a-z]{2,}$/);
  if (!m || /\.(?:png|jpe?g|gif|webp|svg|css|js)$/.test(m[0])) return null;
  return BOARD_DOMAINS.test(m[0].split("@")[1]) ? null : m[0];
}

// Uganda numbers are written 0772…, 772…, 256772… or +256 772…; all become +256772….
export function normalizePhone(value: unknown): string | null {
  const raw = String(value ?? "").trim();
  const digits = raw.replace(/\D/g, "");
  if (/^(?:256|00256)0?[2347]\d{8}$/.test(digits)) return "+256" + digits.slice(-9);
  if (/^0[2347]\d{8}$/.test(digits)) return "+256" + digits.slice(1);
  if (/^7\d{8}$/.test(digits)) return "+256" + digits;
  if (raw.startsWith("+") && digits.length >= 10 && digits.length <= 15 && !digits.startsWith("256")) return "+" + digits;
  return null;
}

const unique = (list: (string | null)[]) => [...new Set(list.filter((x): x is string => !!x))];

export const emailsIn = (text: string) => unique((text.match(EMAIL) || []).map(normalizeEmail));

export function phonesIn(text: string): string[] {
  // Digits with single spaces, dots, dashes or brackets between them; "/" and "," separate numbers.
  const runs = text.match(/(?:\+|\b00)?\d(?:[ .\-()\u00a0\u2011\u2013]{0,2}\d){8,14}(?!\d)/g) || [];
  return unique(runs.flatMap((run) => {
    const one = normalizePhone(run);
    if (one) return [one];
    return (run.match(/(?<!\d)(?:\+?256|0)[ .-]?[2347]\d(?:[ .-]?\d){7}/g) || []).map(normalizePhone);
  }));
}

function decodeEntities(s: string) {
  return s.replace(/&#x([0-9a-f]+);/gi, (_, n) => String.fromCodePoint(parseInt(n, 16)))
    .replace(/&#(\d+);/g, (_, n) => String.fromCodePoint(Number(n)))
    .replace(/&quot;/gi, '"').replace(/&apos;/gi, "'").replace(/&nbsp;/gi, " ").replace(/&amp;/gi, "&");
}

// Cloudflare hides emails on some sites as hex: the first byte is the key for the rest.
function cfEmail(hex: string) {
  const key = parseInt(hex.slice(0, 2), 16);
  let out = "";
  for (let i = 2; i + 1 < hex.length; i += 2) out += String.fromCharCode(parseInt(hex.slice(i, i + 2), 16) ^ key);
  return out;
}

// The vacancy ends here; what follows is the job board's menus, adverts and other jobs.
const END = /\bAll Jobs \||\bQUICK ALERT SUBSCRIPTION|\bJob Info Job Category|\bApply Now Notification Board|Get DAILY Job Updates|Report This Job|\bRelated Jobs\b|\bSimilar Jobs\b(?! in Uganda)|\bOther Jobs\b|Search by job category|Post New Ads|Back to all Jobs|\bContact us\b|\bCookie|\bAll rights reserved/i;
const START = /\bJob application procedure\b|\bHow to apply\b|\bApplication (?:procedure|process|instructions)\b|\bTo apply\b|\bMode of application\b/gi;
const BOILERPLATE = [
  /^[\s:.\-]+/,
  /Interested in applying for this job\?\s*/gi,
  /Click here to submit your application now\s*\.?\s*/gi,
  /Please click on the above linked text to apply\s*\.?\s*/gi,
  /When you submit the form, the employer receives the application with the documents attached via email\s*\.?\s*/gi,
  /\bLogin to Apply\b\s*/gi,
];

// The vacancy's own text, without the job board's menus around it.
export function vacancyText(text: string): string {
  const from = text.search(/\bVacancy title\s*:/i);
  const body = from >= 0 ? text.slice(from) : text;
  const skip = Math.min(400, body.length); // a menu at the very top may contain an end word
  const end = body.slice(skip).search(END);
  return end >= 0 ? body.slice(0, skip + end) : body;
}

function applySection(text: string): string {
  let at = -1;
  for (const m of text.matchAll(START)) at = m.index! + m[0].length; // the last heading is the real section
  if (at < 0) return "";
  const rest = text.slice(at, at + 2000);
  const end = rest.search(END);
  return end >= 0 ? rest.slice(0, end) : rest;
}

export type Contacts = { contact_email: string | null; contact_phone: string | null; contact_whatsapp: string | null; how_to_apply: string | null };

export function hasContact(c: Partial<Contacts>) {
  return !!(c.contact_email || c.contact_phone || c.contact_whatsapp);
}

// html: the page; text: the same page with the tags removed.
export function contactsFromPage(html: string, text: string): Contacts {
  const emails: (string | null)[] = [], phones: (string | null)[] = [], whatsapp: (string | null)[] = [];
  const own = vacancyText(text);
  const section = applySection(text);

  // Great Uganda Jobs puts the school's address inside its "submit your application" link.
  for (const m of html.matchAll(/\[application-email\]=([^&"'\s<>]+)/gi)) {
    let v = m[1];
    try { v = decodeURIComponent(v); } catch { /* keep as written */ }
    emails.push(...emailsIn(v));
  }
  for (const m of html.matchAll(/href\s*=\s*["']mailto:([^"'?]+)/gi)) {
    const address = normalizeEmail(decodeEntities(m[1]));
    if (address && own.toLowerCase().includes(address)) emails.push(address);
  }
  if (section) for (const m of html.matchAll(/data-cfemail="([0-9a-f]{10,})"/gi)) emails.push(normalizeEmail(cfEmail(m[1])));
  emails.push(...emailsIn(own));

  // Phone numbers only from the "how to apply" part, so a job board's support line is never shown as the school's.
  phones.push(...phonesIn(section));
  whatsapp.push(...whatsappIn(section, unique(phones)));

  let how = section;
  for (const re of BOILERPLATE) how = how.replace(re, "");
  how = how.replace(/\s+/g, " ").trim();
  if (how.length > 1000) how = how.slice(0, 1000).replace(/\s+\S*$/, "") + "…";
  // A leftover such as a lone closing date is not an instruction.
  if (how.length < 30 || !/\b(?:send|submit|apply|application|email|e-mail|call|contact|deliver|drop|attach|address|forward|share|visit|cv)\b/i.test(how)) how = "";
  return {
    contact_email: unique(emails).slice(0, 3).join(", ") || null,
    contact_phone: unique(phones).slice(0, 4).join(", ") || null,
    contact_whatsapp: unique(whatsapp).slice(0, 2).join(", ") || null,
    how_to_apply: how || null,
  };
}

// Numbers the notice itself says are on WhatsApp: "WhatsApp" just before or just after the number.
export function whatsappIn(text: string, phones: string[]): string[] {
  const found: string[] = [];
  for (const m of text.matchAll(/wa\.me\/(\d{9,15})|whats\s?app|watsapp|whatsup/gi)) {
    if (m[1]) { const p = normalizePhone("+" + m[1]); if (p) found.push(p); continue; }
    const after = phonesIn(text.slice(m.index! + m[0].length, m.index! + m[0].length + 45));
    const before = phonesIn(text.slice(Math.max(0, m.index! - 25), m.index!));
    // "WhatsApp 0779…/ 0700…/ 0782…": every number in the list, but not "WhatsApp 0779… or call 0700…".
    const list = text.slice(m.index! + m[0].length).match(/^[^\d+]{0,30}\+?\d[\d -]{7,15}(?:\s*(?:\/|,|&|\bor\b|\band\b)\s*\+?\d[\d -]{7,15})+/i);
    const all = list ? phonesIn(list[0]) : [after[0] || before[before.length - 1]];
    found.push(...all.filter((p) => p && phones.includes(p)));
  }
  return unique(found);
}
