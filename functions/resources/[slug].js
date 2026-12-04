// /resources/:slug — one indexable page per teaching resource (scheme of work, lesson plan,
// notes, test …) with LearningResource structured data. Rendered from Supabase on request,
// so every resource uploaded from the admin panel gets its own page automatically.
import {
  SITE, ORG, db, slugFor, idFromSlug, esc, oneLine, clip, niceDate, isoDate,
  page, htmlResponse, redirect, notFound, errorPage,
} from '../_lib/site.js';

const FIELDS = 'id,level,class_level,subject,term,resource_type,title,description,file_name,mime_type,file_size_bytes,created_at,updated_at';

export const CATEGORY = {
  'schemes-of-work': ['Scheme of Work', 'Schemes of Work'],
  'lesson-plans': ['Lesson Plan', 'Lesson Plans'],
  notes: ['Notes', 'Notes & Learning Materials'],
  exercises: ['Worksheet', 'Exercises & Worksheets'],
  tests: ['Exam Paper', 'Tests & Examinations'],
  other: ['Teaching Resource', 'Other'],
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

function curriculum(cls) {
  const c = String(cls || '').toUpperCase();
  if (/^S[1-4]$/.test(c)) return 'O-Level (lower secondary, competence-based curriculum)';
  if (/^S[56]$/.test(c)) return 'A-Level (upper secondary)';
  if (/^P[1-3]$/.test(c)) return 'lower primary (thematic curriculum)';
  if (/^P[4-7]$/.test(c)) return 'upper primary';
  return '';
}

export function resourceHeading(r) {
  const [single] = CATEGORY[r.resource_type] || CATEGORY.other;
  const parts = [r.class_level, r.subject, single].filter(Boolean).join(' ');
  return parts + (r.term ? ` – ${termLabel(r.term)}` : '');
}

export async function onRequestGet({ params }) {
  const id = idFromSlug(params.slug);
  if (!id) return notFound({ section: '/resources', label: 'Resource' });

  let r, related;
  try {
    [r] = await db('resources', `select=${FIELDS}&id=eq.${id}&is_published=eq.true`);
    if (!r) return notFound({ section: '/resources', label: 'Resource' });
    related = await db('resources', `select=id,title,class_level,subject,term,resource_type&is_published=eq.true&id=neq.${id}` +
      `&level=eq.${encodeURIComponent(r.level || '')}&order=created_at.desc&limit=60`);
  } catch (e) {
    return errorPage('/resources');
  }

  const canonical = '/resources/' + slugFor(r.title, r.id);
  if (params.slug !== canonical.slice(11)) return redirect(canonical);

  const level = r.level === 'primary' ? 'Primary' : 'Secondary';
  const [single, plural] = CATEGORY[r.resource_type] || CATEGORY.other;
  const term = termLabel(r.term);
  const ext = String(r.file_name || '').split('.').pop().toLowerCase();
  const format = FORMAT[ext] || (ext ? ext.toUpperCase() : 'file');
  const size = sizeLabel(r.file_size_bytes);
  const stage = curriculum(r.class_level);
  const heading = resourceHeading(r);
  const userDesc = oneLine(r.description);

  const intro = `${r.title} is a free ${single.toLowerCase()} for ${r.class_level || level} ${r.subject || ''} teachers in Uganda` +
    `${term ? `, prepared for ${term}` : ''}${stage ? `, covering ${stage}` : ''}. ` +
    `Download it as a ${format} file${size ? ` (${size})` : ''} after a free sign-in on Mwalimu.site.`;

  const score = x => (x.class_level === r.class_level ? 2 : 0) + (x.subject === r.subject ? 3 : 0) + (x.resource_type === r.resource_type ? 1 : 0);
  const relevant = related.map(x => ({ x, s: score(x) })).filter(o => o.s > 0).sort((a, b) => b.s - a.s).slice(0, 8).map(o => o.x);

  const ld = [{
    '@type': 'LearningResource',
    '@id': SITE + canonical + '#resource',
    name: r.title,
    headline: heading,
    description: userDesc ? `${userDesc}. ${intro}` : intro,
    url: SITE + canonical,
    learningResourceType: single,
    educationalLevel: r.class_level ? `${r.class_level} (${level})` : level,
    about: r.subject ? { '@type': 'Thing', name: r.subject } : undefined,
    teaches: r.subject || undefined,
    audience: { '@type': 'EducationalAudience', educationalRole: 'teacher', geographicArea: { '@type': 'Country', name: 'Uganda' } },
    educationalAlignment: r.class_level ? {
      '@type': 'AlignmentObject', alignmentType: 'educationalLevel', educationalFramework: 'Uganda National Curriculum (NCDC)', targetName: r.class_level,
    } : undefined,
    inLanguage: 'en',
    isAccessibleForFree: true,
    encodingFormat: r.mime_type || undefined,
    dateCreated: isoDate(r.created_at),
    dateModified: isoDate(r.updated_at || r.created_at),
    provider: ORG,
    publisher: ORG,
  }];

  const facts = [
    ['Class', r.class_level ? `${r.class_level} · ${level}` : level], ['Subject', r.subject], ['Term', term],
    ['Resource type', single], ['File', `${format}${size ? ' · ' + size : ''}`], ['Added', niceDate(r.created_at)],
  ].filter(([, v]) => v);

  const downloadHref = `/resources?level=${encodeURIComponent(level)}&download=${encodeURIComponent(r.id)}`;
  const listHref = `/resources?level=${encodeURIComponent(level)}&category=${encodeURIComponent(plural)}`;

  const body = `
<div class="item">
  <article class="card">
    <span class="eyebrow">${esc(plural)} · ${esc(level)}</span>
    <h1>${esc(r.title)}</h1>
    <p class="lede">${esc(intro)}</p>
    <ul class="chips">${[r.class_level, r.subject, term, single].filter(Boolean).map(c => `<li>${esc(c)}</li>`).join('')}</ul>
    ${userDesc ? `<h2>About this resource</h2><p>${esc(userDesc)}</p>` : ''}
    <h2>Who it is for</h2>
    <p>${esc(r.class_level || level)} ${esc(r.subject || '')} teachers in Ugandan ${esc(level.toLowerCase())} schools${stage ? ` teaching ${esc(stage)}` : ''}. Use it for ${r.resource_type === 'tests' ? 'revision, continuous assessment and end-of-term examinations' : r.resource_type === 'schemes-of-work' ? 'planning the term week by week and aligning topics with the syllabus' : r.resource_type === 'lesson-plans' ? 'preparing lessons that follow the syllabus' : 'teaching, revision and learner practice'}${term ? ` in ${esc(term)}` : ''}.</p>
    <h2>How to download</h2>
    <p>Press <strong>Download</strong>, sign in or create a free Mwalimu.site account, and the ${esc(format)} file downloads straight to your phone or computer.</p>
  </article>
  <aside>
    <div class="card">
      <dl class="facts">${facts.map(([k, v]) => `<div><dt>${esc(k)}</dt><dd>${esc(v)}</dd></div>`).join('')}</dl>
      <a class="btn" href="${esc(downloadHref)}" rel="nofollow">Download free ↓</a>
      <a class="btn secondary" href="${esc(listHref)}">More ${esc(level.toLowerCase())} ${esc(plural.toLowerCase())}</a>
      <a class="btn secondary" href="/ai">Adapt it with Mwalimu AI</a>
    </div>
  </aside>
</div>
${relevant.length ? `<section class="card" style="margin-bottom:40px"><h2 style="margin-top:0">Related ${esc(r.subject || level)} resources</h2><ul class="related">${relevant.map(x =>
    `<li><a href="/resources/${esc(slugFor(x.title, x.id))}">${esc(x.title)}<small>${esc(resourceHeading(x))}</small></a></li>`).join('')}</ul></section>` : ''}`;

  return htmlResponse(page({
    title: `${r.title} – ${heading} | Free Download Uganda`,
    description: clip(intro),
    path: canonical,
    section: '/resources',
    crumbs: [['/', 'Home'], ['/resources', 'Resources'], [`/resources?level=${level}`, level], [canonical, r.title]],
    ld,
    body,
  }));
}
