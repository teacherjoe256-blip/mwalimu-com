// /resources/:slug serves two kinds of page, both rendered live from Supabase so new uploads
// appear automatically:
//   • item pages   /resources/<title>-<uuid>       one per resource, LearningResource data
//   • topic hubs   /resources/senior-6              everything for a class
//                  /resources/senior-6-chemistry    everything for a class + subject
//   • level pages  /resources/primary               everything for primary or secondary
//                  /resources/primary-lesson-plans  one resource type at one level
//   • stage pages  /resources/a-level-biology        a subject across S5–S6 (or S1–S4)
//                  /resources/a-level-biology-notes  one resource type in that subject
//     (level pages are the crawlable versions of the menu's /resources?level=…&category=… filter links)
// Hubs are what rank for broad searches like "Senior 6 Chemistry" or "UACE chemistry papers".
import {
  SITE, ORG, db, slugFor, idFromSlug, esc, oneLine, clip, niceDate, isoDate,
  page, htmlResponse, redirect, notFound, errorPage,
} from '../_lib/site.js';
import { CLASSES, STAGES, STAGE_MIN, stageOf, classInfo, classFromSlug, subjectSlug, hubPath, searchNames } from '../_lib/curriculum.js';

const FIELDS = 'id,level,class_level,subject,term,resource_type,title,description,file_name,mime_type,file_size_bytes,created_at,updated_at';
const LIST_FIELDS = 'id,level,class_level,subject,term,resource_type,title,description,created_at,updated_at';

export const CATEGORY = {
  'schemes-of-work': ['Scheme of Work', 'Schemes of Work'],
  'lesson-plans': ['Lesson Plan', 'Lesson Plans'],
  notes: ['Notes', 'Notes & Learning Materials'],
  exercises: ['Worksheet', 'Exercises & Worksheets'],
  tests: ['Exam Paper', 'Tests & Examinations'],
  other: ['Teaching Resource', 'Other'],
};
const TYPE_ORDER = ['tests', 'notes', 'schemes-of-work', 'lesson-plans', 'exercises', 'other'];

// URL words for each resource type on the level pages, chosen to match how teachers search
// ("primary exam papers", "secondary schemes of work"). 'other' has no page of its own.
export const TYPE_SLUG = {
  'schemes-of-work': 'schemes-of-work', 'lesson-plans': 'lesson-plans', notes: 'notes',
  exercises: 'worksheets', tests: 'exam-papers',
};
const TYPE_TITLE = {
  'schemes-of-work': 'Schemes of Work', 'lesson-plans': 'Lesson Plans', notes: 'Notes',
  exercises: 'Worksheets & Exercises', tests: 'Exam Papers',
};
export const LEVELS = {
  primary: { name: 'Primary', range: 'P1 to P7', classes: CLASSES.filter(c => c[0] === 'P'), exams: 'PLE' },
  secondary: { name: 'Secondary', range: 'S1 to S6', classes: CLASSES.filter(c => c[0] === 'S'), exams: 'UCE & UACE' },
};
export function levelPath(level, type) {
  return '/resources/' + level + (type ? '-' + TYPE_SLUG[type] : '');
}
export function stagePath(stage, subject, type) {
  return `/resources/${stage.slug}-${subjectSlug(subject)}${type ? '-' + TYPE_SLUG[type] : ''}`;
}
// Every stage page with enough resources to be worth indexing, biggest first. `type` is '' on subject pages.
export function stagePages(rows) {
  const pages = new Map();
  for (const r of rows) {
    const stage = stageOf(r.class_level);
    if (!stage || !r.subject) continue;
    for (const type of ['', ...(TYPE_SLUG[r.resource_type] ? [r.resource_type] : [])]) {
      const path = stagePath(stage, r.subject, type);
      const p = pages.get(path) || { path, stage, subject: r.subject, type, count: 0, newest: '', label: `${stage.name} ${r.subject}${type ? ' ' + TYPE_TITLE[type] : ''}` };
      p.count++;
      const mod = r.updated_at || r.created_at || '';
      if (mod > p.newest) p.newest = mod;
      pages.set(path, p);
    }
  }
  // A type page holding everything the subject has would only duplicate the subject page.
  return [...pages.values()].filter(p => p.count >= STAGE_MIN && !(p.type && p.count === pages.get(stagePath(p.stage, p.subject)).count))
    .sort((a, b) => b.count - a.count);
}
const typeOf = r => (CATEGORY[r.resource_type] ? r.resource_type : 'other');
const levelOf = r => {
  const l = String(r.level || '').toLowerCase();
  if (l === 'primary' || l === 'secondary') return l;
  const info = classInfo(r.class_level);
  return info ? (info.primary ? 'primary' : 'secondary') : '';
};

const FORMAT = { pdf: 'PDF', doc: 'Word', docx: 'Word', ppt: 'PowerPoint', pptx: 'PowerPoint', xls: 'Excel', xlsx: 'Excel', jpg: 'image', jpeg: 'image', png: 'image' };

export function termLabel(term) {
  return term ? String(term).replace('-', ' ').replace(/\b\w/g, c => c.toUpperCase()) : '';
}

function sizeLabel(bytes) {
  const n = Number(bytes || 0);
  if (!n) return '';
  return n >= 1048576 ? (n / 1048576).toFixed(1) + ' MB' : Math.max(1, Math.round(n / 1024)) + ' KB';
}

/* ---------- Clean titles ---------- */

