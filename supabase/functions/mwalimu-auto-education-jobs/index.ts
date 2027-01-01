// mwalimu-auto-education-jobs: finds teaching vacancies on public job boards and publishes them on
// mwalimu.site/jobs, with the school's email, phone and application instructions when the notice
// gives them. Runs every 12 hours (cron job "mwalimu-auto-education-jobs").
import { createClient } from "npm:@supabase/supabase-js@2";
import { contactsFromPage, hasContact, vacancyText } from "../_shared/job-contacts.ts";
import { fullSubject, mentionsNursery, withoutPrePrimary } from "../_shared/school-terms.ts";
import { sameJob, type Vacancy } from "../_shared/same-job.ts";

const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type, x-mwalimu-cron-secret",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const SOURCES = [
  {
    name: "Great Uganda Jobs — Education / Academic / Teaching",
    url: "https://www.greatugandajobs.com/search-job/newest-jobs/category-education-academic-teaching-jobs-in-uganda-19",
    matches: (url: URL) => url.hostname.endsWith("greatugandajobs.com") && /\/(?:employers|jobs|search-job)\/job-detail\/job-/i.test(url.pathname),
  },
  {
    name: "Fuzu — Teaching and Training",
    url: "https://www.fuzu.com/uganda/job/teaching-training",
    matches: (url: URL) => url.hostname.endsWith("fuzu.com") && url.pathname.startsWith("/job/"),
  },
  {
    name: "SchoolGuide Uganda — Teaching and School Jobs",
    url: "https://schoolguide.co.ug/jobs",
    matches: (url: URL) => url.hostname === "schoolguide.co.ug" && /\/job\/[a-z0-9-]+/i.test(url.pathname),
  },
  {
    name: "SeriousTeachers — Uganda teaching vacancies",
    url: "https://www.seriousteachers.com/jobs/0/158/teaching-job-offers-from-uganda",
    matches: (url: URL) => url.hostname.endsWith("seriousteachers.com") && /\/job_details\/[0-9]+\//i.test(url.pathname),
  },
  {
    name: "Uganda Rural Fund — direct school recruitment",
    url: "https://www.ugandaruralfund.org/volunteer/job-opportunities/",
    matches: (url: URL) => url.hostname === "ugandaruralfund.org" && /job-opportunities/i.test(url.pathname),
  },

  {
    name: "AfriCareers — Uganda Teaching Jobs",
    url: "https://www.africareers.net/categories/teaching-jobs",
    matches: (url: URL) => url.hostname.endsWith("africareers.net") && url.pathname.startsWith("/jobs/"),
  },
  {
    name: "BrighterMonday Uganda — Education",
    url: "https://www.brightermonday.co.ug/jobs/education",
    matches: (url: URL) => url.hostname === "www.brightermonday.co.ug" && url.pathname.startsWith("/listings/"),
  },
  {
    name: "LinkedIn — Public Uganda Teacher Job Listings",
    url: "https://www.linkedin.com/jobs/search/?keywords=teacher&location=Uganda",
    matches: (url: URL) => url.hostname.endsWith("linkedin.com") && url.pathname.startsWith("/jobs/view/"),
  },
  {
    name: "X — Public Uganda Teaching Vacancy Posts",
    url: "https://x.com/search?q=teacher%20vacancy%20Uganda%20(school%20OR%20primary%20OR%20secondary)&src=typed_query&f=live",
    matches: (url: URL) => url.hostname === "x.com" && url.pathname.includes("/status/"),
  },
  {
    name: "7Hills International School — Careers",
    url: "https://7hillskampala.com/careers/",
    matches: (url: URL) => url.hostname === "7hillskampala.com" && (url.pathname.includes("teaching-opportunities") || url.pathname.includes("ict-and-mathematics-teaching-opportunities")),
  },
];

