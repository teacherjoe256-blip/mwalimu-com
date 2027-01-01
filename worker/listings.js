// Server-rendered links for /resources and /jobs.
// Both pages load their lists with JavaScript, so Google saw near-empty pages ("Crawled –
// currently not indexed") and found almost none of the resource and job pages behind them.
// The Worker now adds plain HTML links when it serves these pages:
//   • /resources: every class and class + subject page with counts, the level/type pages,
//                 and the newest resources
//   • /:          the biggest O-Level and A-Level subject pages (/resources/a-level-biology-notes…),
//                 because the homepage is the page Google visits most
//   • /jobs:      the open vacancies, placed in #jobGrid where the JavaScript list later
//                 replaces them, so visitors see the same interactive list as before
// Data is cached for 5 minutes per Worker instance; if Supabase is unreachable the page is
// served unchanged.
import { db, esc, slugFor, kampalaToday, niceDate } from '../functions/_lib/site.js';
import { CLASSES, classInfo, hubPath } from '../functions/_lib/curriculum.js';
import { cleanTitle, CATEGORY, TYPE_SLUG, levelPath, stagePages } from '../functions/resources/[slug].js';

const TTL_MS = 5 * 60 * 1000;
const cache = new Map();

async function cached(key, load) {
  const hit = cache.get(key);
  if (hit && Date.now() - hit.at < TTL_MS) return hit.value;
  try {
    const value = await load();
    cache.set(key, { at: Date.now(), value });
    return value;
  } catch {
    if (hit) return hit.value;
    return null;
  }
}

const count = n => `${n} ${n === 1 ? 'resource' : 'resources'}`;

/* ---------------- /resources ---------------- */

const TYPE_LABEL = {
  'schemes-of-work': 'Schemes of Work', 'lesson-plans': 'Lesson Plans', notes: 'Notes',
  exercises: 'Worksheets', tests: 'Exam Papers',
};

export function resourcesBlock(rows) {
  if (!rows?.length) return '';
  const typeOf = r => (CATEGORY[r.resource_type] ? r.resource_type : 'other');
  const levelOf = r => {
    const l = String(r.level || '').toLowerCase();
    if (l === 'primary' || l === 'secondary') return l;
    const i = classInfo(r.class_level);
    return i ? (i.primary ? 'primary' : 'secondary') : '';
  };

  // Level and type pages: "Secondary Exam Papers (212)".
  const typeLinks = ['secondary', 'primary'].flatMap(level => Object.keys(TYPE_SLUG).map(t => {
    const n = rows.filter(r => levelOf(r) === level && typeOf(r) === t).length;
    return n ? `<a href="${esc(levelPath(level, t))}">${level === 'primary' ? 'Primary' : 'Secondary'} ${esc(TYPE_LABEL[t])} <small>${n}</small></a>` : '';
  })).join('');

  // One row per class: the class page, then each subject page in it.
  const classRows = CLASSES.map(code => {
    const inClass = rows.filter(r => classInfo(r.class_level)?.code === code);
    if (!inClass.length) return '';
    const info = classInfo(code);
    const subjects = [...new Set(inClass.map(r => r.subject).filter(Boolean))].sort();
    const subjectLinks = subjects.map(s => {
      const n = inClass.filter(r => r.subject === s).length;
      return `<a href="${esc(hubPath(code, s))}">${esc(info.long)} ${esc(s)} <small>${n}</small></a>`;
    }).join('');
    return `<div class="mw-dir-row"><a class="mw-dir-class" href="${esc(hubPath(code))}">${esc(info.long)}${info.exam ? ' · ' + esc(info.exam) : ''} <small>${count(inClass.length)}</small></a>${subjectLinks}</div>`;
  }).join('');

  const stageLinks = stagePages(rows).map(p => `<a href="${esc(p.path)}">${esc(p.label)} <small>${p.count}</small></a>`).join('');

  const latest = rows.slice(0, 30).map(r => {
    const info = classInfo(r.class_level);
    const meta = [info?.long || r.class_level, r.subject, (CATEGORY[r.resource_type] || CATEGORY.other)[0]].filter(Boolean).join(' · ');
    return `<li><a href="/resources/${esc(slugFor(r.title, r.id))}">${esc(cleanTitle(r.title))}<small>${esc(meta)}</small></a></li>`;
  }).join('');

  return `<section class="mw-dir wrap" aria-label="All teaching resources by class and subject">
<h2>Resources by type</h2><div class="mw-dir-row">${typeLinks}</div>
${stageLinks ? `<h2>O-Level and A-Level subjects</h2><div class="mw-dir-row">${stageLinks}</div>` : ''}
<h2>Resources by class and subject</h2>${classRows}
<h2>Newest resources</h2><ul class="mw-dir-latest">${latest}</ul>
</section>
<style>.mw-dir{margin:10px auto 40px;padding:22px;border:1px solid #e5e7df;border-radius:20px;background:#fffdf7;box-sizing:border-box}.mw-dir h2{margin:22px 0 12px;font-size:20px;color:#183729}.mw-dir h2:first-child{margin-top:0}.mw-dir-row{display:flex;flex-wrap:wrap;gap:8px;margin:0 0 12px}.mw-dir-row a{padding:7px 12px;border-radius:999px;background:#eef5ef;color:#183729;text-decoration:none;font-size:13px;font-weight:650}.mw-dir-row a:hover{background:#dcebe1}.mw-dir-row a.mw-dir-class{background:#244c3b;color:#fff;font-weight:800}.mw-dir-row small{opacity:.7;font-weight:600}.mw-dir-latest{list-style:none;margin:0;padding:0;display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:8px}.mw-dir-latest a{display:block;padding:10px 14px;border-radius:12px;background:#f4f7f2;color:#183729;text-decoration:none;font-weight:650;font-size:14px}.mw-dir-latest a:hover{background:#dcebe1}.mw-dir-latest small{display:block;font-size:12px;font-weight:600;color:#6b7a71}</style>`;
}

