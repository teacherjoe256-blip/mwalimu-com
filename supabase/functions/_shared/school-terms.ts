// Short forms used in Ugandan school adverts, and the three school levels. Shared by the jobs bot and
// the job importer.

const SHORT_FORMS: [RegExp, string][] = [
  [/^(?:sub(?:sidiary)?[ .-]*(?:mtcs?|maths?|mathematics))$/, "Subsidiary Mathematics"],
  [/^(?:sub(?:sidiary)?[ .-]*ict)$/, "Subsidiary ICT"],
  [/^(?:information (?:and|&) communications? technology)$/, "ICT"],
  [/^(?:mtcs?|mths?|maths?)$/, "Mathematics"], // MTC is Mathematics, never "Maths/Computer"
  [/^(?:eng)$/, "English"], [/^(?:sci|scie)$/, "Science"], [/^(?:s\.?s\.?t)$/, "Social Studies"],
  [/^(?:bio|biol)$/, "Biology"], [/^(?:chem|ch)$/, "Chemistry"], [/^(?:phy|phys)$/, "Physics"],
  [/^(?:geo|geog)$/, "Geography"], [/^(?:hist)$/, "History"], [/^(?:agr|agric)$/, "Agriculture"],
  [/^(?:ent|entrep|entre)$/, "Entrepreneurship"], [/^(?:econ|eco|econs)$/, "Economics"],
  [/^(?:g\.?p)$/, "General Paper"], [/^(?:lit|literature)$/, "Literature in English"],
  [/^(?:c\.?r\.?e)$/, "Christian Religious Education"], [/^(?:i\.?r\.?e)$/, "Islamic Religious Education"],
  [/^(?:r\.?e)$/, "Religious Education"], [/^(?:p\.?e)$/, "Physical Education"],
  [/^(?:comp|comp(?:uter)?\.? ?(?:studies|sci(?:ence)?)?)$/, "Computer Studies"],
  [/^(?:kis|kisw|swahili)$/, "Kiswahili"], [/^(?:lug)$/, "Luganda"], [/^(?:t\.?d)$/, "Technical Drawing"],
  [/^(?:cape)$/, "Creative Arts and Physical Education"], [/^(?:f ?(?:&|and|\/)? ?n)$/, "Food and Nutrition"],
];

export function fullSubject(name: string): string {
  const s = name.trim(), key = s.toLowerCase().replace(/\.$/, "");
  return SHORT_FORMS.find(([re]) => re.test(key))?.[1] || s;
}

// For the AI that sorts adverts.
export const SHORT_FORMS_HELP = "MTC, MTCs, Mtc or Math = Mathematics (one subject; it never includes Computer), Sub Math = Subsidiary Mathematics, " +
  "SST = Social Studies, CRE = Christian Religious Education, IRE = Islamic Religious Education, RE = Religious Education, Ent = Entrepreneurship, " +
  "Agric = Agriculture, GP = General Paper, Lit = Literature in English, Bio = Biology, Chem or Ch = Chemistry, Phy = Physics, Geo or Geog = Geography, " +
  "Hist = History, Econ = Economics, Eng = English, Sci = Science, Comp = Computer Studies, PE = Physical Education, Kisw = Kiswahili, Lug = Luganda, " +
  "ICT stays ICT, TD = Technical Drawing, CAPE = Creative Arts and Physical Education";

const NURSERY = /\b(?:pre[- ]?primary|pre[- ]?school|nursery|kindergarten|kinder|ecde?|early (?:childhood|years)|baby class|middle class|top class|day ?care)\b/i;
export const mentionsNursery = (s: string) => NURSERY.test(s);
export const withoutPrePrimary = (s: string) => s.replace(/\bpre[- ]?primary\b/gi, "nursery"); // so it isn't taken for primary