const MAX_PER_RUN = 30;
// Supabase stops a function after 150 seconds. New vacancies are handled first, then re-checks
// (longest-unchecked first) until this much time has passed; the next run carries on from there.
const TIME_BUDGET_MS = 105_000;
const PARALLEL = 6;
const TEACHER_ROLE = /\b(teacher|teaching|class teacher|subject teacher|primary teacher|secondary teacher)\b/i;
const NON_TEACHER_ROLE = /\b(lecturer|professor|headteacher|head teacher|principal|deputy head|school administrator|school manager|education officer|trainer|training officer|curriculum officer|librarian|counsellor|counselor|research fellow|teaching assistant|teacher coach|coach)\b/i;
const LEVEL_PRIMARY = /\b(primary|lower primary|upper primary|p[1-7]|year [1-7])\b/i;
const LEVEL_SECONDARY = /\b(secondary|high school|seed school|[oa][- ]?levels?|s[1-6])\b/i;
const SUBJECTS = ["Agriculture","Art","Biology","Business Studies","Chemistry","Computer Studies","CRE","Economics","English","Entrepreneurship","Fine Art","French","Geography","History","ICT","IRE","Kiswahili","Literature","Mathematics","Physics","Physical Education","Religious Education","Science","Social Studies","SST","MTC","Maths"];
const EXPIRED = /could not find any matching results|this job has expired|vacancy is closed|applications? (are )?closed|no longer accepting applications|position has been filled|job is no longer available|\bexpired\b|\bclosed\s+(?:on\s+)?(?:\d{1,2}|jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)/i;

function json(data: unknown, status = 200) {
  return new Response(JSON.stringify(data), {
    status,
    headers: { ...CORS, "Content-Type": "application/json" },
  });
}

