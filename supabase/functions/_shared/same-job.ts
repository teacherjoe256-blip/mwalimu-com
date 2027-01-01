// Is this vacancy already on the site? Two boards, or a flyer and a board, often carry the same job
// under different titles. When unsure the answer is no: showing a job twice is better than losing one.
import { fullSubject } from "./school-terms.ts";

export type Vacancy = { title: string | null; employer: string | null; location: string | null; school_level: string | null; deadline: string | null };

const plain = (s: string | null) => String(s || "").normalize("NFKD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/['’]/g, "").replace(/[^a-z0-9]+/g, " ").trim();
const school = (v: Vacancy) => plain(String(v.employer || "").split(" | ")[0]).replace(/\b(?:the|school|schools|ltd|limited|uganda)\b/g, " ").replace(/\s+/g, " ").trim();
const beforeSchool = (title: string | null) => String(title || "").split(/\s+(?:job\s+)?at\s+(?=[A-Z])/)[0];
const CAMPUS = /\b([A-Za-z]+(?: [A-Z][a-z]+)?)\s+(?:campus|branch)\b/i;

// What is taught: "Secondary Teacher – Biology & Chemistry – Jinja Campus" and "Biology and Chemistry Teacher" agree.
function topic(v: Vacancy): string {
  const role = beforeSchool(v.title).replace(CAMPUS, " ").replace(/;.*$/, " ").replace(/\b\d+\s+(?:teachers?|positions?|posts?)\b/gi, " ");
  const parts = role.split(/\s*(?:[\/,&()|–—:]|\s-\s|\band\b)\s*/i).flatMap((p) => plain(fullSubject(plain(p).replace(/\b(?:teachers?|teaching|job|vacancy|needed|wanted|urgently|primary|secondary|full time|part time)\b/g, " ").replace(/\s+/g, " ").trim())).split(" "));
  return [...new Set(parts.filter(Boolean))].sort().join(" ");
}
const places = (v: Vacancy) => new Set(plain(`${v.location || ""} ${beforeSchool(v.title).match(CAMPUS)?.[1] || ""}`).split(" ").filter((w) => w.length > 2 && !/^(?:uganda|campus|branch|district|road|town|city|central|region)$/.test(w)));

export function sameJob(a: Vacancy, b: Vacancy): boolean {
  if (!school(a) || school(a) !== school(b)) return false;
  if (!a.school_level || a.school_level !== b.school_level) return false;
  if (topic(a) !== topic(b)) return false;
  const pa = places(a), pb = places(b);
  if (pa.size && pb.size && ![...pa].some((w) => pb.has(w))) return false; // another campus
  if (a.deadline && b.deadline && Math.abs(Date.parse(a.deadline) - Date.parse(b.deadline)) > 30 * 86400000) return false; // a new round
  return true;
}
