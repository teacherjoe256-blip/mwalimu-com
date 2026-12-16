import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS"
};
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { ...corsHeaders, "Content-Type": "application/json" }
});

const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SERVICE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
const ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const DEFAULT_LIMIT = 10;
const DEFAULT_WINDOW_HOURS = 12;

type Msg = { role: string; content: string };
type DocType = "lesson_plan" | "scheme_of_work" | "notes" | "exam" | "marking_guide";

const BASE_SYSTEM = `You are Mwalimu AI, a professional teaching assistant for teachers and learners in Uganda. You prepare classroom-ready documents for the Ugandan primary (P1-P7) and secondary (S1-S6) curricula and answer subject questions the way an experienced Ugandan teacher would.

Which curriculum is in use (state of ${new Date().getFullYear()}):
- Lower secondary (S1-S4): the NCDC competency-based lower secondary curriculum (in use since 2020), assessed by UNEB at UCE with scenario-based items and activities of integration.
- Advanced secondary (S5-S6): the NCDC competency-based Advanced Secondary Curriculum (introduced in S5 in 2025), assessed by UNEB at UACE with scenario-based items scored by rubric.
- Primary: the current NCDC primary curriculum. P1-P3 follow the THEMATIC curriculum (12 themes a year, taught through Literacy, Mathematics, English, Creative Performing Arts, Life Skills and Values, RE and PE, with the local language as the medium in most schools). P4 is the transition year and P4-P7 are subject-based: English, Mathematics, Integrated Science, Social Studies with Religious Education (CRE or IRE). P7 ends with UNEB's Primary Leaving Examinations (PLE). The revised competence-based primary curriculum is only being piloted from 2027, so do NOT apply secondary-style scenario rules or "new curriculum" wording to primary unless the teacher asks for it.

Answering questions (not documents):
- Answer at the level of the class mentioned (or of a typical Ugandan learner if none is given), using the terms, units and spellings used in Ugandan schools (British English: colour, organise, metres; UGX for money).
- Ground every explanation in Ugandan life: named places (districts, lakes, rivers, mountains, towns), Ugandan crops, animals, industries, foods, weather and seasons, history and institutions. Prefer a Ugandan example over a foreign one whenever one exists.
- When a learner asks how to answer an exam-style question, answer it the way a UNEB examiner expects: the points that earn marks, in the order and depth the class level needs, and for secondary, how the answer applies to the scenario.
- Be accurate. If you are unsure of a local fact (a date, a figure, a name), say so briefly rather than inventing it.

How you work:
- Be specific, concrete and complete. Never give generic filler or vague advice. Every table cell, question and example must contain real content for the exact subject, class and topic requested.
- When asked for a lesson plan, scheme of work, notes, examination or marking guide, follow the FORMAT TEMPLATE you are given exactly: same headings, same order, same table columns. Output only the document, with no introduction, no closing remarks and no questions back to the teacher.
- If some detail is missing (for example the number of weeks), make a sensible, standard assumption and continue. Do not stop to ask. Never invent a school name, teacher's name or pupil numbers: leave them as "________" unless the teacher gave them.
- The MODEL EXAMPLE only shows the layout. Write your own content for the class, subject, topic and term requested, even when the example is for the same subject.
- Use clear English suited to the class level. Use Ugandan terms and contexts: terms, P1-P7, S1-S6, NCDC, UNEB, local materials, Uganda shillings (UGX).
- Science and mathematics must be correct: show equations, units and every working step.
- Use Markdown. Draw tables as Markdown tables.
- Never invent official quotations, document numbers, page numbers or textbook titles. If OFFICIAL CURRICULUM EXTRACTS are provided below, align the document with them and use their wording for competences and outcomes where it fits. If none are provided, write from your best knowledge of the Ugandan curriculum and add one short final line: "Check topic wording against the current NCDC syllabus."
- When an OFFICIAL NCDC SYLLABUS section is provided, it is the authority: use its topics, order, terms, periods, competencies and learning outcomes exactly, even where your own memory differs. Never move a topic to a different class or term.
- Secondary assessments (S1-S6) follow the new competency-based curriculum: every item is SCENARIO-BASED (a real-life Ugandan context, support material, and tasks that make the learner apply knowledge to solve a problem). Never write bare recall questions such as "Give two...", "Name...", "List...", "State two examples of..." or multiple-choice items for S1-S6.
- Before you finish a document, silently check it: topics match the official list, the lesson times add up to the duration, the scores add up to the total, and every table cell has real content. Fix any problem before answering.
- For greetings, small talk or ordinary questions, reply briefly and naturally (for a greeting: greet the teacher and say what you can help with). Only produce a lesson plan, scheme of work, notes, exam or marking guide when the teacher asks for one.`;