function cleanHtml(input: string) {
  return input
    .replace(/<script[\s\S]*?<\/script>/gi, " ")
    .replace(/<style[\s\S]*?<\/style>/gi, " ")
    .replace(/<[^>]+>/g, " ")
    .replace(/&nbsp;|&#160;/gi, " ")
    .replace(/&amp;/gi, "&")
    .replace(/&quot;/gi, '"')
    .replace(/&#39;|&apos;/gi, "'")
    .replace(/&lt;/gi, "<")
    .replace(/&gt;/gi, ">")
    .replace(/&#(\d+);/g, (_, n) => String.fromCodePoint(Number(n)))
    .replace(/\s+/g, " ")
    .trim();
}

// The link ends at the same kind of quote it started with, so an apostrophe inside it
// ("…-St-Joseph's-Secondary-School-…") no longer cuts it short.
const ANCHOR = /<a\b[^>]*?href\s*=\s*(?:"([^"]+)"|'([^']+)')[^>]*>([\s\S]*?)<\/a>/.source;
const hrefOf = (m: RegExpExecArray) => (m[1] ?? m[2]).replace(/&amp;/gi, "&").replace(/&#0?39;|&apos;/gi, "'");

async function inParallel<T>(items: T[], work: (item: T) => Promise<void>, keepGoing: () => boolean) {
  let next = 0;
  await Promise.all(Array.from({ length: PARALLEL }, async () => {
    while (next < items.length && keepGoing()) await work(items[next++]);
  }));
}

function canonical(raw: string, base: string): string | null {
  try {
    const u = new URL(raw, base);
    if (u.protocol !== "https:") return null;
    u.hash = "";
    u.hostname = u.hostname.toLowerCase().replace(/^www\./, "");
    u.search = "";
    return u.toString();
  } catch {
    return null;
  }
}

function parseDateValue(value: string): string | null {
  const cleaned = value.replace(/(\d+)(st|nd|rd|th)/gi, "$1").replace(/[.,]/g, " ").replace(/\s+/g, " ").trim();
  const parsed = new Date(cleaned);
  return Number.isNaN(parsed.getTime()) ? null : parsed.toISOString().slice(0, 10);
}

function extractDate(text: string): string | null {
  const labels = ["Deadline of this Job", "Application Deadline", "Closing Date", "Apply by", "Deadline", "validThrough", "valid_through"];
  const datePattern = /(20\d{2}-\d{2}-\d{2}(?:T[0-9:.+\-Z]+)?|(?:Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday)?\s*,?\s*[A-Za-z]{3,9}\s+\d{1,2},?\s+20\d{2}|\d{1,2}(?:st|nd|rd|th)?\s+[A-Za-z]{3,9}\s+20\d{2})/i;
  for (const label of labels) {
    const index = text.toLowerCase().indexOf(label.toLowerCase());
    if (index < 0) continue;
    const after = text.slice(index + label.length, index + label.length + 220);
    const match = after.match(datePattern);
    if (match?.[1]) {
      const parsed = parseDateValue(match[1]);
      if (parsed) return parsed;
    }
  }
  return null;
}

function extractCandidates(html: string, source: typeof SOURCES[number]) {
  const found: Array<{ url: string; title: string; context: string }> = [];
  const anchors = new RegExp(ANCHOR, "gi");
  let match: RegExpExecArray | null;
  while ((match = anchors.exec(html)) !== null) {
    const urlText = canonical(hrefOf(match), source.url);
    const title = cleanHtml(match[3]);
    if (!urlText || !title || !TEACHER_ROLE.test(title)) continue;
    const parsed = new URL(urlText);
    if (!source.matches(parsed)) continue;
    const start = Math.max(0, match.index - 700);
    const end = Math.min(html.length, anchors.lastIndex + 1400);
    found.push({ url: urlText, title: title.slice(0, 180), context: cleanHtml(html.slice(start, end)) });
  }
  return found;
}

async function fetchPage(url: string) {
  const response = await fetch(url, {
    redirect: "follow",
    headers: {
      "User-Agent": "Mozilla/5.0 (compatible; MwalimuJobsBot/1.2; +https://mwalimu.site)",
      "Accept": "text/html,application/xhtml+xml",
    },
    signal: AbortSignal.timeout(15000),
  });
  if (!response.ok && response.status !== 404 && response.status !== 410) {
    throw new Error("HTTP " + response.status + " for " + url);
  }
  const type = response.headers.get("content-type") || "";
  if (response.ok && type && !/text\/html|application\/xhtml|text\/plain/i.test(type)) {
    throw new Error("Unsupported content type: " + type);
  }
  return { html: response.ok ? await response.text() : "", finalUrl: response.url, status: response.status };
}

function employerFrom(title: string, context: string) {
  const fromTitle = title.match(/\bjob at\s+(.+)$/i)?.[1]?.trim()
    || title.match(/\bat\s+(.+?)(?:\s*\|\s*(?:Fuzu|SchoolGuide))?$/i)?.[1]?.trim();
  if (fromTitle) return fromTitle.slice(0, 180);
  const fromContext = context.match(/(?:Jobs at|Employer|Company)\s*[:\-]\s*([^|.\n]{2,100})/i)?.[1]?.trim();
  return fromContext ? fromContext.slice(0, 180) : null;
}

function extractApplicationUrl(html: string, base: string) {
  const anchors = new RegExp(ANCHOR, "gi");
  let match: RegExpExecArray | null;
  while ((match = anchors.exec(html)) !== null) {
    const label = cleanHtml(match[3]).toLowerCase();
    if (!/(apply now|submit your application|submit application|apply for this job|application form|view & apply)/i.test(label)) continue;
    let url: string;
    try {
      const parsedUrl = new URL(hrefOf(match), base);
      if (parsedUrl.protocol !== "https:") continue;
      url = parsedUrl.toString();
    } catch { continue; }
    if (/\/(?:login|sign-in|onboarding)(?:\/|$)/i.test(new URL(url).pathname)) continue;
    return url;
  }
  return base;
}

function schoolLevelFrom(title: string, text: string): string | null {
  title = withoutPrePrimary(title); text = withoutPrePrimary(text);
  // The job itself comes before the school's name: "Nursery Teacher job at X Nursery and Primary School".
  const role = title.split(/\s+(?:job\s+)?at\s+/i)[0];
  if (mentionsNursery(role) && !LEVEL_PRIMARY.test(role) && !LEVEL_SECONDARY.test(role)) return "Nursery";
  // Prefer explicit level in the vacancy title; do not infer from unrelated footer/site text.
  if (/\b(primary|lower primary|upper primary|p[1-7])\b/i.test(title)) return "Primary";
  if (/\b(secondary|high school|[oa][- ]?levels?|s[1-6])\b/i.test(title)) return "Secondary";
  if (mentionsNursery(title)) return "Nursery";
  const head = text.slice(0, 4200);
  const primary = /\b(primary school|primary section|primary department|primary teacher|primary level)\b/i.test(head);
  const secondary = /\b(secondary school|secondary section|secondary department|secondary teacher|secondary level)\b/i.test(head);
  if (primary && !secondary) return "Primary";
  if (secondary && !primary) return "Secondary";
  if (!primary && !secondary && /\b(nursery|kindergarten|early years|early childhood) (school|section|department|teacher|level)\b/i.test(head)) return "Nursery";
  return null;
}
function subjectsFrom(title: string, text: string): string | null {
  const combined = " " + (title + " " + text.slice(0, 10000)).toLowerCase().replace(/[^a-z0-9]+/g, " ").trim() + " ";
  // Match whole subject names, not substrings (e.g. "Art" must not match "part").
  const found = SUBJECTS.filter(subject => {
    const term = " " + subject.toLowerCase().replace(/[^a-z0-9]+/g, " ").trim() + " ";
    return combined.includes(term);
  });
  const unique = [...new Set(found.map(fullSubject))];
  return unique.length ? unique.slice(0, 8).join(", ") : null;
}
function qualifiesLevel(level: string | null): boolean { return level === "Nursery" || level === "Primary" || level === "Secondary"; }

function qualificationsFrom(text: string) {
  const match = text.match(/(?:Minimum Qualifications|Qualifications|Requirements|Education and Experience|Person Specification)\s*[:\-]?\s*([\s\S]{0,1400})/i);
  return match?.[1]?.slice(0, 1200).trim() || null;
}

function postedDateFrom(text: string) {
  const raw = text.match(/Posted\s*:\s*([A-Za-z0-9, ]{5,35})/i)?.[1]?.trim();
  if (!raw) return null;
  const date = new Date(raw);
  return Number.isNaN(date.getTime()) ? null : date.toISOString();
}

async function fingerprint(value: string) {
  const bytes = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(value.toLowerCase().replace(/\s+/g, " ").trim()));
  return Array.from(new Uint8Array(bytes)).map((b) => b.toString(16).padStart(2, "0")).join("");
}

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") return new Response("ok", { headers: CORS });
  if (request.method !== "POST") return json({ error: "Use POST." }, 405);

  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const rawSecrets = Deno.env.get("SUPABASE_SECRET_KEYS") || "{}";
  let fallback = "";
  try { fallback = JSON.parse(rawSecrets).default || ""; } catch { /* ignore */ }
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") || fallback;
  if (!supabaseUrl || !serviceKey) return json({ error: "Missing server-side Supabase configuration." }, 503);

  const db = createClient(supabaseUrl, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const suppliedSecret = request.headers.get("x-mwalimu-cron-secret") || "";
  const secretResult = await db.rpc("get_mwalimu_auto_jobs_cron_secret");
  if (secretResult.error || !secretResult.data || suppliedSecret.length < 32 || suppliedSecret !== secretResult.data) {
    return json({ error: "Unauthorized." }, 401);
  }

  const input = await request.json().catch(() => ({}));
  const dryRun = input.dry_run === true;
  const runStart = new Date();
  const withinBudget = () => Date.now() - runStart.getTime() < TIME_BUDGET_MS;
  const runInsert = await db.from("mwalimu_auto_jobs_runs")
    .insert({ status: "running", sources_checked: SOURCES.length })
    .select("id").single();
  if (runInsert.error || !runInsert.data) return json({ error: "Could not start job run.", detail: runInsert.error?.message }, 500);
  const runId = runInsert.data.id;

  let discovered = 0;
  let published = 0;
  let rejected = 0;
  const notes: string[] = [];
  const preview: Array<Record<string, unknown>> = [];

  try {
    const unique = new Map<string, { url: string; title: string; context: string; sourceName: string }>();
    await Promise.all(SOURCES.map(async (source) => {
      try {
        const page = await fetchPage(source.url);
        if (page.status !== 200) throw new Error("Listing returned HTTP " + page.status);
        const candidates = extractCandidates(page.html, source);
        for (const candidate of candidates) {
          if (!unique.has(candidate.url)) unique.set(candidate.url, { ...candidate, sourceName: source.name });
        }
      } catch (error) {
        notes.push(source.name + ": " + String(error).slice(0, 300));
      }
    }));

    const candidates = [...unique.values()];
    discovered = candidates.length;

    const priorResult = await db.from("mwalimu_auto_jobs_log")
      .select("id, source_url, content_fingerprint, published_content_id").limit(5000);
    if (priorResult.error) throw priorResult.error;
    const priorRows = priorResult.data || [];
    const priorByUrl = new Map(priorRows.map((row: any) => [row.source_url, row]));
    const fingerprints = new Set(priorRows.map((row: any) => row.content_fingerprint));

    const manualResult = await db.from("mwalimu_site_content")
      .select("title, employer")
      .eq("content_type", "job")
      .eq("is_auto_imported", false)
      .limit(5000);
    if (manualResult.error) throw manualResult.error;
    for (const manual of manualResult.data || []) {
      fingerprints.add(await fingerprint((manual as any).title + "|" + ((manual as any).employer || "")));
    }
    // Jobs on the site now, and ones an administrator hid that are still open: neither is added again.
    const listedResult = await db.from("mwalimu_site_content")
      .select("id,title,employer,location,school_level,deadline,is_published,admin_hidden,is_auto_imported")
      .eq("content_type", "job")
      .or("is_published.eq.true,deadline.gte." + runStart.toISOString().slice(0, 10))
      .limit(5000);
    if (listedResult.error) throw listedResult.error;
    type Listed = Vacancy & { id: Promise<string | null>; mayFill: boolean };
    const listed: Listed[] = (listedResult.data || []).filter((x: any) => x.is_published || x.admin_hidden)
      .map((x: any) => ({ ...x, id: Promise.resolve(x.id), mayFill: x.is_auto_imported && x.is_published }));
    let duplicates = 0;
    const processed = new Set<string>();
    let skippedInvalidUrl = 0;
    let skippedDuplicateUrl = 0;
    let skippedPreviouslySeen = 0;

    const seenIds: string[] = [];
    const fresh: Array<{ candidate: typeof candidates[number]; sourceUrl: string }> = [];
    for (const candidate of candidates) {
      const sourceUrl = canonical(candidate.url, candidate.url);
      if (!sourceUrl) { skippedInvalidUrl++; continue; }
      if (processed.has(sourceUrl)) { skippedDuplicateUrl++; continue; }
      processed.add(sourceUrl);

      const prior = priorByUrl.get(sourceUrl) as any;
      if (prior) {
        skippedPreviouslySeen++;
        seenIds.push(prior.id);
        continue;
      }
      fresh.push({ candidate, sourceUrl });
    }
    if (!dryRun && seenIds.length) {
      const seen = await db.from("mwalimu_auto_jobs_log").update({ last_seen_at: new Date().toISOString() }).in("id", seenIds);
      if (seen.error) notes.push("Could not mark listings as seen: " + seen.error.message);
    }

    await inParallel(fresh, async ({ candidate, sourceUrl }) => {
      try {
        const detail = await fetchPage(sourceUrl);
        if (detail.status !== 200) { rejected++; return; }
        const detailText = cleanHtml(detail.html);
        const titleTag = cleanHtml(detail.html.match(/<title[^>]*>([\s\S]*?)<\/title>/i)?.[1] || "");
        const title = (candidate.title || titleTag).replace(/\s+/g, " ").slice(0, 180);
        const schoolLevel = schoolLevelFrom(title, detailText);
        if (!TEACHER_ROLE.test(title) || NON_TEACHER_ROLE.test(title) || !qualifiesLevel(schoolLevel) || detailText.length < 180 || EXPIRED.test(detailText.slice(0, 7000))) {
          rejected++;
          return;
        }

        const employer = employerFrom(titleTag, detailText) || employerFrom(title, candidate.context);
        const deadline = extractDate(detailText) || extractDate(detail.html);
        const applicationUrl = extractApplicationUrl(detail.html, sourceUrl);
        if (deadline && new Date(deadline + "T23:59:59Z").getTime() < runStart.getTime()) {
          rejected++;
          return;
        }

        const cityCountry = detailText.match(/\b(Kampala|Wakiso|Entebbe|Jinja|Mbarara|Gulu|Arua|Mbale|Fort Portal|Masaka|Hoima|Lira|Soroti|Kabale|Mityana|Mukono|Kiryandongo)\s*[•,]\s*Uganda\b/i)?.[1];
        const location = (
          cityCountry ||
          detailText.match(/(?:Duty Station|Work Location|Location)\s*[:\-]\s*([^|.\n]{2,100})/i)?.[1] ||
          ""
        ).trim().slice(0, 180) || null;

        const typeMatch = detailText.match(/\b(FULL[_ -]?TIME|PART[_ -]?TIME)\b/i)
          || detailText.match(/Employment Type\s*[:\-]\s*(Full[- ]time|Part[- ]time)/i);
        const employmentType = typeMatch?.[1]?.replace(/_/g, "-").toLowerCase().replace(/\b\w/g, (c) => c.toUpperCase()) || null;
        const qualifications = qualificationsFrom(detailText);
        const postedAt = postedDateFrom(candidate.context);
        const hash = await fingerprint(title + "|" + (employer || ""));

        if (fingerprints.has(hash)) {
          rejected++;
          return;
        }
        fingerprints.add(hash);

        const subjects = subjectsFrom(title, vacancyText(detailText));
        const contacts = contactsFromPage(detail.html, detailText);
        const vacancy: Vacancy = { title, employer, location, school_level: schoolLevel, deadline };
        const twin = listed.find((x) => sameJob(x, vacancy));
        if (twin) {
          duplicates++;
          rejected++;
          // One board often has the contacts another hides: add them to an imported job that lacks them.
          const id = twin.mayFill && !dryRun ? await twin.id : null;
          if (id) {
            for (const [key, value] of Object.entries(contacts)) {
              if (value) await db.from("mwalimu_site_content").update({ [key]: value, updated_at: new Date().toISOString() }).eq("id", id).is(key, null);
            }
          }
          return;
        }
        // Claimed now, so the same job from two boards is saved once.
        let saved: (id: string | null) => void = () => {};
        listed.push({ ...vacancy, id: new Promise((ok) => { saved = ok; }), mayFill: true });
        let savedId: string | null = null, insertedId: string | null = null;
        try {
        const summary = [schoolLevel + " teacher", subjects ? "Subjects: " + subjects : null, location, deadline ? "Deadline: " + deadline : "Check original notice for deadline"]
          .filter(Boolean).join(" · ").slice(0, 280);
        const body = [
          qualifications ? "Qualifications and requirements: " + qualifications : "Review the original vacancy notice for the full qualifications and requirements.",
          "",
          deadline ? "Application deadline: " + deadline : "Application deadline: Not stated in the listing. Check the original notice.",
          "Source: " + candidate.sourceName,
          "Original vacancy notice: " + sourceUrl,
          hasContact(contacts) ? "" : "Please confirm the vacancy is still open and check all application instructions with the employer before applying.",
        ].join("\n");

        preview.push({ title, school_level: schoolLevel, subjects, employer, location, deadline, employment_type: employmentType, qualifications, application_url: applicationUrl, ...contacts, source: candidate.sourceName, url: sourceUrl });

        if (!dryRun) {
          const insert = await db.from("mwalimu_site_content").insert({
            content_type: "job",
            title,
            summary,
            body,
            link_url: sourceUrl,
            employer,
            location,
            deadline,
            employment_type: employmentType,
            school_level: schoolLevel,
            subjects,
            roles: null,
            qualifications,
            application_url: applicationUrl,
            ...contacts,
            source_url: sourceUrl,
            source_name: candidate.sourceName,
            posted_at: postedAt,
            last_checked_at: new Date().toISOString(),
            is_auto_imported: true,
            sort_order: 0,
            is_published: true,
          }).select("id").single();

          if (insert.error || !insert.data) {
            rejected++;
            notes.push("Could not save " + title + ": " + (insert.error?.message || "unknown error"));
            return;
          }

          const logInsert = await db.from("mwalimu_auto_jobs_log").insert({
            source_url: sourceUrl,
            source_name: candidate.sourceName,
            content_fingerprint: hash,
            published_content_id: insert.data.id,
            status: "published",
            last_seen_at: new Date().toISOString(),
            last_verified_at: new Date().toISOString(),
          });

          if (logInsert.error) {
            await db.from("mwalimu_site_content").delete().eq("id", insert.data.id);
            rejected++;
            notes.push("Could not track " + title + ": " + logInsert.error.message);
            return;
          }
          insertedId = insert.data.id;
        }

        published++;
        savedId = insertedId;
        } finally { saved(savedId); }
      } catch (error) {
        rejected++;
        notes.push("Skipped " + candidate.title + ": " + String(error).slice(0, 240));
      }
    }, () => withinBudget() && preview.length < MAX_PER_RUN);


    // Re-check vacancies already on the site, and unpublished ones whose deadline has not passed.
    // A temporary source/network error never removes a live listing; only a confirmed
    // closed/expired page or a missing posting is unpublished.
    let rechecked = 0, recheckTotal = 0;
    if (!dryRun) {
      const today = new Date().toISOString().slice(0, 10);
      const current = await db.from("mwalimu_site_content")
        .select("id,admin_hidden,title,school_level,contact_email,contact_phone,contact_whatsapp,how_to_apply")
        .eq("content_type", "job").eq("is_auto_imported", true)
        .or("is_published.eq.true,deadline.gte." + today)
        .lt("last_checked_at", new Date(runStart.getTime() - 3600_000).toISOString())
        .order("last_checked_at", { ascending: true }).limit(500);
      if (current.error) throw current.error;
      const priorById = new Map(priorRows.filter((row: any) => row.published_content_id).map((row: any) => [row.published_content_id, row]));
      const due = (current.data || []).filter((row: any) => priorById.has(row.id));
      recheckTotal = due.length;
      await inParallel(due as any[], async (content) => {
        const prior = priorById.get(content.id) as any;
        try {
          const checked = await fetchPage(prior.source_url);
          const pageText = cleanHtml(checked.html);
          const deadline = checked.status === 200 ? extractDate(pageText) : null;
          const deadlinePassed = !!deadline && new Date(deadline + "T23:59:59Z").getTime() < Date.now();
          const closed = checked.status === 404 || checked.status === 410 || EXPIRED.test(pageText) || deadlinePassed;
          const currentTitle = String(content.title || "");
          // A level already on record stands: a page that words it differently is no reason to take a job down.
          const level = schoolLevelFrom(currentTitle, pageText) || content.school_level || null;
          const stillLooksLikeJob = checked.status === 200 && pageText.length > 180 && TEACHER_ROLE.test(currentTitle + " " + pageText) && !NON_TEACHER_ROLE.test(currentTitle) && qualifiesLevel(level);
          const now = new Date().toISOString();
          const patch: Record<string, unknown> = { last_checked_at: now, updated_at: now };
          let logStatus: string;

          if (content.admin_hidden === true) {
            logStatus = closed ? "expired" : "seen";
          } else if (closed || !stillLooksLikeJob) {
            patch.is_published = false;
            logStatus = closed ? "expired" : "rejected";
          } else {
            logStatus = "published";
            patch.is_published = true;
            patch.application_url = prior.source_url;
            patch.school_level = level;
            if (deadline) patch.deadline = deadline;
            const subjects = subjectsFrom(currentTitle, vacancyText(pageText));
            if (subjects) patch.subjects = subjects;
            // Fill in contacts that are missing; never overwrite what is already there.
            for (const [key, value] of Object.entries(contactsFromPage(checked.html, pageText))) {
              if (value && !content[key]) patch[key] = value;
            }
          }
          const saved = await db.from("mwalimu_site_content").update(patch).eq("id", content.id).eq("is_auto_imported", true);
          if (saved.error) throw saved.error;
          await db.from("mwalimu_auto_jobs_log")
            .update({ status: logStatus, last_seen_at: now, last_verified_at: now })
            .eq("id", prior.id);
          rechecked++;
        } catch (error) {
          notes.push("Could not re-check " + prior.source_url + ": " + String((error as any)?.message || error).slice(0, 180));
          await db.from("mwalimu_auto_jobs_log").update({ status: "failed" }).eq("id", prior.id);
        }
      }, withinBudget);
    }

    if (!dryRun) {
      const today = new Date().toISOString().slice(0, 10);
      const expired = await db.from("mwalimu_site_content")
        .update({ is_published: false, last_checked_at: new Date().toISOString(), updated_at: new Date().toISOString() })
        .eq("content_type", "job")
        .eq("is_auto_imported", true)
        .lt("deadline", today)
        .eq("is_published", true);
      if (expired.error) notes.push("Could not unpublish expired vacancies: " + expired.error.message);
    }

    notes.push("Diagnostics: invalid URLs=" + skippedInvalidUrl + "; duplicate URLs=" + skippedDuplicateUrl + "; same job already listed=" + duplicates + "; already tracked URLs=" + skippedPreviouslySeen + "; previews prepared=" + preview.length + "; re-checked=" + rechecked + " of " + recheckTotal + "; seconds=" + Math.round((Date.now() - runStart.getTime()) / 1000));
    const status = dryRun ? "completed" : (published > 0 ? "completed" : "no_updates");
    await db.from("mwalimu_auto_jobs_runs").update({
      status,
      finished_at: new Date().toISOString(),
      discovered_count: discovered,
      published_count: dryRun ? 0 : published,
      rejected_count: rejected,
      details: notes.concat([dryRun ? "Dry run only; no vacancies were published." : "Only auto-imported records were changed; manual entries were left untouched."]).join("\n").slice(0, 5000),
    }).eq("id", runId);

    return json({
      success: true,
      dry_run: dryRun,
      run_id: runId,
      sources: SOURCES.map((source) => source.name),
      discovered,
      preview: dryRun ? preview : undefined,
      published: dryRun ? 0 : published,
      rejected,
      notes,
    });
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    await db.from("mwalimu_auto_jobs_runs").update({
      status: "failed",
      finished_at: new Date().toISOString(),
      discovered_count: discovered,
      published_count: 0,
      rejected_count: rejected,
      error_message: message.slice(0, 2000),
      details: notes.join("\n").slice(0, 3000),
    }).eq("id", runId);
    return json({ success: false, run_id: runId, error: message }, 500);
  }
});