// Phone numbers and long ID numbers that come in with uploaded file names.
const PHONE = /(?:\+?256[\s-]?|\b0)7\d{2}[\s-]?\d{3}[\s-]?\d{3}\b|\b\d{9,}\b/g;
const ACRONYMS = new Set(['uace', 'uce', 'ple', 'uneb', 'ncdc', 'bot', 'mot', 'eot', 'cre', 'ire', 'sst', 'ict', 'gp', 'pe', 're', 'mtc', 'jjeb', 'utec', 'wakissha', 'wakisha', 'ug', 'ii', 'iii', 'iv']);
const EXAMS = new Set(['uace', 'uce', 'ple', 'uneb', 'ncdc']);
const SMALL = new Set(['a', 'an', 'and', 'of', 'for', 'in', 'on', 'the', 'to', 'by', 'at', 'with', 'or']);

// "biology paper 1 UACE Mock 2026 0751341896" → "Biology Paper 1 UACE Mock 2026".
// Only all-lowercase words are re-cased, so titles someone typed carefully are kept as they are.
export function cleanTitle(title) {
  const raw = oneLine(title);
  let t = raw.replace(/\.(pdf|docx?|pptx?|xlsx?)$/i, '').replace(PHONE, ' ').replace(/[_]+/g, ' ')
    .replace(/\s*\(\d\)\s*$/, '').replace(/\s{2,}/g, ' ').replace(/^[\s\-–.,:;]+|[\s\-–.,:;(]+$/g, '').replace(/\(\s*\)/g, '').trim();
  if (!t) return raw;
  t = t.split(' ').map((w, i) => {
    if (EXAMS.has(w.toLowerCase())) return w.toUpperCase();
    if (w !== w.toLowerCase() || !/[a-z]/.test(w)) return w;
    if (ACRONYMS.has(w)) return w.toUpperCase();
    if (/^[ps]\d$/.test(w)) return w.toUpperCase();
    if (i > 0 && SMALL.has(w)) return w;
    return w.charAt(0).toUpperCase() + w.slice(1);
  }).join(' ');
  return t;
}

// The Telegram uploader fills in "Tests and examinations for Senior 6 Biology." when no
// description is given. That says nothing the page doesn't already say, so treat it as empty.
function isBoilerplate(desc) {
  return !desc || /^[A-Za-z ,&/]+ for (Primary|Senior|P\d|S\d)[^.]*\.?$/i.test(desc) && desc.length < 90;
}

// Facts that can be read off the title itself, e.g. "Paper 1", "Mock", "2026", "Marking guide".
function titleFacts(title) {
  const t = ' ' + String(title || '').toLowerCase().replace(/[_\-]+/g, ' ') + ' ';
  const facts = [];
  const paper = t.match(/\b(?:paper|pp|p)\s?([1-6])\b/) && /paper|\bpp?\s?[1-6]\b/.test(t) ? t.match(/\b(?:paper|pp|p)\s?([1-6])\b/)
    : t.match(/\b(?:bio|biology|chem|chemistry|phy|physics|math|maths|mathematics|mtc|ict|geog|geography|hist|history|econ|economics|ent|entrep|gp|agric|lit|cre|ire|eng|english)\s?([1-6])\b/);
  if (paper) facts.push(['Paper', 'Paper ' + paper[1]]);
  const kinds = [
    [/\bmocks?\b/, 'Mock examination'], [/\bseminar\b/, 'Seminar paper'], [/holiday (package|work)|\bholiday\b/, 'Holiday package'],
    [/beginning of term|\bbot\b|\bb\.o\.t\b/, 'Beginning of term test'], [/mid ?term|\bmot\b|\bm\.o\.t\b/, 'Mid-term test'],
    [/end of (term|year)|\beot\b|\be\.o\.t\b/, 'End of term exam'], [/past paper|\buneb\b/, 'UNEB past paper'],
    [/revision|\brevise\b/, 'Revision questions'], [/pre ?mock/, 'Pre-mock examination'], [/resource ?set|\bsets?\b/, 'Exam set'],
  ];
  for (const [re, label] of kinds) if (re.test(t)) { facts.push(['Exam type', label]); break; }
  const year = t.match(/\b(20[1-3]\d)\b/);
  if (year) facts.push(['Year', year[1]]);
  if (/marking guide|marking scheme|scoring guide|answers|\bguide\b|solutions/.test(t)) facts.push(['Answers', 'Includes a marking guide or answers']);
  return facts;
}

// "Senior 6 Chemistry UACE Exam Paper – Term 2"
export function resourceHeading(r) {
  const [single] = CATEGORY[r.resource_type] || CATEGORY.other;
  const info = classInfo(r.class_level);
  const parts = [info ? info.long : r.class_level, r.subject, info?.exam && r.resource_type === 'tests' ? info.exam : '', single].filter(Boolean).join(' ');
  return parts + (r.term ? ` – ${termLabel(r.term)}` : '');
}

// Some AI-written summaries start with a stray colon.
const tidy = t => String(t || '').replace(/^[\s:]+/, '');

// "What's inside" block from the SEO engine's reading of the file.
function insideHtml(seo) {
  if (!seo?.summary) return '';
  const topics = (seo.topics || []).filter(Boolean);
  const qs = (seo.sample_questions || []).filter(Boolean);
  const faq = (seo.faq || []).filter(f => f && f.q && f.a);
  return `<h2>What's inside</h2><p>${esc(tidy(seo.summary))}</p>` +
    (topics.length ? `<h2>Topics covered</h2><ul class="chips">${topics.map(t => `<li>${esc(t)}</li>`).join('')}</ul>` : '') +
    (qs.length ? `<h2>Sample questions</h2><ol>${qs.map(q => `<li>${esc(q)}</li>`).join('')}</ol>` : '') +
    (faq.length ? `<h2>Questions teachers ask</h2>${faq.map(f => `<h3 style="font-size:16px;margin:16px 0 4px;color:#183729">${esc(f.q)}</h3><p>${esc(f.a)}</p>`).join('')}` : '');
}

const typeName = t => (CATEGORY[t] || CATEGORY.other)[1];
const itemLink = x => `<li><a href="/resources/${esc(slugFor(x.title, x.id))}">${esc(cleanTitle(x.title))}<small>${esc(resourceHeading(x))}</small></a></li>`;

export async function onRequestGet({ params }) {
  const id = idFromSlug(params.slug);
  if (id) return itemPage(params.slug, id);
  const lp = parseLevelPage(params.slug);
  if (lp) return levelPage(params.slug, lp);
  if (/^[ao]-level-/i.test(params.slug)) return stagePage(params.slug);
  return hubPage(params.slug);
}

/* ---------------- Item page ---------------- */

async function itemPage(slug, id) {
  let r, related, seo;
  try {
    [r] = await db('resources', `select=${FIELDS}&id=eq.${id}&is_published=eq.true`);
    if (!r) return notFound({ section: '/resources', label: 'Resource' });
    [related, [seo]] = await Promise.all([
      db('resources', `select=${LIST_FIELDS}&is_published=eq.true&id=neq.${id}` +
        `&level=eq.${encodeURIComponent(r.level || '')}&order=created_at.desc&limit=80`),
      // Summary written by the SEO engine after reading the file (empty until it has run).
      db('resource_seo', `select=summary,topics,sample_questions,faq&resource_id=eq.${id}&status=eq.ok`).catch(() => []),
    ]);
  } catch (e) {
    return errorPage('/resources');
  }

  const canonical = '/resources/' + slugFor(r.title, r.id);
  if (slug !== canonical.slice(11)) return redirect(canonical);

  const info = classInfo(r.class_level);
  const level = r.level === 'primary' ? 'Primary' : 'Secondary';
  const [single, plural] = CATEGORY[r.resource_type] || CATEGORY.other;
  const term = termLabel(r.term);
  const ext = String(r.file_name || '').split('.').pop().toLowerCase();
  const format = FORMAT[ext] || (ext ? ext.toUpperCase() : 'file');
  const size = sizeLabel(r.file_size_bytes);
  const heading = resourceHeading(r);
  const name = cleanTitle(r.title);
  const rawDesc = oneLine(r.description);
  const userDesc = isBoilerplate(rawDesc) ? '' : rawDesc;
  const tf = titleFacts(r.title);
  const tfOf = k => (tf.find(f => f[0] === k) || [])[1] || '';
  // Hide phone numbers that sometimes appear in uploaded file names.
  const fileName = oneLine(r.file_name).replace(/(?:\+?256[\s-]?|\b0)7\d{2}[\s-]?\d{3}[\s-]?\d{3}\b|\b\d{10,}\b/g, '').replace(/\s+(\.\w+)$/, '$1').replace(/\s{2,}/g, ' ').trim();
  const className = info ? info.long : (r.class_level || level);
  const stage = info ? info.stage + (info.exam ? ` (${info.exam})` : '') : '';
  const aka = searchNames(r.class_level, r.subject);
  const subjHub = info && r.subject ? hubPath(r.class_level, r.subject) : '';
  const classHub = info ? hubPath(r.class_level) : '';
  const lvl = levelOf(r);
  const stage2 = r.subject ? stageOf(r.class_level) : null;
  const typePage = lvl && TYPE_SLUG[r.resource_type] ? levelPath(lvl, r.resource_type) : '';

  const intro = `${name} is a free ${className} ${r.subject || ''} ${single.toLowerCase()} for teachers and students in Uganda` +
    `${term ? `, for ${term}` : ''}${stage ? ` (${stage})` : ''}. ` +
    `Download it as a ${format} file${size ? ` (${size})` : ''} after a free sign-in on Mwalimu.site.`;

  // A short, specific summary built only from what is known about this file.
  const kind = r.resource_type === 'tests' ? tfOf('Exam type') : '', paperNo = tfOf('Paper'), year = tfOf('Year'), answers = tfOf('Answers');
  const aboutBits = [];
  if (r.resource_type === 'tests' && (kind || paperNo || year)) {
    aboutBits.push(`This is ${kind ? 'a ' + kind.toLowerCase() : 'an exam paper'}${paperNo ? ` (${paperNo})` : ''}` +
      ` for ${className} ${r.subject || ''}${year ? `, set in ${year}` : ''}${term ? `, ${term}` : ''}.`);
  } else {
    aboutBits.push(`${single} for ${className} ${r.subject || ''}${term ? `, ${term}` : ''}, shared by teachers on Mwalimu.site.`);
  }
  if (r.resource_type === 'tests') {
    aboutBits.push(info?.exam
      ? `It follows the ${info.exam} (${info.examLong}) format, so learners can practise the kind of questions they will meet in UNEB ${info.exam} ${r.subject || ''}.`
      : `Use it to check learners' understanding of the ${className} ${r.subject || ''} syllabus before end-of-term exams.`);
  } else if (r.resource_type === 'schemes-of-work') {
    aboutBits.push(`It sets out the ${className} ${r.subject || ''} topics week by week for the term.`);
  } else if (r.resource_type === 'notes') {
    aboutBits.push(`Teachers can use it to prepare lessons and learners can use it for revision.`);
  }
  aboutBits.push(answers ? 'The file name indicates that a marking guide or answers are included.' : (r.resource_type === 'tests' ? 'Check the file for a marking guide; not every paper includes one.' : ''));
  const about = userDesc || aboutBits.filter(Boolean).join(' ').replace(/\s+/g, ' ').replace(/ ([,.])/g, '$1');

  const score = x => (x.class_level === r.class_level ? 2 : 0) + (x.subject === r.subject ? 3 : 0) + (x.resource_type === r.resource_type ? 1 : 0);
  const relevant = related.map(x => ({ x, s: score(x) })).filter(o => o.s > 0).sort((a, b) => b.s - a.s).slice(0, 8).map(o => o.x);

  const ld = [{
    '@type': 'LearningResource',
    '@id': SITE + canonical + '#resource',
    name,
    alternateName: heading,
    description: tidy(seo?.summary) || `${about} ${intro}`,
    url: SITE + canonical,
    keywords: [...aka, ...(seo?.topics || [])].join(', ') || undefined,
    learningResourceType: single,
    educationalLevel: info ? `${info.long} (${info.code}), ${info.stage}` : level,
    about: r.subject ? { '@type': 'Thing', name: r.subject } : undefined,
    teaches: seo?.topics?.length ? seo.topics : (r.subject || undefined),
    audience: { '@type': 'EducationalAudience', educationalRole: ['teacher', 'student'], geographicArea: { '@type': 'Country', name: 'Uganda' } },
    educationalAlignment: info ? {
      '@type': 'AlignmentObject', alignmentType: 'educationalLevel', educationalFramework: 'Uganda National Curriculum (NCDC / UNEB)', targetName: info.long,
    } : undefined,
    inLanguage: 'en',
    isAccessibleForFree: true,
    encodingFormat: r.mime_type || undefined,
    dateCreated: isoDate(r.created_at),
    dateModified: isoDate(r.updated_at || r.created_at),
    isPartOf: subjHub ? { '@type': 'CollectionPage', url: SITE + subjHub } : undefined,
    provider: ORG,
    publisher: ORG,
  }];

  const facts = [
    ['Class', info ? `${info.long} (${info.code}) · ${info.stage}` : level], ['Subject', r.subject], ['Term', term],
    ['Resource type', single], ...(r.resource_type === 'tests' ? tf.filter(f => f[0] !== 'Answers') : []), info?.exam ? ['Exam', `${info.exam} – ${info.examLong}`] : ['', ''],
    ['File', `${format}${size ? ' · ' + size : ''}`], ['File name', fileName], ['Added', niceDate(r.created_at)],
  ].filter(([k, v]) => k && v);

  const downloadHref = `/resources?level=${encodeURIComponent(level)}&download=${encodeURIComponent(r.id)}`;

  const useFor = r.resource_type === 'tests' ? `revision, continuous assessment${info?.exam ? ` and ${info.exam} exam preparation` : ' and end-of-term examinations'}`
    : r.resource_type === 'schemes-of-work' ? 'planning the term week by week and aligning topics with the syllabus'
    : r.resource_type === 'lesson-plans' ? 'preparing lessons that follow the syllabus' : 'teaching, revision and learner practice';

  const body = `
<div class="item">
  <article class="card">
    <span class="eyebrow">${esc(className)} ${esc(r.subject || '')} · ${esc(plural)}</span>
    <h1>${esc(name)}</h1>
    <p class="lede"><strong>${esc(heading)}</strong></p>
    <p>${esc(intro)}</p>
    <ul class="chips">${[className, r.subject, info?.exam, term, single].filter(Boolean).map(c => `<li>${esc(c)}</li>`).join('')}</ul>
    <h2>About this resource</h2><p>${esc(about)}</p>
    ${insideHtml(seo)}
    <h2>Who it is for</h2>
    <p>${esc(className)} ${esc(r.subject || '')} teachers and students in Ugandan ${esc(level.toLowerCase())} schools. Use it for ${esc(useFor)}${term ? ` in ${esc(term)}` : ''}.</p>
    ${aka.length > 1 ? `<p class="small">Also known as ${esc(aka.filter(n => !r.subject || n.endsWith(r.subject)).slice(1, 5).join(', '))}.</p>` : ''}
    <h2>How to download</h2>
    <p>Press <strong>Download</strong>, sign in or create a free Mwalimu.site account, and the ${esc(format)} file downloads straight to your phone or computer.</p>
  </article>
  <aside>
    <div class="card">
      <dl class="facts">${facts.map(([k, v]) => `<div><dt>${esc(k)}</dt><dd>${esc(v)}</dd></div>`).join('')}</dl>
      <a class="btn" href="${esc(downloadHref)}" rel="nofollow">Download free ↓</a>
      ${subjHub ? `<a class="btn secondary" href="${esc(subjHub)}">All ${esc(className)} ${esc(r.subject)} resources</a>` : ''}
      ${stage2 ? `<a class="btn secondary" href="${esc(stagePath(stage2, r.subject))}">All ${esc(stage2.name)} ${esc(r.subject)}</a>` : ''}
      ${classHub ? `<a class="btn secondary" href="${esc(classHub)}">All ${esc(className)} resources</a>` : ''}
      ${typePage ? `<a class="btn secondary" href="${esc(typePage)}">All ${esc(LEVELS[lvl].name.toLowerCase())} ${esc(TYPE_TITLE[r.resource_type].toLowerCase())}</a>` : ''}
    </div>
  </aside>
</div>
${relevant.length ? `<section class="card" style="margin-bottom:40px"><h2 style="margin-top:0">Related ${esc(r.subject || level)} resources</h2><ul class="related">${relevant.map(itemLink).join('')}</ul></section>` : ''}`;

  const crumbs = [['/', 'Home'], ['/resources', 'Resources']];
  if (classHub) crumbs.push([classHub, className]);
  if (subjHub) crumbs.push([subjHub, `${className} ${r.subject}`]);
  crumbs.push([canonical, name]);

  return htmlResponse(page({
    title: name.toLowerCase().includes(String(r.subject || '').toLowerCase()) && r.subject
      ? `${name} – ${className}${info?.exam ? ' ' + info.exam : ''} | Free Download`
      : `${name} – ${heading} | Free Download`,
    description: clip(tidy(seo?.summary) || intro),
    path: canonical,
    section: '/resources',
    crumbs,
    ld,
    body,
  }));
}

/* ---------------- Topic hubs ---------------- */

function parseHub(slug) {
  const m = String(slug || '').toLowerCase().match(/^((?:primary|senior)-[1-7])(?:-([a-z0-9-]+))?$/);
  if (!m) return null;
  const info = classFromSlug(m[1]);
  return info ? { info, subjectSlug: m[2] || '' } : null;
}

async function hubPage(slug) {
  const hub = parseHub(slug);
  if (!hub) return notFound({ section: '/resources', label: 'Resource' });
  const { info } = hub;

  let rows, hubSeo;
  try {
    [rows, [hubSeo]] = await Promise.all([
      db('resources', `select=${LIST_FIELDS}&is_published=eq.true&order=created_at.desc&limit=3000`),
      db('hub_seo', `select=intro,faq&path=eq.${encodeURIComponent('/resources/' + String(slug).toLowerCase())}`).catch(() => []),
    ]);
  } catch (e) {
    return errorPage('/resources');
  }

  const inClass = rows.filter(r => classInfo(r.class_level)?.code === info.code);
  const subjectsInClass = [...new Set(inClass.map(r => r.subject).filter(Boolean))].sort();
  let subject = '';
  if (hub.subjectSlug) {
    subject = subjectsInClass.find(s => subjectSlug(s) === hub.subjectSlug) || '';
    if (!subject) return notFound({ section: '/resources', label: 'Resource' });
  }
  const items = subject ? inClass.filter(r => r.subject === subject) : inClass;
  const path = hubPath(info.code, subject);
  if (slug !== path.slice(11)) return redirect(path);

  const topic = `${info.long}${subject ? ' ' + subject : ''}`;
  const aka = searchNames(info.code, subject);
  const types = TYPE_ORDER.filter(t => items.some(r => (CATEGORY[r.resource_type] ? r.resource_type : 'other') === t));
  const typeList = types.map(t => typeName(t).toLowerCase()).join(', ');
  const newest = items.reduce((m, r) => (r.updated_at || r.created_at) > m ? (r.updated_at || r.created_at) : m, '');
  const examBit = info.exam ? `${info.exam} ` : '';

  const title = subject
    ? `${topic} ${examBit}Resources – Exam Papers, Notes & Schemes of Work | Free Download Uganda`
    : `${info.long} (${info.code}) Teaching Resources – ${info.stage} | Free Download Uganda`;
  const intro = items.length
    ? `Free ${topic} resources for teachers and students in Uganda (${info.stage}${info.exam ? `, ${info.exam}` : ''}). ` +
      `${items.length} ${items.length === 1 ? 'resource' : 'resources'} so far${typeList ? `, including ${typeList}` : ''}. ` +
      `New ${topic} materials are added regularly — download any of them free after signing in.`
    : `${topic} resources are being added to Mwalimu.site. Check back soon, or browse other classes below.`;

  const sections = types.map(t => {
    const list = items.filter(r => (CATEGORY[r.resource_type] ? r.resource_type : 'other') === t);
    const lvl = info.primary ? 'primary' : 'secondary';
    const more = TYPE_SLUG[t] ? `<p class="small"><a href="${esc(levelPath(lvl, t))}">All ${esc(LEVELS[lvl].name.toLowerCase())} ${esc(TYPE_TITLE[t].toLowerCase())} →</a></p>` : '';
    return `<h2>${esc(topic)} ${esc(typeName(t))}</h2><ul class="related">${list.map(itemLink).join('')}</ul>${more}`;
  }).join('');

  const subjectLinks = subjectsInClass.filter(s => s !== subject).map(s => {
    const n = inClass.filter(r => r.subject === s).length;
    return `<li><a href="${esc(hubPath(info.code, s))}">${esc(info.long)} ${esc(s)}<small>${n} ${n === 1 ? 'resource' : 'resources'}</small></a></li>`;
  }).join('');
  const otherClasses = subject
    ? CLASSES.filter(c => c !== info.code && rows.some(r => classInfo(r.class_level)?.code === c && r.subject === subject))
      .map(c => `<li><a href="${esc(hubPath(c, subject))}">${esc(classInfo(c).long)} ${esc(subject)}</a></li>`).join('')
    : CLASSES.filter(c => c !== info.code && c[0] === info.code[0])
      .map(c => `<li><a href="${esc(hubPath(c))}">${esc(classInfo(c).long)} resources</a></li>`).join('');

  const stage = subject ? stageOf(info.code) : null;
  const stageLinks = stage ? stagePages(rows).filter(p => p.stage === stage && p.subject === subject)
    .map(p => `<li><a href="${esc(p.path)}">${esc(p.label)}<small>${p.count} resources</small></a></li>`).join('') : '';

  const ld = [{
    '@type': 'CollectionPage',
    name: `${topic} resources`,
    description: clip(intro),
    url: SITE + path,
    keywords: aka.join(', '),
    about: subject ? { '@type': 'Thing', name: subject } : undefined,
    educationalLevel: `${info.long} (${info.code}), ${info.stage}`,
    dateModified: isoDate(newest),
    publisher: ORG,
    mainEntity: {
      '@type': 'ItemList',
      numberOfItems: items.length,
      itemListElement: items.slice(0, 100).map((r, i) => ({ '@type': 'ListItem', position: i + 1, url: `${SITE}/resources/${slugFor(r.title, r.id)}`, name: cleanTitle(r.title) })),
    },
  }];

  const body = `
<div class="item" style="grid-template-columns:1fr">
  <section class="card">
    <span class="eyebrow">${esc(info.stage)}${info.exam ? ' · ' + esc(info.exam) : ''} · Uganda</span>
    <h1>${esc(topic)} resources</h1>
    <p class="lede">${esc(intro)}</p>
    ${hubSeo?.intro && items.length ? `<p>${esc(hubSeo.intro)}</p>` : ''}
    ${aka.length > 1 ? `<p class="small">Also searched as: ${esc(aka.filter(n => !subject || n.endsWith(subject)).slice(1).join(' · '))}.</p>` : ''}
    ${!subject && subjectsInClass.length ? `<h2>Subjects</h2><ul class="related">${subjectLinks}</ul>` : ''}
    ${sections}
    ${stageLinks ? `<h2>${esc(stage.name)} ${esc(subject)} (${esc(stage.range)})</h2><ul class="related">${stageLinks}</ul>` : ''}
    ${subject && subjectLinks ? `<h2>Other ${esc(info.long)} subjects</h2><ul class="related">${subjectLinks}</ul>` : ''}
    ${otherClasses ? `<h2>${subject ? esc(subject) + ' in other classes' : 'Other classes'}</h2><ul class="related">${otherClasses}</ul>` : ''}
    ${items.length && hubSeo?.faq?.length ? `<h2>Frequently asked questions</h2>${hubSeo.faq.filter(f => f && f.q && f.a).map(f => `<h3 style="font-size:16px;margin:16px 0 4px;color:#183729">${esc(f.q)}</h3><p>${esc(f.a)}</p>`).join('')}` : ''}
    <a class="btn" style="max-width:340px" href="/resources?level=${esc(info.level)}">Browse all ${esc(info.level.toLowerCase())} resources</a>
  </section>
</div>`;

  const crumbs = [['/', 'Home'], ['/resources', 'Resources'], [hubPath(info.code), info.long]];
  if (subject) crumbs.push([path, `${info.long} ${subject}`]);

  return htmlResponse(page({
    title, description: clip(intro), path, section: '/resources', crumbs, ld, ogType: 'website',
    noindex: items.length === 0,
    body,
  }));
}

/* ---------------- Level pages ---------------- */

function parseLevelPage(slug) {
  const m = String(slug || '').toLowerCase().match(/^(primary|secondary)(?:-([a-z-]+))?$/);
  if (!m) return null;
  if (!m[2]) return { level: m[1], type: '' };
  const type = Object.keys(TYPE_SLUG).find(t => TYPE_SLUG[t] === m[2]);
  return type ? { level: m[1], type } : null;
}

async function levelPage(slug, { level, type }) {
  const path = levelPath(level, type);
  if (slug !== path.slice(11)) return redirect(path);

  let rows;
  try {
    rows = await db('resources', `select=${LIST_FIELDS}&is_published=eq.true&order=created_at.desc&limit=3000`);
  } catch (e) {
    return errorPage('/resources');
  }

  const L = LEVELS[level];
  const other = level === 'primary' ? 'secondary' : 'primary';
  const atLevel = rows.filter(r => levelOf(r) === level);
  const items = type ? atLevel.filter(r => typeOf(r) === type) : atLevel;
  const typeTitle = type ? TYPE_TITLE[type] : 'Teaching Resources';
  const topic = `${L.name} ${typeTitle}`;
  const classesWith = L.classes.filter(c => items.some(r => classInfo(r.class_level)?.code === c));
  const subjects = [...new Set(items.map(r => r.subject).filter(Boolean))].sort();
  const newest = items.reduce((m, r) => (r.updated_at || r.created_at) > m ? (r.updated_at || r.created_at) : m, '');
  const count = n => `${n} ${n === 1 ? 'resource' : 'resources'}`;
  const libraryHref = `/resources?level=${encodeURIComponent(L.name)}${type ? '&category=' + encodeURIComponent(CATEGORY[type][1]) : ''}`;

  const title = type
    ? `${topic} for ${L.range}${type === 'tests' ? ` (${L.exams})` : ''} | Free Download Uganda`
    : `${L.name} School Teaching Resources – ${L.range} | Free Download Uganda`;
  const intro = items.length
    ? `Free ${L.name.toLowerCase()} ${typeTitle.toLowerCase()} for teachers in Uganda, ${L.range}${type === 'tests' ? `, including ${L.exams} preparation` : ''}. ` +
      `${count(items.length)} so far${subjects.length ? ` across ${subjects.length === 1 ? subjects[0] : subjects.length + ' subjects'}` : ''}` +
      `${classesWith.length ? ` for ${classesWith.join(', ')}` : ''}. New materials are added regularly. Download any of them free after signing in.`
    : `${topic} are being added to Mwalimu.site. Check back soon, or browse other resources below.`;

  // List everything grouped by class (level/type pages) or by type (the level page itself).
  const CAP = 40;
  const listOf = (list, moreHref, moreLabel) =>
    `<ul class="related">${list.slice(0, CAP).map(itemLink).join('')}</ul>` +
    (list.length > CAP && moreHref ? `<p class="small"><a href="${esc(moreHref)}">${esc(moreLabel)} (${list.length}) →</a></p>` : '');

  let sections = '';
  if (type) {
    for (const c of L.classes) {
      const list = items.filter(r => classInfo(r.class_level)?.code === c);
      if (!list.length) continue;
      const ci = classInfo(c);
      sections += `<h2>${esc(ci.long)} ${esc(typeTitle)}${ci.exam && type === 'tests' ? ' (' + esc(ci.exam) + ')' : ''}</h2>` +
        listOf(list, hubPath(c), `All ${ci.long} resources`) +
        (list.length <= CAP ? `<p class="small"><a href="${esc(hubPath(c))}">All ${esc(ci.long)} resources →</a></p>` : '');
    }
    const rest = items.filter(r => !classInfo(r.class_level));
    if (rest.length) sections += `<h2>Other ${esc(L.name.toLowerCase())} ${esc(typeTitle.toLowerCase())}</h2>` + listOf(rest);
  } else {
    for (const t of TYPE_ORDER) {
      const list = items.filter(r => typeOf(r) === t);
      if (!list.length) continue;
      const href = TYPE_SLUG[t] ? levelPath(level, t) : '';
      sections += `<h2>${esc(L.name)} ${esc(TYPE_SLUG[t] ? TYPE_TITLE[t] : typeName(t))}</h2>` +
        listOf(list, href, `All ${L.name.toLowerCase()} ${(TYPE_TITLE[t] || '').toLowerCase()}`) +
        (href && list.length <= CAP ? `<p class="small"><a href="${esc(href)}">All ${esc(L.name.toLowerCase())} ${esc(TYPE_TITLE[t].toLowerCase())} →</a></p>` : '');
    }
  }

  const link = (href, label, small) => `<li><a href="${esc(href)}">${esc(label)}${small ? `<small>${esc(small)}</small>` : ''}</a></li>`;
  const classLinks = L.classes.map(c => {
    const n = atLevel.filter(r => classInfo(r.class_level)?.code === c).length;
    return n ? link(hubPath(c), `${classInfo(c).long} resources`, count(n)) : '';
  }).join('');
  const typeLinks = Object.keys(TYPE_SLUG).filter(t => t !== type).map(t => {
    const n = atLevel.filter(r => typeOf(r) === t).length;
    return n ? link(levelPath(level, t), `${L.name} ${TYPE_TITLE[t]}`, count(n)) : '';
  }).join('');
  const otherN = rows.filter(r => levelOf(r) === other && (!type || typeOf(r) === type)).length;
  const otherLink = otherN ? link(levelPath(other, type), `${LEVELS[other].name} ${typeTitle}`, count(otherN)) : '';

  const ld = [{
    '@type': 'CollectionPage',
    name: topic,
    description: clip(intro),
    url: SITE + path,
    about: { '@type': 'Thing', name: `${topic} (Uganda)` },
    educationalLevel: `${L.name} school (${L.range})`,
    dateModified: isoDate(newest),
    publisher: ORG,
    mainEntity: {
      '@type': 'ItemList',
      numberOfItems: items.length,
      itemListElement: items.slice(0, 100).map((r, i) => ({ '@type': 'ListItem', position: i + 1, url: `${SITE}/resources/${slugFor(r.title, r.id)}`, name: cleanTitle(r.title) })),
    },
  }];

  const body = `
<div class="item" style="grid-template-columns:1fr">
  <section class="card">
    <span class="eyebrow">${esc(L.name)} · ${esc(L.range)} · Uganda</span>
    <h1>${esc(topic)}</h1>
    <p class="lede">${esc(intro)}</p>
    <a class="btn" style="max-width:380px" href="${esc(libraryHref)}" rel="nofollow">Search and filter in the library →</a>
    ${!type && typeLinks ? `<h2>Browse by type</h2><ul class="related">${typeLinks}</ul>` : ''}
    ${classLinks ? `<h2>Browse by class</h2><ul class="related">${classLinks}</ul>` : ''}
    ${sections}
    ${type && typeLinks ? `<h2>More ${esc(L.name.toLowerCase())} resources</h2><ul class="related">${typeLinks}</ul>` : ''}
    ${otherLink ? `<h2>${esc(LEVELS[other].name)} level</h2><ul class="related">${otherLink}</ul>` : ''}
  </section>
</div>`;

  const crumbs = [['/', 'Home'], ['/resources', 'Resources'], [levelPath(level), L.name]];
  if (type) crumbs.push([path, topic]);

  return htmlResponse(page({
    title, description: clip(intro), path, section: '/resources', crumbs, ld, ogType: 'website',
    noindex: items.length === 0,
    body,
  }));
}

/* ---------------- Stage pages (O-Level / A-Level subjects) ---------------- */

const STAGE_TITLE = {
  notes: (t, s) => `${t} Notes (${s.range}) – Free Download Uganda`,
  tests: (t, s) => `${t} Exam Papers & Mocks (${s.exam}) – Free Download Uganda`,
};

async function stagePage(rawSlug) {
  const slug = String(rawSlug).toLowerCase();
  const stage = STAGES[slug.slice(0, 7)];
  let rows;
  try {
    rows = await db('resources', `select=${LIST_FIELDS}&is_published=eq.true&order=created_at.desc&limit=3000`);
  } catch (e) {
    return errorPage('/resources');
  }
  const inStage = rows.filter(r => r.subject && stageOf(r.class_level) === stage);

  // Match the address against the real subjects, so subject names containing hyphens are safe.
  let subject = '', type = '';
  for (const s of new Set(inStage.map(r => r.subject))) {
    for (const t of ['', ...Object.keys(TYPE_SLUG)]) if (stagePath(stage, s, t).slice(11) === slug) { subject = s; type = t; }
  }
  const items = inStage.filter(r => r.subject === subject && (!type || typeOf(r) === type));
  if (!items.length) return notFound({ section: '/resources', label: 'Resource' });
  const path = stagePath(stage, subject, type);
  if (rawSlug !== path.slice(11)) return redirect(path);

  // What the SEO engine learned from reading the files: real topics and summaries for this page.
  const seoRows = await db('resource_seo', `select=resource_id,summary,topics&status=eq.ok&resource_id=in.(${items.slice(0, 100).map(r => r.id).join(',')})`).catch(() => []);
  const seoBy = new Map(seoRows.map(s => [s.resource_id, s]));
  const topicCount = new Map();
  for (const s of seoRows) for (const t of new Set((s.topics || []).map(oneLine).filter(Boolean))) {
    const k = t.toLowerCase(), e = topicCount.get(k) || { t, n: 0 };
    e.n++; topicCount.set(k, e);
  }
  const topics = [...topicCount.values()].sort((a, b) => b.n - a.n).slice(0, 24).map(e => e.t);

  const topic = `${stage.name} ${subject}`;
  const heading = `${topic} ${type ? TYPE_TITLE[type] : 'Notes, Exam Papers & Resources'}`;
  const n = items.length;
  const what = type ? TYPE_TITLE[type].toLowerCase() : 'resources';
  const present = TYPE_ORDER.filter(t => items.some(r => typeOf(r) === t));
  const title = type
    ? (STAGE_TITLE[type] ? STAGE_TITLE[type](topic, stage) : `${topic} ${TYPE_TITLE[type]} (${stage.range}) – Free Download Uganda`)
    : `${topic} (${stage.range}) – ${present.slice(0, 2).filter(t => TYPE_TITLE[t]).map(t => TYPE_TITLE[t]).join(' & ') || 'Resources'} | Uganda`;
  const intro = `Free ${topic} ${what} for ${stage.long} in Uganda (${stage.exam}). ${n} ${n === 1 ? 'file' : 'files'} to download` +
    `${topics.length ? `, covering ${topics.slice(0, 4).join(', ')}` : ''}. Free after sign-in.`;

  const card = r => {
    const s = seoBy.get(r.id);
    return `<li><a href="/resources/${esc(slugFor(r.title, r.id))}">${esc(cleanTitle(r.title))}<small>${esc(resourceHeading(r))}</small>${s?.summary ? `<small>${esc(clip(tidy(s.summary), 200))}</small>` : ''}</a></li>`;
  };
  const listed = new Set(stagePages(rows).map(p => p.path));
  // The subject page previews each type and links to its full page; type pages list everything by class.
  const PREVIEW = 12;
  const sections = type
    ? stage.classes.map(c => {
      const list = items.filter(r => classInfo(r.class_level)?.code === c);
      return list.length ? `<h2>${esc(classInfo(c).long)} ${esc(subject)} ${esc(TYPE_TITLE[type])}</h2><ul class="related">${list.map(card).join('')}</ul>` : '';
    }).join('')
    : present.map(t => {
      const list = items.filter(r => typeOf(r) === t);
      const more = TYPE_SLUG[t] && listed.has(stagePath(stage, subject, t)) ? `<p class="small"><a href="${esc(stagePath(stage, subject, t))}">All ${esc(topic)} ${esc(TYPE_TITLE[t].toLowerCase())} (${list.length}) →</a></p>` : '';
      return `<h2>${esc(topic)} ${esc(TYPE_TITLE[t] || typeName(t))}</h2><ul class="related">${(more ? list.slice(0, PREVIEW) : list).map(card).join('')}</ul>${more}`;
    }).join('');

  const link = (href, label, count) => `<li><a href="${esc(href)}">${esc(label)}<small>${count} ${count === 1 ? 'resource' : 'resources'}</small></a></li>`;
  const all = stagePages(rows).filter(p => p.path !== path);
  const sameSubject = all.filter(p => p.subject === subject).map(p => link(p.path, p.label, p.count)).join('');
  const sameType = all.filter(p => p.subject !== subject && p.stage === stage && p.type === type).map(p => link(p.path, p.label, p.count)).join('');
  const classLinks = stage.classes.map(c => {
    const k = inStage.filter(r => r.subject === subject && classInfo(r.class_level)?.code === c).length;
    return k ? link(hubPath(c, subject), `${classInfo(c).long} ${subject}`, k) : '';
  }).join('');

  const newest = items.reduce((m, r) => (r.updated_at || r.created_at) > m ? (r.updated_at || r.created_at) : m, '');
  const ld = [{
    '@type': 'CollectionPage',
    name: heading,
    description: clip(intro),
    url: SITE + path,
    about: { '@type': 'Thing', name: subject },
    educationalLevel: `${stage.name} (${stage.range}), ${stage.exam}`,
    dateModified: isoDate(newest),
    publisher: ORG,
    mainEntity: {
      '@type': 'ItemList',
      numberOfItems: n,
      itemListElement: items.slice(0, 100).map((r, i) => ({ '@type': 'ListItem', position: i + 1, url: `${SITE}/resources/${slugFor(r.title, r.id)}`, name: cleanTitle(r.title) })),
    },
  }];

  const body = `
<div class="item" style="grid-template-columns:1fr">
  <section class="card">
    <span class="eyebrow">${esc(stage.name)} · ${esc(stage.exam)} · Uganda</span>
    <h1>${esc(heading)}</h1>
    <p class="lede">${esc(intro)}</p>
    ${topics.length ? `<h2>Topics covered</h2><ul class="chips">${topics.map(t => `<li>${esc(t)}</li>`).join('')}</ul>` : ''}
    ${sections}
    <h2>How to download</h2>
    <p>Open any file above, press <strong>Download</strong>, and sign in or create a free Mwalimu.site account. The file saves straight to your phone or computer.</p>
    ${sameSubject ? `<h2>More ${esc(subject)}</h2><ul class="related">${sameSubject}</ul>` : ''}
    ${classLinks ? `<h2>${esc(subject)} by class</h2><ul class="related">${classLinks}</ul>` : ''}
    ${sameType ? `<h2>Other ${esc(stage.name)} subjects</h2><ul class="related">${sameType}</ul>` : ''}
  </section>
</div>`;

  const crumbs = [['/', 'Home'], ['/resources', 'Resources'], [stagePath(stage, subject), topic]];
  if (type) crumbs.push([path, `${topic} ${TYPE_TITLE[type]}`]);

  return htmlResponse(page({
    title, description: clip(intro), path, section: '/resources', crumbs, ld, ogType: 'website',
    noindex: !listed.has(path),
    body,
  }));
}