// Homepage: notes pages first (what learners search for most), then the largest others.
export function homeBlock(rows) {
  if (!rows?.length) return '';
  const pages = stagePages(rows);
  const picked = [...pages.filter(p => p.type === 'notes'), ...pages.filter(p => p.type !== 'notes')].slice(0, 24);
  if (!picked.length) return '';
  return `<section class="mw-pop" aria-label="Popular notes and exam papers"><div class="mw-pop-in"><h2>Notes and exam papers by subject</h2><ul>${picked.map(p => `<li><a href="${esc(p.path)}">${esc(p.label)}<small>${count(p.count)}</small></a></li>`).join('')}</ul></div></section>
<style>.mw-pop{background:#fffdf7;border-top:1px solid #e5e7df;padding:30px 0}.mw-pop-in{width:min(1160px,calc(100% - 32px));margin:0 auto}.mw-pop h2{margin:0 0 14px;font-size:20px;color:#183729}.mw-pop ul{list-style:none;margin:0;padding:0;display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:8px}.mw-pop a{display:block;padding:10px 14px;border-radius:12px;background:#eef5ef;color:#183729;text-decoration:none;font-weight:650;font-size:14px}.mw-pop a:hover{background:#dcebe1}.mw-pop small{display:block;font-size:12px;font-weight:600;color:#5c6b63}</style>`;
}

async function loadResources() {
  return cached('resources', () => db('resources',
    'select=id,title,level,class_level,subject,resource_type,created_at&is_published=eq.true&order=created_at.desc&limit=3000'));
}

/* ---------------- /jobs ---------------- */

export function jobsBlock(jobs) {
  if (!jobs?.length) return '';
  const cards = jobs.map(j => {
    const meta = [j.employer || j.source_name, j.location, j.school_level, j.deadline ? 'Deadline: ' + niceDate(j.deadline) : ''].filter(Boolean).join(' · ');
    return `<li><a href="/jobs/${esc(slugFor(j.title, j.id))}">${esc(j.title || 'Teaching vacancy')}<small>${esc(meta)}</small></a></li>`;
  }).join('');
  return `<div class="mw-jobs-static"><h3>${jobs.length} open teaching ${jobs.length === 1 ? 'vacancy' : 'vacancies'} in Uganda</h3><ul>${cards}</ul></div>
<style>.mw-jobs-static{grid-column:1/-1}.mw-jobs-static h3{margin:0 0 12px;color:#183729}.mw-jobs-static ul{list-style:none;margin:0;padding:0;display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:10px}.mw-jobs-static a{display:block;padding:14px 16px;border:1px solid #e5e7df;border-radius:14px;background:#fffdf7;color:#183729;text-decoration:none;font-weight:700}.mw-jobs-static a:hover{background:#eef5ef}.mw-jobs-static small{display:block;margin-top:4px;font-size:12px;font-weight:600;color:#6b7a71}</style>`;
}

async function loadJobs() {
  return cached('jobs', () => db('mwalimu_site_content',
    `select=id,title,employer,source_name,location,deadline,school_level&content_type=eq.job&is_published=eq.true&admin_hidden=eq.false` +
    `&or=(deadline.is.null,deadline.gte.${kampalaToday()})&order=created_at.desc&limit=100`));
}

/* ---------------- Apply ---------------- */

export async function addListings(request, response) {
  const type = response.headers.get('Content-Type') || '';
  if (request.method !== 'GET' || response.status !== 200 || !type.includes('text/html')) return response;
  const path = new URL(request.url).pathname.replace(/\.html$/, '').replace(/\/$/, '');

  if (path === '' || path === '/index') {
    const block = homeBlock(await loadResources());
    if (!block) return response;
    let placed = false;
    return new HTMLRewriter()
      .on('footer', { element(e) { if (!placed) { e.before(block, { html: true }); placed = true; } } })
      .transform(response);
  }

  if (path === '/resources') {
    const block = resourcesBlock(await loadResources());
    if (!block) return response;
    let placed = false;
    // After the "Browse by class" links; before the footer if that block is ever removed.
    return new HTMLRewriter()
      .on('nav.class-browse', { element(e) { if (!placed) { e.after(block, { html: true }); placed = true; } } })
      .on('footer', { element(e) { if (!placed) { e.before(block, { html: true }); placed = true; } } })
      .transform(response);
  }

  if (path === '/jobs') {
    const jobs = await loadJobs();
    const block = jobsBlock(jobs);
    if (!block) return response;
    return new HTMLRewriter()
      .on('#jobGrid', { element(e) { e.setInnerContent(block, { html: true }); } })
      .on('#resultCount', { element(e) { e.setInnerContent(`${jobs.length} open ${jobs.length === 1 ? 'vacancy' : 'vacancies'}`); } })
      .transform(response);
  }

  return response;
}