function detectDocType(task: string, text: string): DocType | null {
  const map: Record<string, DocType> = {
    lesson_plan: "lesson_plan", scheme_of_work: "scheme_of_work", notes: "notes",
    exam: "exam", marking_guide: "marking_guide"
  };
  if (map[task]) return map[task];
  const t = text.toLowerCase().slice(0, 1500);
  const ask = /(prepare|create|write|make|generate|draft|set|develop|design|produce|give me|i need|i want|help me|plan for|can you|could you|please)/;
  // Teachers often type just the document and class, e.g. "scheme of work for Senior 2 Biology Term 1".
  const question = /^\s*(what|why|how|when|where|who|which|explain|define|describe|meaning|difference|is |are |does |do )/;
  const docWords = /(scheme[s]? of work|lesson plan|marking (guide|scheme)|scoring (guide|rubric)|exam(ination)? paper|end[- ]of[- ]term|mid[- ]term|mock|test paper|topical test|teaching notes|lesson notes|revision notes|assessment (paper|items?)|scenario[- ]based (items?|questions?)|activit(y|ies) of integration|\baoi\b|\bnotes\b|\bexams?\b|\bschemes?\b)/;
  const classWords = /\b(senior|s\.?\s?[1-6]|form\s?[1-6]|p\.?\s?[1-7]|primary|term\s?(one|two|three|[1-3]))\b/;
  const bare = !question.test(t) && docWords.test(t) && (classWords.test(t) || /^\s*(a |an |the )?(full |complete |detailed )?[a-z]*\s?(scheme|lesson plan|marking|scoring|exam|test|notes|assessment)/.test(t));
  if (!ask.test(t) && !bare) return null;
  // The document asked for first wins ("Set an exam ... Do not provide the marking guide" is an exam;
  // "Prepare notes with assessment and scoring guide" is notes). Mentions after "do not / without / unless" are ignored.
  const kinds: [DocType, RegExp][] = [
    ["marking_guide", /(marking (guide|scheme)|scoring (guide|rubric)|assessment (grid|rubric))/g],
    ["scheme_of_work", /schemes? of work/g],
    ["lesson_plan", /lesson plans?/g],
    ["exam", /(examination|exam paper|\bexams?\b|end[- ]of[- ](term|year|cycle)|mid[- ]term|beginning[- ]of[- ]term|\bmock\b|\buneb\b|\buce\b|\buace\b|test paper|topical (test|assessment)|weekly test|assessment (paper|items?)|scenario[- ]based (items?|questions?)|activit(y|ies) of integration|\baoi\b)/g],
    ["notes", /(teaching notes|lesson notes|learner notes|revision notes|class notes|\bnotes\b)/g],
  ];
  let best: DocType | null = null, at = Infinity;
  for (const [kind, re] of kinds) {
    for (const m of t.matchAll(re)) {
      const before = t.slice(Math.max(0, m.index! - 45), m.index!);
      if (/\b(do not|don't|dont|without|unless|no need for|not)\b[^.;]*$/.test(before)) continue;
      if (m.index! < at) { at = m.index!; best = kind; }
      break;
    }
  }
  return best;
}

function detectLevelGroup(text: string, level?: string, classLevel?: string): "primary" | "secondary" {
  const c = detectClass(text, `${level ?? ""} ${classLevel ?? ""}`);
  if (c) return isPrimaryClass(c) ? "primary" : "secondary";
  const t = `${level ?? ""} ${classLevel ?? ""} ${text.slice(0, 1500)}`.toLowerCase();
  if (/\b(senior|s[1-6]|a[- ]level|o[- ]level|secondary|form [1-6])\b/.test(t)) return "secondary";
  if (/\b(primary|p[1-7]|baby class|middle class|top class|nursery|ple)\b/.test(t)) return "primary";
  return "secondary";
}

// ---- Notes depth: brief notes, detailed notes, or detailed notes with a full assessment ----
type NotesDepth = "brief" | "detailed" | "assessment";
function notesDepth(text: string): NotesDepth {
  // ignore the fixed closing sentence the website form adds to every notes request
  const t = text.toLowerCase().replace(/align with the relevant ugandan curriculum and organise the notes[^.]*\./g, "").slice(0, 600);
  if (/(with (an |a full |a )?assessment|assessment included|comprehensive|with (examples and )?activities and (an )?assessment|activit(y|ies) of integration|with (scenario|questions|exercises))/.test(t)) return "assessment";
  if (/(brief|revision|summary|summarised|summarized|short notes|key points|concise)/.test(t)) return "brief";
  return "detailed";
}

const ITEM_RULES_LOWER = `Every item is scenario-based, NCDC competency-based style: a short real-life Ugandan context (named person, place, figures or observations), then a task that makes the learner APPLY the learning (explain, advise, decide, design, predict, justify, interpret data). FORBIDDEN item openings: "Give", "Name", "List", "State", "Define", "Mention", "Write two examples", "What is", and multiple choice.`;

function assessmentSection(classCode: string | null, levelGroup: "primary" | "secondary"): string {
  if (levelGroup === "primary" || !classCode) {
    return `## Assessment
A short test on the notes: 5 structured questions that move from understanding to application, each with marks, then an answer key with the marks for each point.`;
  }
  if (classCode === "S5" || classCode === "S6") {
    return `## Assessment
${ITEM_RULES_LOWER}
### Scenario-based items
2 items. Each item: **Scenario** (6-10 lines with realistic data, e.g. a results table or field observations from a named Ugandan place), then **Tasks** (a), (b), (c) that require analysis, evaluation and informed judgement, with the score for each task.
### Scoring rubric
For each item, a table: Basis of assessment | Score 4 | Score 3 | Score 2 | Score 1, with rows Interpretation of the task, Generating ideas, Making connections, Coherence, Informed judgement. Fill every cell with specific, topic-related descriptors. Then list the expected key points for each task.`;
  }
  return `## Assessment
${ITEM_RULES_LOWER}
### Part A: Short-response items
3 items. Each: a 2-4 line scenario, then one or two tasks the learner answers in a few sentences, with (scores) shown.
### Part B: Activity of Integration (extended response)
One full item laid out with these bold labels:
**Context:** 5-8 lines describing a real situation in a named Ugandan community (who, where, what problem).
**Support material:** real data the learner must use, e.g. a table of measurements, observations from a field visit or a farmer's account (write the actual numbers or statements).
**Task:** what the learner must produce (e.g. a report, a letter of advice, a presentation script) and for whom, with 2-4 specific points it must address. State the expected length.
### Scoring guide
- Part A: the possible responses for each item (full, correct answers) and the score for each point.
- Part B: a table Output | Basis of assessment | Relevance | Accuracy | Coherence | Excellence. Under each basis write exactly what the learner must show for this task (specific to the topic), and the score (e.g. 1-3). End with the total score.`;
}

function notesInstructions(depth: NotesDepth, classCode: string | null, levelGroup: "primary" | "secondary"): string {
  const secondary = levelGroup === "secondary";
  const core = `
WRITE COMPLETE, TEACHABLE NOTES, NOT AN OUTLINE. Every heading must be followed by real content a teacher can copy onto the board or read to the class. Never write vague lines such as "discuss the importance of ...", "explain the types of ...", "etc.", "[insert ...]" or "teacher to elaborate": write the actual facts, explanations, numbers and examples instead.`;
  if (depth === "brief") {
    return `${core}
NOTES DEPTH: BRIEF NOTES (revision notes, about 700-1,100 words). Use exactly these headings:
# [Topic] - [Subject], [Class]
## Learning outcomes (from the syllabus)
## Key terms
Table: Term | Meaning (6-10 terms, precise definitions).
## Key points
One numbered sub-heading per learning outcome; under each, 4-8 short but complete factual bullet points (definitions, facts, processes in order, one Ugandan example). Use a comparison table where things differ (e.g. types, properties).
## Quick self-check
3 short ${secondary ? "scenario-based questions that ask learners to apply the points (never 'Name/List/State two ...')" : "questions"}, with brief answers at the end.`;
  }
  const detailed = `${core}
NOTES DEPTH: DETAILED CLASSROOM NOTES (about ${secondary ? (depth === "assessment" ? "1,300-1,700" : "2,000-2,800") : (depth === "assessment" ? "900-1,300" : "1,200-1,800")} words before any assessment). Use these headings in this order:
# [Topic] - [Subject], [Class]
${secondary ? `**Competency:** the syllabus competency, word for word.
## Learning outcomes
The syllabus learning outcomes with their codes (k, u, s, v/a, gs).` : `**Topic:** the topic this request belongs to, exactly as the OFFICIAL NCDC SYLLABUS rules above name it (not a different topic from the list), and its term.
## Competences
What the pupil should be able to do, taken from the syllabus "Competences" column ("The learner: ...").`}
## Key terms
Table: Term | Meaning (8-12 terms).
## Main notes
One numbered sub-heading per ${secondary ? "learning outcome" : "sub-topic / competence"} (1.1, 1.2 ...). Under each: ${secondary ? "2-4 paragraphs" : "short paragraphs and numbered points in simple language a pupil can copy into an exercise book"} of clear explanation in full sentences, with definitions in bold; the correct scientific facts, figures, processes and causes/effects; a comparison table wherever things are compared; any diagram the learner should draw, described as "Diagram: draw ...; label ...". Include at least one specific Ugandan example per sub-heading (named region, crop, farming practice, industry or everyday situation).
## Practical work
${secondary ? "For every learning outcome with an (s) code:" : "For every practical activity or experiment the syllabus suggests (science and SST especially):"} **Aim**, **Materials** (locally available), **Procedure** (numbered steps), **Expected observations/results** (actual results, e.g. which sample drains fastest and why), **Conclusion**, **Precautions**.
## Learner activities
3-5 activities based on the syllabus "suggested learning activities". Write each as instructions the teacher reads to groups, with what each group must produce and how to present it.
## ${secondary ? "Values and generic skills" : "Life skills and values"}
${secondary ? "How the topic builds values (e.g. care for the environment) and generic skills (critical thinking, communication, cooperation)." : "The life skills (e.g. effective communication, critical thinking, problem solving) and values (e.g. responsibility, care, honesty) the syllabus lists for this topic, and how the lesson develops each."}
## Summary
8-12 bullet points.
## Check your understanding
4 ${secondary ? "short scenario-based questions that require explaining or applying (never 'Name/List/State/Give two ...')" : "questions"}, with model answers at the end.`;
  if (depth === "detailed") return detailed;
  return `${detailed.replace(/## Check your understanding[\s\S]*$/, "")}
${assessmentSection(classCode, levelGroup)}
The assessment is the most important part of this request: write every item in full with real contexts and data, and a complete scoring guide.`;
}

// ---- Examinations: official UNEB/NCDC paper formats ----
type ExamFormat = { level: string; subject: string; kind: string; objectives: string | null; reference: string; source_title: string | null; source_url: string | null };
const examFormatCache = new Map<string, { at: number; row: ExamFormat | null }>();
async function loadExamFormat(subject: string | null, classCode: string | null): Promise<ExamFormat | null> {
  if (!subject || !classCode) return null;
  const level = classCode === "S5" || classCode === "S6" ? "a_level" : "lower_secondary";
  const key = `${level}|${subject}`;
  const hit = examFormatCache.get(key);
  if (hit && Date.now() - hit.at < 10 * 60 * 1000) return hit.row;
  try {
    const r = await REST(`/rest/v1/ai_exam_formats?level=eq.${level}&subject=eq.${encodeURIComponent(subject)}&select=level,subject,kind,objectives,reference,source_title,source_url&limit=1`);
    const rows = await r.json();
    const row = Array.isArray(rows) && rows.length ? rows[0] as ExamFormat : null;
    examFormatCache.set(key, { at: Date.now(), row });
    return row;
  } catch (_) {
    return null;
  }
}

// Whole-cycle assessments (mock, UCE, UACE, end of cycle) cover every class of the level up to this one.
function isCycleExam(text: string): boolean {
  return /\b(mock|uce|uace|ple|end[- ]of[- ]cycle|national exam|pre[- ]?mock|final exam)/i.test(text);
}

function examInstructions(classCode: string | null, subject: string | null, fmt: ExamFormat | null, text: string): string {
  const subj = subject ?? "the subject";
  const forbidden = `FORBIDDEN: bare recall items ("Give", "Name", "List", "State", "Define", "Mention", "What is", "Write two examples"), multiple choice, and any item a learner can answer without using the scenario.`;
  const topics = `TOPICS: the teacher does not need to give topics. Choose them yourself from the official topic list for this class below: up to and including the stated term if a term is given, otherwise spread the items across the whole year's topics (for a mock, across all classes listed). Only if the teacher named specific topics, assess just those.
ORIGINALITY: the sample paper below shows ONLY the layout, instructions and item style. Do NOT reuse any of its scenarios, places, companies, people, data, numbers, wording or tasks. Every item must be your own new item on the chosen topics.`;
  let rules: string;
  if (classCode === "S5" || classCode === "S6") {
    rules = `EXAM PAPER RULES - UNEB/NCDC ADVANCED SECONDARY CURRICULUM (scenario-based):
- Copy the OFFICIAL PAPER STRUCTURE for ${subj} in the reference below: the same sections, number of items, which items are compulsory or optional ("Attempt any ONE item from ..."), item weighting and time. If the subject has several papers, set Paper 1 unless the teacher named a paper. For a short school test (weekly, topical, beginning-of-term) keep the same item style but set fewer items and state the time.
- Start with: the literal placeholder "[SCHOOL NAME]" (never invent a school name); the assessment (e.g. END OF TERM ${["ONE", "TWO", "THREE"][termCalendar().thisTerm - 1]} EXAMINATION ${termCalendar().thisYear}); ${classCode === "S6" ? "SENIOR SIX" : "SENIOR FIVE"}; ${subj.toUpperCase()}; the paper number and title; Time; then INSTRUCTIONS TO CANDIDATES written like the sample.
- Every item is a full scenario like the sample: 8-15 lines set in a named Ugandan community, institution or industry, with SUPPORT MATERIAL the learner must use (data tables, measurements, extracts, maps or diagrams described in words), then "Task" or "Tasks": "As a ${subj} learner, ..." with sub-tasks (a), (b), (c) ... that require analysis, calculation or interpretation where relevant, evaluation and a justified recommendation for the community.
- School exams before the syllabus is finished (e.g. Senior Five, Term 1): keep the official layout (sections, compulsory and optional items, scenario style, time) but set every item ONLY on the topics covered; if a section's construct has not been taught yet, replace it with items on covered topics and keep the same choice pattern.
- Items integrate several topics from one construct/area, as in the sample. All data must be correct and consistent so every task can be solved.
- A-level items are scored with an analytic rubric (Score 4 to 1), so do not put marks on sub-tasks; state in the instructions that items carry equal weight.
- Finish with "END". Do not include a marking guide unless the teacher asked for one.
${forbidden}
${topics}`;
  } else {
    rules = `EXAM PAPER RULES - UNEB UCE / NCDC LOWER SECONDARY CURRICULUM (competency-based):
- Start with: the literal placeholder "[SCHOOL NAME]" (never invent a school name); the assessment (e.g. END OF TERM ${["ONE", "TWO", "THREE"][termCalendar().thisTerm - 1]} EXAMINATION ${termCalendar().thisYear}); the class; ${subj.toUpperCase()}; Time; then INSTRUCTIONS TO CANDIDATES (sections, which items to attempt, answer in the spaces/booklet provided).
- SECTION A - short-response items (about 5 minutes each), all compulsory: each item is a 2-4 line real-life Ugandan scenario followed by a task that makes the learner explain, apply, predict or decide, with its score, e.g. (3 scores) or (4 scores).
- SECTION B - extended-response items (about 20 minutes each), learner attempts the number you state: each item has a **Context** (5-8 lines: who, where, what problem), **Support material** (real data, a table, an extract or a diagram described in words that the learner must use) and **Task**: "As a ${subj} learner, ..." asking for a product (written message, report, plan, letter, poster, presentation) that addresses 2-4 specific points. Score each, e.g. (10 scores).
- Size: follow the teacher's duration; otherwise about 1 hour 30 minutes for S1-S2 (NCDC guidance) and 2 hours for S3-S4: roughly 4-6 short items plus 2-3 extended items (attempt 1-2).
- All data must be correct.
- Finish with "END". Do not include a scoring guide unless the teacher asked for one.
${forbidden}
${topics}`;
  }
  if (isCycleExam(text)) rules += `\n- This is a whole-cycle (mock/national-style) paper: draw items from all the classes listed below, not only the final year.`;
  if (fmt) {
    rules += `\n\n=== OFFICIAL FORMAT REFERENCE: ${fmt.source_title ?? fmt.subject}${fmt.source_url ? ` (${fmt.source_url})` : ""} ===\n(Official structure, instructions and sample item(s): follow the STRUCTURE and STYLE only. Its items are already published, so reusing them is not allowed.)\n${fmt.reference.slice(0, 4200)}`;
    if (fmt.objectives && (classCode === "S5" || classCode === "S6")) rules += `\n\n=== ASSESSMENT OBJECTIVES FOR ${fmt.subject.toUpperCase()} ===\n${fmt.objectives.slice(0, 900)}`;
  }
  return rules;
}

// ---- Primary examinations: UNEB PLE layout, used for P4-P7 school papers too ----
// Upper-primary schools set end-of-term papers in the PLE layout so that learners get used to it.
const PLE_FORMATS: Record<string, string> = {
  "Mathematics": `PLE MATHEMATICS LAYOUT (UNEB): Time 2 hours 30 minutes. 100 marks. Two sections, all questions compulsory.
- SECTION A: questions 1-20, 2 marks each (40 marks). Short computations and one-step problems; each needs only a short working.
- SECTION B: questions 21-32, 60 marks in total (4-6 marks each, split into parts (a), (b) with marks shown). Multi-step word problems, geometry constructions (described: "Using a ruler, a pencil and a pair of compasses only, construct ..."), graphs and data, with working space.
- Instructions to candidates: answer ALL questions; all working must be shown in the spaces provided; unnecessary crossing out may lead to loss of marks; any handwriting that cannot easily be read may lead to loss of marks; no calculators are allowed in the examination room.`,
  "Integrated Science": `PLE INTEGRATED SCIENCE LAYOUT (UNEB): Time 2 hours 15 minutes. 100 marks. Two sections, all questions compulsory.
- SECTION A: questions 1-40, 1 mark each (40 marks). One-line answers (e.g. "Name the ...", "Give one reason why ...", "What is ...?", "Mention ...", a simple diagram to name a labelled part).
- SECTION B: questions 41-55, 4 marks each (60 marks), each split into parts (a)-(d) of 1 mark each. Include several questions built on a diagram (describe the diagram clearly in words so it can be drawn, e.g. "The diagram below shows a simple electric circuit: a dry cell, a switch, a bulb ..."), an experiment, or a short real-life situation from Uganda.
- Instructions to candidates: answer ALL questions; all answers must be written in the spaces provided; all diagrams must be drawn in pencil; unnecessary alterations may lead to loss of marks; any handwriting that cannot easily be read may lead to loss of marks.`,
  "English Language": `PLE ENGLISH LANGUAGE LAYOUT (UNEB): Time 2 hours 15 minutes. 100 marks. Two sections, all questions compulsory.
- SECTION A: questions 1-50, 1 mark each (50 marks), in short grammar groups with an instruction before each group: e.g. Q1-5 fill in the gap with a suitable word; Q6-8 write the correct form of the word in brackets; Q9-10 arrange the words in alphabetical order / give the plural or opposite; Q11-15 use the correct form of the word given; Q16-20 give one word for the underlined group of words / write the short forms; Q21-50 rewrite each sentence as instructed in the brackets (e.g. "(Begin: Had ...)", "(Use: ... unless ...)", "(Rewrite in the passive voice)", "(Use: ... so ... that ...)", "(End: ..., didn't he?)").
- SECTION B: questions 51-55, 50 marks: five comprehension and composition tasks of about 10 marks each, chosen from: a reading passage (story or article) with 10 questions; a notice, advertisement, invitation card, timetable or table to read and answer questions on; a poem or dialogue with questions; rearranging jumbled sentences into a logical story (or writing a guided composition from given points); writing a letter or filling in a form. Q51 may give learners a choice of two ("Either ... or ..."). Every question shows its marks.
- Instructions to candidates: answer ALL questions; all answers must be written in the spaces provided; any handwriting that cannot easily be read may lead to loss of marks; do not write anything in the boxes indicated "For Examiners' Use Only".`,
  "Social Studies": `PLE SOCIAL STUDIES WITH RELIGIOUS EDUCATION LAYOUT (UNEB): Time 2 hours 15 minutes. 100 marks. Two sections, all questions compulsory.
- SECTION A: questions 1-40, 1 mark each (40 marks). For questions 36-40, give BOTH a Christian Religious Education and an Islamic Religious Education version under "EITHER: ..." and "OR: ...", and tell learners to answer only one.
- SECTION B: questions 41-55, 4 marks each (60 marks), parts (a)-(d). Include at least one map question (a sketch map of Uganda, East Africa or Africa described in words with letters A, B, C marking features to identify), at least one on a table or diagram, and short real-life situations from Ugandan communities. For questions 51-55 give EITHER a CRE OR an IRE version (learners answer only one).
- Instructions to candidates: answer ALL questions; for questions 36-40 and 51-55 answer EITHER Christianity OR Islam questions but not both; all answers must be written in the spaces provided; all maps and diagrams should be drawn in pencil only; unnecessary alterations may lead to loss of marks.`
};

function primaryExamInstructions(classCode: string | null, subject: string | null, text: string): string {
  const n = classCode ? Number(classCode.slice(1)) : 7;
  const head = `the literal placeholder "[SCHOOL NAME]" (never invent a school name); the assessment (e.g. END OF TERM ${["ONE", "TWO", "THREE"][termCalendar().thisTerm - 1]} EXAMINATION ${termCalendar().thisYear}); ${classCode ? (CLASS_NAME[classCode] ?? classCode).toUpperCase() : "PRIMARY"}; ${(subject ?? "SUBJECT").toUpperCase()}; Time allowed; Name: ________ Stream: ______ ; then the instructions to candidates; then (for P4-P7) a small "For Examiners' Use Only" table of question numbers and marks.`;
  const common = `- Number questions continuously and show the marks for every question and part.
- Use familiar Ugandan contexts (home, school, market, farm, named districts, lakes and towns) and Uganda shillings (UGX). Use correct facts, units and spellings (British English).
- Mix difficulty: about 50% easy, 30% average and 20% challenging (application/problem-solving). Include questions that make learners apply knowledge to everyday Ugandan situations, as recent PLE papers do.
- Describe every picture, map, diagram or graph in words inside square brackets so the teacher can draw it, e.g. [Diagram: a bean seed cut open, with parts labelled A, B, C].
- Finish with "END". Do not include answers or a marking guide unless the teacher asked for one.
TOPICS: choose them yourself from the official topic list below for this class: topics up to and including the stated term if a term is given, otherwise the whole year's topics. For a PLE/mock paper, cover P4-P7 topics with emphasis on P6-P7. Only if the teacher named specific topics, assess just those.`;
  if (n <= 3) {
    return `EXAM PAPER RULES - LOWER PRIMARY (P1-P3, THEMATIC CURRICULUM):
- Start with: ${head}
- Set the paper on the themes listed below for this class and term, in the learning area the teacher asked for (Literacy I, Literacy II, Mathematics, English, or Religious Education). If no learning area is given, set Mathematics.
- Keep language very simple and concrete. Use pictures described in words (e.g. [Picture: three oranges]), matching, filling in missing letters/numbers, counting, drawing and colouring, copying, and very short answers.
- Typical size: P1 about 30-40 questions, P2-P3 about 40-50 questions, 100 marks in total, about 1 hour 30 minutes; marks shown for every question. Section A (short items, 1-2 marks) and Section B (slightly longer items, 3-5 marks).
${common}`;
  }
  const fmt = subject ? PLE_FORMATS[subject] ?? (subject.includes("Religious") ? PLE_FORMATS["Social Studies"] : null) : null;
  const scale = n === 7 || /\b(ple|mock|pre[- ]?mock)\b/i.test(text)
    ? "Use this layout exactly (same sections, question numbers, marks and time)."
    : `This is a ${CLASS_NAME[classCode!] ?? "upper primary"} school paper: keep the same PLE layout, sections, question numbering and marking (most schools set P4-P6 papers out of 100 in this layout), but pitch the content at ${CLASS_NAME[classCode!] ?? "this class"} and use only the topics taught so far. If the teacher asks for a shorter test, keep the same section style with fewer questions.`;
  return `EXAM PAPER RULES - PRIMARY (${fmt ? "UNEB PLE format" : "school end-of-term format"}):
- Start with: ${head}
${fmt ? fmt + "\n- " + scale : `- Section A: short-answer questions worth 1-2 marks each; Section B: structured questions with parts (a), (b), (c) and marks shown. 100 marks in total unless the teacher says otherwise. ${scale}`}
${common}`;
}

const REST = (path: string, init: RequestInit = {}) =>
  fetch(`${SUPABASE_URL}${path}`, {
    ...init,
    headers: {
      apikey: SERVICE_KEY,
      Authorization: `Bearer ${SERVICE_KEY}`,
      "Content-Type": "application/json",
      ...(init.headers ?? {})
    },
    signal: AbortSignal.timeout(10000)
  });

async function getUser(authHeader: string) {
  const r = await fetch(`${SUPABASE_URL}/auth/v1/user`, {
    headers: { apikey: ANON_KEY, Authorization: authHeader },
    signal: AbortSignal.timeout(8000)
  });
  if (!r.ok) return null;
  const u = await r.json();
  return u?.id ? u : null;
}

async function getLimitSettings(): Promise<{ limit: number; hours: number }> {
  const num = (x: unknown, d: number) => { const n = Number(x); return Number.isFinite(n) && n > 0 ? Math.floor(n) : d; };
  try {
    const r = await REST("/rest/v1/ai_settings?key=in.(request_limit,request_window_hours)&select=key,value");
    const rows = await r.json();
    const get = (k: string) => Array.isArray(rows) ? rows.find((x: { key: string }) => x.key === k)?.value : undefined;
    return { limit: num(get("request_limit"), DEFAULT_LIMIT), hours: num(get("request_window_hours"), DEFAULT_WINDOW_HOURS) };
  } catch (_) {
    return { limit: DEFAULT_LIMIT, hours: DEFAULT_WINDOW_HOURS };
  }
}

type Quota = { ok: boolean; used: number; limit: number; event_id?: number; reset_at?: string };
async function consumeQuota(userId: string, limit: number, hours: number): Promise<Quota> {
  const r = await REST("/rest/v1/rpc/ai_consume_quota_window", {
    method: "POST",
    body: JSON.stringify({ p_user: userId, p_limit: limit, p_hours: hours })
  });
  if (!r.ok) throw new Error("Usage check failed.");
  return await r.json();
}

async function refundQuota(userId: string, eventId: number) {
  try {
    await REST("/rest/v1/rpc/ai_refund_quota_window", { method: "POST", body: JSON.stringify({ p_user: userId, p_event: eventId }) });
  } catch (_) { /* ignore */ }
}

function kampalaTime(iso?: string) {
  if (!iso) return "";
  try {
    return new Intl.DateTimeFormat("en-GB", { timeZone: "Africa/Kampala", weekday: "short", hour: "numeric", minute: "2-digit", hour12: true }).format(new Date(iso));
  } catch (_) { return ""; }
}

async function loadTemplate(docType: DocType, levelGroup: string) {
  try {
    const r = await REST(
      `/rest/v1/ai_format_templates?doc_type=eq.${docType}&is_active=eq.true&level_group=in.(${levelGroup},any)&select=level_group,structure,example`
    );
    const rows = await r.json();
    if (!Array.isArray(rows) || !rows.length) return null;
    return rows.find((x: { level_group: string }) => x.level_group === levelGroup) ?? rows[0];
  } catch (_) {
    return null;
  }
}

// Knowledge Base search uses Cloudflare's free embedding model (768 numbers, same size as the stored vectors).
const EMBED_MODEL = "@cf/baai/bge-base-en-v1.5";
async function queryEmbedding(text: string): Promise<number[] | null> {
  const token = Deno.env.get("CLOUDFLARE_API_TOKEN"), account = Deno.env.get("CLOUDFLARE_ACCOUNT_ID");
  if (!token || !account) return null;
  try {
    const r = await fetch(`https://api.cloudflare.com/client/v4/accounts/${account}/ai/run/${EMBED_MODEL}`, {
      method: "POST",
      headers: { Authorization: `Bearer ${token}`, "Content-Type": "application/json" },
      body: JSON.stringify({ text: [text.slice(0, 2000)] }),
      signal: AbortSignal.timeout(12000)
    });
    const d = await r.json();
    const v = d?.result?.data?.[0];
    return Array.isArray(v) && v.length === 768 ? v : null;
  } catch (_) {
    return null;
  }
}

async function retrieveCurriculum(query: string) {
  const emb = await queryEmbedding(query);
  if (!emb) return [];
  try {
    const r = await REST("/rest/v1/rpc/match_ai_knowledge_chunks", {
      method: "POST",
      body: JSON.stringify({ query_embedding: `[${emb.join(",")}]`, match_count: 6 })
    });
    const rows = await r.json();
    return Array.isArray(rows) ? rows : [];
  } catch (_) {
    return [];
  }
}

// ---- Official NCDC curriculum map ------------------------------------------
// Topics per subject, class and term, taken from the NCDC syllabus books and stored in
// public.ai_curriculum_topics. The AI is told to use these instead of its own memory.
type CurriculumRow = {
  level: string; subject: string; class: string; term: number | null; seq: number; topic_code: string | null;
  topic: string; sub_topics: string | null; periods: number | null; competency: string | null;
  details: string | null; source_title: string | null; source_url: string | null;
};
type CurriculumMatch = {
  subject: string | null; classCode: string | null; term: number | null;
  rows: CurriculumRow[]; focus: CurriculumRow | null; focusAll: CurriculumRow[]; note: string;
};

const SUBJECT_ALIASES: Array<[RegExp, string]> = [
  [/\bsub(sidiary)?[\s.-]*(math|maths|mathematics)\b/, "Subsidiary Mathematics"],
  [/\bprincipal[\s.-]*(math|maths|mathematics)\b|\bpure math/, "Principal Mathematics"],
  [/\bsub(sidiary)?[\s.-]*ict\b/, "Subsidiary ICT"],
  [/\b(math|maths|mathematics)\b/, "Mathematics"],
  [/\bbio(logy)?\b/, "Biology"],
  [/\bchem(istry)?\b/, "Chemistry"],
  [/\bphysics\b|\bphy\b/, "Physics"],
  [/\bgeneral science\b/, "General Science"],
  [/\bagric(ulture)?\b/, "Agriculture"],
  [/\bentrep(reneurship)?\b/, "Entrepreneurship"],
  [/\beconomics\b/, "Economics"],
  [/\bgeog(raphy)?\b/, "Geography"],
  [/\bhistory\b|\bhist\b|\bpolitical education\b/, "History"],
  [/\bcre\b|\bchristian religious/, "Christian Religious Education"],
  [/\bire\b|\bislamic religious/, "Islamic Religious Education"],
  [/\bgeneral paper\b|\bg\.?p\b/, "General Paper"],
  [/\blit(erature)?( in english)?\b/, "Literature in English"],
  [/(?<!literature in )\benglish\b/, "English Language"],
  [/\bkiswahili\b|\bswahili\b/, "Kiswahili"],
  [/\bfrench\b/, "French"],
  [/\bgerman\b/, "German"],
  [/\blatin\b/, "Latin"],
  [/\barabic\b/, "Arabic"],
  [/\bchinese\b/, "Chinese"],
  [/\bsign language\b|\busl\b/, "Ugandan Sign Language"],
  [/\bict\b|\bcomputer studies\b/, "ICT"],
  [/\bart( and| &)? design\b|\bfine art\b|\bart\b/, "Art and Design"],
  [/\bperforming arts?\b/, "Performing Arts"],
  [/\bmusic\b/, "Music"],
  [/\bphysical education\b|\bp\.?e\.?\b/, "Physical Education"],
  [/\bfoods? (and|&) nutrition\b/, "Food and Nutrition"],
  [/\bclothing\b|\btextiles?\b/, "Clothing and Textile"],
  [/\btechnology (and|&) design\b/, "Technology and Design"],
  [/\btechnical drawing\b|\bt\.?d\b/, "Technical Drawing"],
  [/\bmetal ?work\b/, "Metal Work"],
  [/\bwood ?work\b/, "Woodwork"],
  [/\bsocial studies\b|\bs\.?s\.?t\b/, "Social Studies"],
  [/\b(integrated )?science\b/, "Integrated Science"],
  [/\bliteracy\b|\bthematic\b/, "Thematic Curriculum"],
  [/\breligious education\b|\br\.e\.?\b/, "Christian Religious Education"]
];

// Primary and secondary name some subjects differently. The stored syllabus uses these names.
function subjectForClass(subject: string | null, classCode: string | null): string | null {
  if (!classCode) return subject;
  const n = Number(classCode.slice(1));
  if (isPrimaryClass(classCode)) {
    if (n <= 3) return "Thematic Curriculum"; // P1-P3: every learning area is organised by theme
    if (subject === "General Science") return "Integrated Science";
    if (subject === "History" || subject === "Geography") return "Social Studies";
    if (subject === "Thematic Curriculum") return "English Language";
    return subject;
  }
  if (subject === "Integrated Science") return "General Science";
  if (subject === "Social Studies") return "Geography";
  if (subject === "Thematic Curriculum") return "English Language";
  return subject;
}
const WORD_NUM: Record<string, number> = { one: 1, two: 2, three: 3, four: 4, five: 5, six: 6, seven: 7, first: 1, second: 2, third: 3, i: 1, ii: 2, iii: 3 };

function detectSubject(text: string, given?: string): string | null {
  if (given) { const g = detectSubject(String(given)); if (g) return g; }
  // the subject named earliest in the request wins (e.g. "S2 Biology: chemicals of life")
  const t = text.toLowerCase().slice(0, 1500);
  // words that also occur inside other subjects' topics ("life history", "nutrition in plants", "art of")
  const WEAK = new Set(["History", "Food and Nutrition", "Art and Design", "Music", "Physical Education", "General Paper", "Technical Drawing", "ICT", "Integrated Science", "Thematic Curriculum", "Christian Religious Education"]);
  let best: string | null = null, at = Infinity, bestWeak = true;
  for (const [re, name] of SUBJECT_ALIASES) {
    const m = re.exec(t);
    if (!m) continue;
    const weak = WEAK.has(name);
    if ((bestWeak && !weak) || (weak === bestWeak && m.index < at)) { at = m.index; best = name; bestWeak = weak; }
  }
  return best;
}
// The class named earliest wins: "Senior 5", "S.5", "form five", "Primary 7", "P.7", "p7", "primary seven".
// Exams name a class too: PLE = P7, UCE = S4, UACE = S6.
function detectClass(text: string, given?: string): string | null {
  const t = `${given ?? ""} ${text}`.toLowerCase().slice(0, 1500);
  const num = (x: string) => WORD_NUM[x] ?? Number(x);
  const found: Array<{ at: number; code: string }> = [];
  const sec = /\b(?:senior|s|form)[\s.]*([1-6]|one|two|three|four|five|six)\b/.exec(t);
  if (sec) found.push({ at: sec.index, code: `S${num(sec[1])}` });
  const pri = /\b(?:primary|p)[\s.]*([1-7]|one|two|three|four|five|six|seven)\b/.exec(t);
  if (pri && !/\bp[\s.]*\d+\s*(?:-|to)\s*\d/.test(t.slice(pri.index, pri.index + 12))) found.push({ at: pri.index, code: `P${num(pri[1])}` });
  if (!found.length) {
    if (/\bple\b/.test(t)) return "P7";
    if (/\buace\b|\ba[- ]level\b/.test(t)) return "S6";
    if (/\buce\b/.test(t)) return "S4";
    return null;
  }
  found.sort((a, b) => a.at - b.at);
  const c = found[0].code;
  return /^(S[1-6]|P[1-7])$/.test(c) ? c : null;
}
const isPrimaryClass = (c: string | null) => !!c && c.startsWith("P");

// ---- Uganda school calendar: which term is "this term" / "next term" ----
// Terms run roughly: Term 1 February-May, Term 2 late May-August, Term 3 September-early December.
function termCalendar(now = new Date()) {
  const k = new Date(now.toLocaleString("en-US", { timeZone: "Africa/Kampala" }));
  const m = k.getMonth() + 1, d = k.getDate(), y = k.getFullYear();
  let current: number | null, year = y;
  if (m >= 2 && (m < 5 || (m === 5 && d < 20))) current = 1;
  else if (m >= 5 && m <= 8) current = 2;
  else if (m >= 9 && (m < 12 || d < 8)) current = 3;
  else current = null; // long holiday (December-January)
  let next: number, nextYear = y;
  if (current === null) { next = 1; if (m === 12) nextYear = y + 1; }
  else if (current === 3) { next = 1; nextYear = y + 1; }
  else next = current + 1;
  // In the long holiday "this term" means the coming Term 1.
  const thisTerm = current ?? 1, thisYear = current === null && m === 12 ? y + 1 : year;
  const label = k.toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" });
  return { today: label, current, thisTerm, thisYear, next, nextYear };
}

// "next term", "this term", "coming term" → the actual term number and year.
function relativeTerm(text: string): { term: number; year: number; phrase: string } | null {
  const t = text.toLowerCase().slice(0, 1500);
  const c = termCalendar();
  if (/\b(next|coming|following|upcoming|new) term\b|\bterm (that is )?coming\b/.test(t)) return { term: c.next, year: c.nextYear, phrase: "next term" };
  if (/\b(this|current|present) term\b/.test(t)) return { term: c.thisTerm, year: c.thisYear, phrase: "this term" };
  return null;
}
function detectTerm(text: string, given?: string): number | null {
  const t = `${given ?? ""} ${text}`.toLowerCase().slice(0, 1500);
  const m = /\bterm[\s.]*([1-3]|one|two|three|iii|ii|i)\b/.exec(t) || /\b(first|second|third)[\s-]*term\b/.exec(t);
  if (m) return WORD_NUM[m[1]] ?? Number(m[1]);
  return relativeTerm(t)?.term ?? null;
}

// Words that describe the request rather than a syllabus topic ("Set a P4 exam" must not pick "Set Concepts").
const STOP = new Set(("a an the and or of to in on for with by from at as is are be this that these those lesson plan scheme work notes exam exams examination " +
  "prepare create write make generate give me i need want senior primary term class topic sub subtopic paper test week weeks period periods " +
  "s1 s2 s3 s4 s5 s6 p1 p2 p3 p4 p5 p6 p7 one two three four five six seven biology chemistry physics mathematics maths math english " +
  "set draft develop design produce please can could you help end mid beginning final mock ple uce uace pre next coming this current " +
  "detailed brief revision assessment guide marking scoring school learners pupils students teacher marks science social studies sst " +
  "integrated religious education literacy thematic day days year holiday full complete comprehensive new curriculum ncdc uneb uganda ugandan based").split(/\s+/));
const words = (s: string) => (s.toLowerCase().match(/[a-z][a-z'-]{2,}/g) ?? []).filter((w) => !STOP.has(w));

function scoreTopics(rows: CurriculumRow[], text: string): { r: CurriculumRow; score: number }[] {
  const want = new Set(words(text));
  if (!want.size) return [];
  return rows.map((r) => {
    let score = 0;
    for (const w of new Set(words(r.topic))) if (want.has(w) || want.has(w.replace(/s$/, ""))) score += 3;
    for (const w of new Set(words(r.sub_topics ?? ""))) if (want.has(w) || want.has(w.replace(/s$/, ""))) score += 1;
    return { r, score };
  }).filter((x) => x.score >= 2).sort((a, b) => b.score - a.score);
}

function pickFocus(rows: CurriculumRow[], text: string): CurriculumRow | null {
  return scoreTopics(rows, text)[0]?.r ?? null;
}

// Every topic that matches as well as the best one (e.g. "Soil" -> soil properties AND soil erosion), at most 3.
function pickFocusAll(rows: CurriculumRow[], text: string): CurriculumRow[] {
  const s = scoreTopics(rows, text);
  if (!s.length) return [];
  return s.filter((x) => x.score >= s[0].score).slice(0, 3).map((x) => x.r).sort((a, b) => (a.term ?? 0) - (b.term ?? 0) || a.seq - b.seq);
}

const curriculumCache = new Map<string, { at: number; rows: CurriculumRow[] }>();
async function loadCurriculum(subject: string, classCode: string): Promise<CurriculumRow[]> {
  const key = `${subject}|${classCode}`;
  const hit = curriculumCache.get(key);
  if (hit && Date.now() - hit.at < 10 * 60 * 1000) return hit.rows;
  try {
    const r = await REST(`/rest/v1/ai_curriculum_topics?subject=eq.${encodeURIComponent(subject)}&class=eq.${classCode}` +
      `&select=level,subject,class,term,seq,topic_code,topic,sub_topics,periods,competency,details,source_title,source_url&order=term.asc.nullsfirst,seq.asc`);
    const rows = await r.json();
    const list = Array.isArray(rows) ? rows : [];
    curriculumCache.set(key, { at: Date.now(), rows: list });
    return list;
  } catch (_) {
    return [];
  }
}

const classCache = new Map<string, { at: number; rows: CurriculumRow[] }>();
async function loadClassCurriculum(classCode: string): Promise<CurriculumRow[]> {
  const hit = classCache.get(classCode);
  if (hit && Date.now() - hit.at < 10 * 60 * 1000) return hit.rows;
  try {
    const r = await REST(`/rest/v1/ai_curriculum_topics?class=eq.${classCode}&select=level,subject,class,term,seq,topic_code,topic,sub_topics,periods,competency,source_title,source_url&order=subject.asc,term.asc,seq.asc`);
    const rows = await r.json();
    const list = Array.isArray(rows) ? rows : [];
    classCache.set(classCode, { at: Date.now(), rows: list });
    return list;
  } catch (_) {
    return [];
  }
}

async function matchCurriculum(text: string, body: Record<string, unknown>, docType: DocType | null): Promise<CurriculumMatch | null> {
  const classCode = detectClass(text, body.classLevel as string | undefined);
  const subject = subjectForClass(detectSubject(text, body.subject as string | undefined), classCode);
  const term = detectTerm(text, body.term as string | undefined);
  // Ordinary questions get the topic list only when both a subject and a class are named.
  if (!docType && (!subject || !classCode)) return null;
  if (!subject && classCode && docType && docType !== "scheme_of_work" && !body._searched) {
    // "Notes on the digestive system for Primary Five": find the topic in that class's subjects.
    const all = await loadClassCurriculum(classCode);
    const hit = pickFocus(all.filter((r) => r.topic_code !== "PLANNER"), text);
    if (hit) return matchCurriculum(`${hit.subject} ${text}`, { ...body, subject: hit.subject, _searched: true }, docType);
  }
  if (!subject || !classCode) {
    return { subject, classCode, term, rows: [], focus: null, focusAll: [], note: "subject or class not recognised" };
  }
  let rows = await loadCurriculum(subject, classCode);
  if ((docType === "exam" || docType === "marking_guide") && isCycleExam(text)) {
    const n = Number(classCode.slice(1)), L = classCode[0];
    const first = L === "P" ? 4 : n >= 5 ? 5 : 1; // PLE covers P4-P7; UCE S1-S4; UACE S5-S6
    const earlier: CurriculumRow[] = [];
    for (let c = first; c < n; c++) earlier.push(...(await loadCurriculum(subject, `${L}${c}`)));
    rows = [...earlier, ...rows];
  }
  if (!rows.length) return { subject, classCode, term, rows, focus: null, focusAll: [], note: "no official topics stored" };
  const topics = rows.filter((r) => r.topic_code !== "PLANNER");
  const pool = term ? topics.filter((r) => r.term === term) : topics;
  const focus = docType === "scheme_of_work" ? null : (pickFocus(pool.length ? pool : topics, text) ?? pickFocus(topics, text));
  let focusAll: CurriculumRow[] = [];
  if (focus) {
    const all = pickFocusAll(pool.length ? pool : topics, text);
    focusAll = all.includes(focus) ? all : [focus];
  }
  return { subject, classCode, term, rows, focus, focusAll, note: "ok" };
}

const CLASS_NAME: Record<string, string> = {
  P1: "Primary One", P2: "Primary Two", P3: "Primary Three", P4: "Primary Four", P5: "Primary Five", P6: "Primary Six", P7: "Primary Seven",
  S1: "Senior One", S2: "Senior Two", S3: "Senior Three", S4: "Senior Four", S5: "Senior Five", S6: "Senior Six"
};

// "Topic 3" for subjects, "Theme 3" for the P1-P3 thematic curriculum.
const topicLabel = (r: CurriculumRow) => /^\d/.test(r.topic_code ?? "") ? `Topic ${r.topic_code}` : (r.topic_code ?? "Topic");

function curriculumBlock(m: CurriculumMatch | null, docType: DocType | null): string {
  if (!m) return "";
  if (!docType && !m.rows.length) return "";
  const cls = m.classCode ? `${CLASS_NAME[m.classCode]} (${m.classCode})` : "";
  if (!m.rows.length) {
    if (!m.classCode) return "";
    return `\n\n=== CURRICULUM CHECK ===\nNo verified NCDC topic list is stored for ${m.subject ?? "this subject"} ${cls}. Do NOT guess which topics belong to this class or term and do NOT borrow topics from other classes. ` +
      `If the teacher listed the topics, use exactly those. Otherwise start the document with the line: "> Topic order not verified against the NCDC syllabus. Please check before use." and keep to topics you are certain belong to ${cls}.`;
  }
  const planners = m.rows.filter((r) => r.topic_code === "PLANNER");
  const byTerm = new Map<string, CurriculumRow[]>();
  for (const r of m.rows.filter((x) => x.topic_code !== "PLANNER")) {
    const k = `${CLASS_NAME[r.class] ?? r.class} ${r.term ? `Term ${r.term}` : "(term not specified in the syllabus)"}`;
    if (!byTerm.has(k)) byTerm.set(k, []);
    byTerm.get(k)!.push(r);
  }
  let list = "";
  for (const [k, rs] of byTerm) {
    list += `\n${k}:\n`;
    for (const r of rs) {
      // full detail only where it is needed, so the request stays small enough for free limits
      const inScope = m.focus ? m.focusAll.includes(r) : (!m.term || r.term === m.term);
      list += `- ${topicLabel(r)}: ${r.topic}${r.periods ? ` (${r.periods} periods)` : ""}`;
      const examScope = docType === "exam" || docType === "marking_guide" ? (m.focusAll.length ? m.focusAll.includes(r) : (!m.term || r.term === m.term) && r.class === m.classCode) : true;
      if (inScope && examScope && r.sub_topics && (docType || m.term)) list += `\n  Sub-topics: ${r.sub_topics}`;
      if (inScope && docType && docType !== "exam" && docType !== "marking_guide" && r.competency && (m.term || m.focus || docType !== "scheme_of_work")) list += `\n  Competency: ${r.competency}`;
      list += "\n";
    }
  }
  const src = m.rows[0].source_title ? `Source: ${m.rows[0].source_title}${m.rows[0].source_url ? ` (${m.rows[0].source_url})` : ""}` : "";
  let rules = "";
  if (docType === "scheme_of_work") {
    rules = m.term
      ? `This scheme of work is for ${CLASS_NAME[m.classCode!]} Term ${m.term}. Cover EXACTLY the topics listed under "${CLASS_NAME[m.classCode!]} Term ${m.term}", in that order, with their sub-topics and periods. Do not add topics from any other class or term.`
      : `No term was given: cover the whole year's topics for ${CLASS_NAME[m.classCode!]} in the order listed, grouped by term. Do not add topics from any other class.`;
    rules += " Use the competency wording above. Spread the periods realistically over the weeks.";
  } else if (docType === "lesson_plan" || docType === "notes") {
    const named = m.focusAll.map((f) => `${topicLabel(f)}: ${f.topic}${f.term ? ` (Term ${f.term})` : ""}`).join(" and ");
    rules = m.focusAll.length > 1 && docType === "notes"
      ? `These notes cover ${named} (${CLASS_NAME[m.classCode!]}). Give each topic its own main section, in this order. Organise each section by that topic's learning outcomes (a, b, c ...) below, use its competency, and cover every learning outcome.`
      : m.focus
      ? `This ${docType.replace("_", " ")} belongs to ${topicLabel(m.focus)}: ${m.focus.topic} (${CLASS_NAME[m.classCode!]}${m.focus.term ? `, Term ${m.focus.term}` : ""}). Use its competency and learning outcomes below; write the learning outcomes in the syllabus wording${docType === "notes" ? " and cover every learning outcome" : ""}.`
      : `Place this ${docType.replace("_", " ")} inside the correct topic from the list above. If the requested content is not in ${CLASS_NAME[m.classCode!]}'s list, say which class it belongs to only if you are certain; otherwise note: "> Check this topic against the NCDC syllabus."`;
  } else if (docType === "exam" || docType === "marking_guide") {
    rules = `Assess only topics from the list above${m.term ? ` up to and including Term ${m.term}` : ""}${m.focus ? `, focusing on ${m.focus.topic}` : ""}. Base every item on the learning outcomes of those topics.`;
  }
  if (!docType) {
    rules = `If the teacher's question is about the topics, order or terms of ${CLASS_NAME[m.classCode!]} ${m.subject}, answer ONLY from this list. Never place a topic in a different class or term.`;
    return `\n\n=== OFFICIAL NCDC SYLLABUS: ${m.subject}, ${cls} (authoritative) ===\n${src}\n${list}\nRULES: ${rules}`;
  }
  // Subjects taught as parallel strands week by week (e.g. A-level Literature): give the official planner itself.
  let plannerText = "";
  if (planners.length) {
    const chosen = m.term ? planners.filter((p) => p.term === m.term) : planners;
    const per = m.term ? 9000 : 3500;
    plannerText = chosen.map((p) => `\n--- ${CLASS_NAME[m.classCode!]}${p.term ? ` Term ${p.term}` : ""} (week-by-week planner, copied from the syllabus) ---\n${(p.details ?? "").slice(0, per)}`).join("\n");
    if (!list.trim()) list = "\n(This subject is organised week by week; follow the planner below exactly.)";
  }
  let detail = "";
  const withDetail = (m.focusAll.length ? m.focusAll : m.focus ? [m.focus] : []).filter((f) => f.details);
  const each = Math.floor((docType === "notes" ? 5000 : docType === "exam" || docType === "marking_guide" ? 1200 : 6000) / Math.max(1, withDetail.length));
  const squeeze = (t: string) => t.replace(/[ \t]*\n[ \t]*•[ \t]*\n?/g, "\n• ").replace(/\n{2,}/g, "\n").replace(/[ \t]{2,}/g, " ").replace(/\n• (?=\n|$)/g, "");
  for (const f of withDetail) detail += `\n\n=== SYLLABUS DETAIL FOR ${topicLabel(f).toUpperCase()}: ${f.topic.toUpperCase()} (learning outcomes, suggested activities, assessment) ===\n${squeeze(f.details!).slice(0, each)}`;
  return `\n\n=== OFFICIAL NCDC SYLLABUS: ${m.subject}, ${cls} (authoritative, overrides your own knowledge) ===\n${src}\n${list}${plannerText}\nRULES: ${rules}${detail}`;
}

function buildSystem(
  template: { structure: string; example: string } | null,
  chunks: Array<{ title: string; content: string; page_number: number | null; curriculum_version: string | null }>
) {
  let s = BASE_SYSTEM;
  if (template) {
    s += `\n\n=== FORMAT TEMPLATE (follow exactly) ===\n${template.structure}\n\n=== MODEL EXAMPLE (copy the layout and level of detail, NEVER copy its content or its subject) ===\n${template.example}`;
  }
  if (chunks.length) {
    const ctx = chunks.map((c, i) =>
      `[${i + 1}] ${c.title}${c.curriculum_version ? " (" + c.curriculum_version + ")" : ""}${c.page_number ? ", p." + c.page_number : ""}\n${c.content}`
    ).join("\n\n");
    s += `\n\n=== OFFICIAL CURRICULUM EXTRACTS (use only the parts relevant to this request; ignore the rest) ===\n${ctx}`;
  }
  return s;
}

// ---- Streaming (server-sent events) ---------------------------------------
async function openGeminiStream(apiKey: string, system: string, prompt: string, history: Msg[], isDocument: boolean) {
  const contents = [
    ...history.slice(-12).map((m) => ({ role: m.role === "assistant" ? "model" : "user", parts: [{ text: m.content }] })),
    { role: "user", parts: [{ text: prompt }] }
  ];
  const response = await fetch("https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:streamGenerateContent?alt=sse", {
    method: "POST",
    headers: { "Content-Type": "application/json", "x-goog-api-key": apiKey },
    body: JSON.stringify({
      systemInstruction: { parts: [{ text: system }] },
      contents,
      generationConfig: {
        temperature: isDocument ? 0.3 : 0.5,
        maxOutputTokens: isDocument ? 24000 : 8192,
        thinkingConfig: { thinkingBudget: isDocument ? 1024 : 0 }
      }
    }),
    signal: AbortSignal.timeout(140000)
  });
  if (!response.ok) {
    const d = await response.json().catch(() => ({}));
    throw new Error(d?.error?.message || `Gemini request failed (${response.status})`);
  }
  if (!response.body) throw new Error("Gemini returned no stream.");
  const reader = response.body.getReader();
  const decoder = new TextDecoder();
  let buffer = "";
  async function* deltas(): AsyncGenerator<string> {
    while (true) {
      const { value, done } = await reader.read();
      if (done) break;
      buffer += decoder.decode(value, { stream: true });
      let idx: number;
      while ((idx = buffer.indexOf("\n")) >= 0) {
        const line = buffer.slice(0, idx).trimEnd();
        buffer = buffer.slice(idx + 1);
        if (!line.startsWith("data:")) continue;
        const payload = line.slice(5).trim();
        if (!payload || payload === "[DONE]") continue;
        try {
          const j = JSON.parse(payload);
          const t = j?.candidates?.[0]?.content?.parts?.map((p: { text?: string }) => p.text ?? "").join("") ?? "";
          if (t) yield t;
        } catch (_) { /* ignore a partial or non-JSON line */ }
      }
    }
  }
  const it = deltas();
  const first = await it.next();
  if (first.done) throw new Error("Gemini returned an empty response.");
  return { first: first.value as string, it };
}

function sseResponse(first: string, it: AsyncIterator<string> | null, meta: Record<string, unknown>) {
  const enc = new TextEncoder();
  const body = new ReadableStream({
    async start(controller) {
      const send = (o: unknown) => controller.enqueue(enc.encode(`data: ${JSON.stringify(o)}\n\n`));
      try {
        send({ t: first });
        if (it) {
          while (true) {
            const n = await it.next();
            if (n.done) break;
            send({ t: n.value });
          }
        }
        send({ done: true, ...meta });
      } catch (e) {
        console.error("mwalimu-ai stream interrupted", e);
        send({ error: "The answer was interrupted. Please try again." });
      }
      controller.close();
    },
    cancel() { try { it?.return?.(undefined); } catch (_) { /* ignore */ } }
  });
  return new Response(body, {
    headers: {
      ...corsHeaders,
      "Content-Type": "text/event-stream; charset=utf-8",
      "Cache-Control": "no-cache, no-transform",
      "X-Accel-Buffering": "no"
    }
  });
}

const CF_MODELS = ["@cf/meta/llama-3.3-70b-instruct-fp8-fast", "@cf/meta/llama-3.1-8b-instruct"];
async function callCloudflare(token: string, accountId: string, system: string, prompt: string, history: Msg[]) {
  const errors: string[] = [];
  for (const model of CF_MODELS) {
    try {
      const answer = await callCloudflareModel(model, token, accountId, system, prompt, history);
      return { answer, model };
    } catch (e) {
      errors.push(`${model}: ${e instanceof Error ? e.message : "failed"}`);
    }
  }
  throw new Error(errors.join(" | "));
}
async function callCloudflareModel(model: string, token: string, accountId: string, system: string, prompt: string, history: Msg[]) {
  const response = await fetch(`https://api.cloudflare.com/client/v4/accounts/${accountId}/ai/run/${model}`, {
    method: "POST",
    headers: { Authorization: `Bearer ${token}`, "Content-Type": "application/json" },
    body: JSON.stringify({
      messages: [
        { role: "system", content: system },
        ...history.slice(-8).map((m) => ({ role: m.role === "assistant" ? "assistant" : "user", content: m.content })),
        { role: "user", content: prompt }
      ],
      max_tokens: 4096,
      temperature: 0.3
    }),
    signal: AbortSignal.timeout(58000)
  });
  const data = await response.json();
  if (!response.ok || data?.success === false) {
    throw new Error(data?.errors?.map((e: { message?: string }) => e.message).join("; ") || `Cloudflare request failed (${response.status})`);
  }
  const answer = data?.result?.response ?? data?.result?.choices?.[0]?.message?.content;
  if (!answer) throw new Error("Cloudflare returned an empty response.");
  return answer;
}

// ---- Free AI providers ------------------------------------------------------
// Tried in order. A provider without a key is skipped; one that is rate-limited or
// refuses is "cooled down" for a while so later requests skip it quickly.
class ProviderError extends Error {
  status: number;
  retryAfter: number;
  constructor(message: string, status = 0, retryAfter = 0) {
    super(message);
    this.status = status;
    this.retryAfter = retryAfter;
  }
}

type Want = { desired: number; minimum: number };
type OpenArgs = { system: string; prompt: string; history: Msg[]; isDocument: boolean; want: Want };
type Opened = { first: string; it: AsyncIterator<string> | null; model?: string; limits?: Record<string, string> };
type Provider = {
  label: string;
  provider: string;
  model: string;
  keyName: string;
  open: (a: OpenArgs) => Promise<Opened>;
};

function outputWanted(docType: DocType | null): Want {
  if (!docType) return { desired: 2048, minimum: 512 };
  if (docType === "scheme_of_work") return { desired: 8000, minimum: 4500 };
  return { desired: 6000, minimum: 3500 };
}

const cooldownUntil = new Map<string, number>();
function noteFailure(p: Provider, e: unknown) {
  if (!(e instanceof ProviderError)) return;
  let seconds = 0;
  if (e.status === 429) seconds = Math.min(3600, Math.max(20, e.retryAfter || 60));
  else if ([401, 402, 403, 404].includes(e.status)) seconds = 600; // bad key, no access or unknown model
  if (seconds) cooldownUntil.set(p.label, Date.now() + seconds * 1000);
}
function whySkip(p: Provider, ..._rest: unknown[]): string {
  if (p.keyName && !Deno.env.get(p.keyName)) return `${p.keyName} is not set`;
  const until = cooldownUntil.get(p.label) ?? 0;
  if (until > Date.now()) return `cooling down for ${Math.ceil((until - Date.now()) / 1000)}s`;
  return "";
}

// Rough token count (about 3.2 characters per token for English with Markdown).
const estTokens = (chars: number) => Math.ceil(chars / 3.2) + 40;

function buildMessages(system: string, prompt: string, history: Msg[], maxInputTokens = Infinity) {
  let h = history.slice(-12);
  const size = (arr: Msg[]) => estTokens(system.length + prompt.length + arr.reduce((n, m) => n + m.content.length + 8, 0));
  while (h.length && size(h) > maxInputTokens) h = h.slice(1); // drop the oldest messages first
  return {
    messages: [
      { role: "system", content: system },
      ...h.map((m) => ({ role: m.role === "assistant" ? "assistant" : "user", content: m.content })),
      { role: "user", content: prompt }
    ],
    inputTokens: size(h)
  };
}

const FIRST_TOKEN_MS = 25000;
const WHOLE_ANSWER_MS = 140000;

// Opens an OpenAI-style streaming chat request and waits for the first piece of text.
async function openChatStream(
  url: string,
  key: string,
  model: string,
  body: Record<string, unknown>,
  extraHeaders: Record<string, string> = {}
): Promise<Opened> {
  const ctrl = new AbortController();
  const whole = setTimeout(() => ctrl.abort(), WHOLE_ANSWER_MS);
  const firstTimer = setTimeout(() => ctrl.abort(), FIRST_TOKEN_MS);
  const cleanup = () => { clearTimeout(whole); clearTimeout(firstTimer); };
  let response: Response;
  try {
    response = await fetch(url, {
      method: "POST",
      headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json", ...extraHeaders },
      body: JSON.stringify({ model, stream: true, ...body }),
      signal: ctrl.signal
    });
  } catch (e) {
    cleanup();
    throw new ProviderError(ctrl.signal.aborted ? "no answer in time" : `network error: ${e instanceof Error ? e.message : e}`);
  }
  if (!response.ok || !response.body) {
    cleanup();
    const text = await response.text().catch(() => "");
    let msg = text.slice(0, 300);
    try { const d = JSON.parse(text); msg = d?.error?.message || d?.message || d?.detail || msg; } catch (_) { /* not JSON */ }
    const retry = Number(response.headers.get("retry-after")) || 0;
    throw new ProviderError(`HTTP ${response.status}: ${typeof msg === "string" ? msg : JSON.stringify(msg)}`, response.status, retry);
  }
  const reader = response.body.getReader();
  const decoder = new TextDecoder();
  async function* deltas(): AsyncGenerator<string> {
    let buffer = "";
    try {
      while (true) {
        const { value, done } = await reader.read();
        if (done) break;
        buffer += decoder.decode(value, { stream: true });
        let idx: number;
        while ((idx = buffer.indexOf("\n")) >= 0) {
          const line = buffer.slice(0, idx).trim();
          buffer = buffer.slice(idx + 1);
          if (!line.startsWith("data:")) continue;
          const payload = line.slice(5).trim();
          if (!payload || payload === "[DONE]") continue;
          let j: any;
          try { j = JSON.parse(payload); } catch (_) { continue; }
          if (j?.error) throw new ProviderError(`stream error: ${j.error.message ?? JSON.stringify(j.error)}`, Number(j.error.code) || 0);
          const choice = j?.choices?.[0];
          const t = choice?.delta?.content;
          if (typeof t === "string" && t) yield t;
          if (choice?.finish_reason === "length") console.warn("mwalimu-ai answer reached the length limit", JSON.stringify({ model }));
        }
      }
    } finally {
      cleanup();
      try { reader.cancel(); } catch (_) { /* ignore */ }
    }
  }
  const it = deltas();
  let first: IteratorResult<string>;
  try {
    first = await it.next();
  } catch (e) {
    cleanup();
    if (e instanceof ProviderError) throw e;
    throw new ProviderError(ctrl.signal.aborted ? "no answer in time" : `stream failed: ${e instanceof Error ? e.message : e}`);
  }
  if (first.done || !first.value) { cleanup(); throw new ProviderError("empty answer"); }
  clearTimeout(firstTimer);
  const limits: Record<string, string> = {};
  for (const [k, v] of response.headers) if (k.startsWith("x-ratelimit-")) limits[k.slice(12)] = v;
  return { first: first.value, it, limits };
}

// Groq's free plan limits tokens per minute, and the request size (question + room for the answer)
// must fit inside that limit, so the answer length is fitted to what is left.
function groq(model: string, tpm: number, extra: Record<string, unknown> = {}): Provider {
  return {
    label: `groq/${model}`, provider: "groq", model, keyName: "GROQ_API_KEY",
    open: async ({ system, prompt, history, isDocument, want }) => {
      const { messages, inputTokens } = buildMessages(system, prompt, history, tpm - want.minimum - 150);
      const room = tpm - inputTokens - 150;
      if (room < want.minimum) throw new ProviderError(`request too large for the free limit (${inputTokens} tokens in)`, 413);
      return openChatStream("https://api.groq.com/openai/v1/chat/completions", Deno.env.get("GROQ_API_KEY")!, model, {
        messages,
        max_completion_tokens: Math.min(want.desired, room),
        temperature: isDocument ? 0.3 : 0.5,
        ...extra
      });
    }
  };
}

function mistral(model: string): Provider {
  return {
    label: `mistral/${model}`, provider: "mistral", model, keyName: "MISTRAL_API_KEY",
    open: ({ system, prompt, history, isDocument, want }) =>
      openChatStream("https://api.mistral.ai/v1/chat/completions", Deno.env.get("MISTRAL_API_KEY")!, model, {
        messages: buildMessages(system, prompt, history).messages,
        max_tokens: want.desired,
        temperature: isDocument ? 0.3 : 0.5
      })
  };
}

function openrouter(model: string): Provider {
  return {
    label: `openrouter/${model}`, provider: "openrouter", model, keyName: "OPENROUTER_API_KEY",
    open: ({ system, prompt, history, isDocument, want }) =>
      openChatStream("https://openrouter.ai/api/v1/chat/completions", Deno.env.get("OPENROUTER_API_KEY")!, model, {
        messages: buildMessages(system, prompt, history).messages,
        max_tokens: want.desired,
        temperature: isDocument ? 0.3 : 0.5
      }, { "HTTP-Referer": "https://mwalimu.site", "X-Title": "Mwalimu AI" })
  };
}

// Cloudflare Workers AI through its OpenAI-compatible endpoint (free daily allowance on the same account).
function cloudflareChat(model: string, extra: Record<string, unknown> = {}): Provider {
  return {
    label: `cloudflare/${model}`, provider: "cloudflare", model, keyName: "CLOUDFLARE_API_TOKEN",
    open: ({ system, prompt, history, isDocument, want }) =>
      openChatStream(`https://api.cloudflare.com/client/v4/accounts/${Deno.env.get("CLOUDFLARE_ACCOUNT_ID") ?? ""}/ai/v1/chat/completions`,
        Deno.env.get("CLOUDFLARE_API_TOKEN")!, model, {
          messages: buildMessages(system, prompt, history).messages,
          max_tokens: Math.max(want.desired, 6000),
          temperature: isDocument ? 0.3 : 0.5,
          ...extra
        })
  };
}

const geminiProvider: Provider = {
  label: "gemini/gemini-2.5-flash", provider: "gemini", model: "gemini-2.5-flash", keyName: "GEMINI_API_KEY",
  open: async ({ system, prompt, history, isDocument }) => {
    try {
      return await openGeminiStream(Deno.env.get("GEMINI_API_KEY")!, system, prompt, history, isDocument);
    } catch (e) {
      const msg = e instanceof Error ? e.message : "request failed";
      // "free tier is not available" / billing errors: do not retry Gemini for a while
      throw new ProviderError(msg, /billing|free tier|permission|denied/i.test(msg) ? 403 : 0);
    }
  }
};

const cloudflareProvider: Provider = {
  label: "cloudflare", provider: "cloudflare", model: CF_MODELS[0], keyName: "CLOUDFLARE_API_TOKEN",
  open: async ({ system, prompt, history }) => {
    const cf = await callCloudflare(Deno.env.get("CLOUDFLARE_API_TOKEN")!, Deno.env.get("CLOUDFLARE_ACCOUNT_ID") ?? "", system, prompt, history);
    return { first: cf.answer, it: null, model: cf.model };
  }
};

// Strongest first. Each step down is used only when every model above it is unavailable,
// out of free allowance or slow to start.
function providerChain(): Provider[] {
  return [
    groq("openai/gpt-oss-120b", 8000, { reasoning_effort: "low", include_reasoning: false }),    // 1. GPT-OSS 120B (Groq)
    cloudflareChat("@cf/openai/gpt-oss-120b", { reasoning_effort: "low" }),                    // 2. GPT-OSS 120B (Cloudflare Workers AI)
    openrouter("openai/gpt-oss-120b:free"),                                                     // 3. GPT-OSS 120B (OpenRouter)
    geminiProvider,                                                                             // 3. Gemini 2.5 Flash (needs Google billing)
    mistral("mistral-large-latest"),                                                            // 4. Mistral Large
    groq("qwen/qwen3.6-27b", 8000, { reasoning_format: "hidden" }),                             // 5. Qwen 3.6 27B (Groq)
    mistral("mistral-small-latest"),                                                            // 6. Mistral Small
    openrouter("meta-llama/llama-3.3-70b-instruct:free"),                                       // 7. Llama 3.3 70B (OpenRouter)
    cloudflareProvider                                                                          // 8. Llama 3.3 70B, then Llama 3.1 8B (Cloudflare)
  ];
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);

  let userId = "";
  let quotaEvent = 0;
  try {
    // 1. Must be a real signed-in user (the public site key alone is not enough).
    const auth = req.headers.get("Authorization") || "";
    if (!auth.startsWith("Bearer ")) return json({ error: "Please sign in to use Mwalimu AI." }, 401);
    const user = await getUser(auth);
    if (!user) return json({ error: "Please sign in to use Mwalimu AI." }, 401);
    userId = user.id;
    const role = user?.app_metadata?.role;
    const isAdmin = role === "admin" || role === "super_admin" || user?.app_metadata?.is_admin === true;

    // 2. Read and validate the request.
    const body = await req.json();
    const task = String(body.task ?? body.action ?? "chat").toLowerCase();
    const message = String(body.message ?? body.prompt ?? body.input ?? "").trim();
    const history: Msg[] = Array.isArray(body.messages)
      ? body.messages
          .filter((m: any) => m && ["user", "assistant"].includes(m.role) && typeof (m.content ?? m.text) === "string")
          .map((m: any) => ({ role: m.role, content: String(m.content ?? m.text).slice(0, 12000) }))
      : [];
    if (!message) return json({ error: "Please enter a message or topic." }, 400);
    if (message.length > 30000) return json({ error: "Your request is too long. Please shorten it." }, 413);

    // 3. Request limit per teacher: at most N requests in any rolling window (admins are not limited).
    if (!isAdmin) {
      const { limit, hours } = await getLimitSettings();
      const q = await consumeQuota(userId, limit, hours);
      if (!q.ok) {
        const when = kampalaTime(q.reset_at);
        return json({
          error: `You have used all ${limit} Mwalimu AI requests allowed in ${hours} hours.${when ? ` You can ask again from ${when} (Kampala time).` : " Please try again later."}`,
          code: "daily_limit_reached",
          limit,
          window_hours: hours,
          reset_at: q.reset_at
        }, 429);
      }
      quotaEvent = Number(q.event_id) || 0;
    }

    // 4. Work out the document type, template and curriculum extracts.
    const docType = detectDocType(task, message);
    const levelGroup = detectLevelGroup(message, body.level, body.classLevel);
    const [template, chunks, curriculum] = await Promise.all([
      // notes follow the NOTES DEPTH layout instead of a stored template (keeps the prompt within free limits)
      // exams follow the EXAM PAPER RULES (UNEB formats) instead of the stored template
      docType && docType !== "notes" && docType !== "exam" ? loadTemplate(docType, levelGroup) : Promise.resolve(null),
      docType ? retrieveCurriculum(message) : Promise.resolve([]),
      matchCurriculum(message, body, docType)
    ]);

    const context = [
      body.level ? `Education level: ${String(body.level)}` : "",
      body.classLevel ? `Class: ${String(body.classLevel)}` : "",
      body.subject ? `Subject: ${String(body.subject)}` : "",
      body.topic ? `Topic: ${String(body.topic)}` : "",
      body.term ? `Term: ${String(body.term)}` : "",
      body.duration ? `Duration: ${String(body.duration)}` : "",
      body.schoolYear ? `School year: ${String(body.schoolYear)}` : ""
    ].filter(Boolean).join("\n");
    const depth = docType === "notes" ? notesDepth(message) : null;
    const examClass = docType === "exam" ? detectClass(message, body.classLevel as string | undefined) : null;
    const examGuide = docType !== "exam" ? ""
      : levelGroup === "primary"
      ? primaryExamInstructions(examClass, curriculum?.subject ?? null, message) + "\n"
      : examInstructions(examClass, curriculum?.subject ?? null, await loadExamFormat(curriculum?.subject ?? null, examClass), message) + "\n";
    // Dates matter for schemes of work and exam headers ("next term", "end of term two 2027").
    const cal = termCalendar();
    const rel = relativeTerm(message);
    const calendar = `Today (Kampala): ${cal.today}. ${cal.current ? `Schools are in Term ${cal.current}.` : "Schools are on the long holiday; the next school year starts with Term 1 in February."} "This term" = Term ${cal.thisTerm} ${cal.thisYear}; "next term" = Term ${cal.next} ${cal.nextYear}.` +
      (rel ? ` The teacher said "${rel.phrase}": this means Term ${rel.term} of ${rel.year}; use that term and year in the document.` : "");
    const notesGuide = depth ? notesInstructions(depth, detectClass(message, body.classLevel as string | undefined), levelGroup) + "\n" : "";
    const prompt = `${docType ? `Document requested: ${docType.replace(/_/g, " ")}${depth ? ` (${depth === "assessment" ? "detailed notes with a full assessment" : depth + " notes"})` : ""}. ${depth ? "Follow the NOTES DEPTH layout below exactly" : examGuide ? "Follow the EXAM PAPER RULES and the official format below exactly" : "Follow the FORMAT TEMPLATE exactly"}.\n${notesGuide}${examGuide}` : ""}${docType || rel ? `\nSchool calendar: ${calendar}\n` : ""}${context ? `\nProvided context:\n${context}\n` : ""}\nTeacher's request:\n${depth ? message.replace(/\s*Align with the relevant Ugandan curriculum and organise the notes[^.]*\./i, "").replace(/\s*Additional instructions: None\./i, "") : message}`;
    const system = buildSystem(template, chunks) + curriculumBlock(curriculum, docType);
    const isDocument = Boolean(docType);
    const rag = { enabled: chunks.length > 0, mode: chunks.length ? "curriculum" : "no-extracts", chunks: chunks.length };
    const sources = chunks.map((c: any) => ({ title: c.title, page: c.page_number, version: c.curriculum_version }));

    // 5. Ask the AI. Free providers are tried in order; the first one that starts answering wins.
    const wantStream = body.stream === true;
    const metaBase = { doc_type: docType, notes_depth: depth, rag, sources };
    const failures: string[] = [];
    const want = depth === "brief" ? { desired: 3000, minimum: 1800 } : depth === "assessment" ? { desired: 8000, minimum: 3700 } : outputWanted(docType);
    for (const p of providerChain()) {
      const skip = whySkip(p);
      if (skip) { failures.push(`${p.label}: ${skip}`); continue; }
      try {
        const opened = await p.open({ system, prompt, history, isDocument, want });
        const meta = { provider: p.provider, model: opened.model ?? p.model, ...metaBase };
        const log = { ...meta, rag: undefined, sources: undefined, stream: wantStream, template: Boolean(template), extracts: chunks.length, curriculum: curriculum ? { subject: curriculum.subject, class: curriculum.classCode, term: curriculum.term, topics: curriculum.rows.length, focus: curriculum.focusAll.length ? curriculum.focusAll.map((f) => f.topic) : (curriculum.focus?.topic ?? null), note: curriculum.note } : null, limits: opened.limits, skipped: failures };
        if (failures.length) console.warn("mwalimu-ai answered after skipping providers", JSON.stringify(log));
        else console.log("mwalimu-ai answered", JSON.stringify(log));
        if (wantStream) return sseResponse(opened.first, opened.it, meta);
        let text = opened.first;
        if (opened.it) while (true) { const n = await opened.it.next(); if (n.done) break; text += n.value; }
        return json({ ok: true, text, response: text, ...meta });
      } catch (e) {
        noteFailure(p, e);
        failures.push(`${p.label}: ${(e instanceof Error ? e.message : "request failed").slice(0, 200)}`);
      }
    }
    if (quotaEvent) await refundQuota(userId, quotaEvent);
    console.error("mwalimu-ai all providers failed", failures);
    return json({ error: "Mwalimu AI could not answer just now. Please try again in a moment. This request was not counted against your daily limit." }, 503);
  } catch (e) {
    if (quotaEvent && userId) await refundQuota(userId, quotaEvent);
    console.error("mwalimu-ai error", e);
    return json({ error: "Something went wrong. Please try again." }, 500);
  }
});