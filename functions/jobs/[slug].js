// /jobs/:slug — one indexable page per teaching vacancy, with JobPosting structured data
// so listings can appear in Google's job search. Pages are rendered from Supabase on
// request, so every vacancy added later gets its own page automatically.
import {
  SITE, ORG, db, slugFor, idFromSlug, esc, oneLine, clip, paragraphs, safeUrl, kampalaToday,
  niceDate, isoDate, page, htmlResponse, redirect, notFound, errorPage,
} from '../_lib/site.js';

const FIELDS = 'id,title,summary,body,link_url,employer,location,deadline,employment_type,qualifications,application_url,source_url,source_name,posted_at,last_checked_at,created_at,updated_at,school_level,subjects,roles,contact_email,contact_phone,contact_whatsapp,how_to_apply';

// Boilerplate that job-board scrapers pick up around the real vacancy text.
const JUNK = [
  /Get DAILY Job Updates.*?Follow Channel/gi,
  /Report This Job/gi,
  /Get alerts for jobs like this\s*Turn on to receive notifications/gi,
  /Checking (?:application )?availability…?/gi,
  /Search by job category\s*Browse all job categories/gi,
  /Related Jobs.*?View more jobs on [A-Z][\w]+/gi,
  /How to Apply\s*(?=Job Summary|$)/gi,
  /Job Summary\s+Job title\b.*$/gis,
];

export function cleanJobText(text) {
  let t = String(text || '');
  for (const re of JUNK) t = t.replace(re, ' ');
  return t.replace(/^[\s,;:.-]+/, '').replace(/[ \t]{2,}/g, ' ').trim();
}

export function employerName(job) {
  return oneLine(job.employer).split(/\s+\|\s+/)[0].trim();
}

export function jobLocation(job) {
  if (job.location) return oneLine(job.location);
  const m = oneLine(job.body).match(/\bLocation\s+([A-Z][A-Za-z' .-]{1,40}?)\s+(?:Country|Contract|Job category|Deadline)\b/);
  return m ? m[1].trim() : '';
}

// "a, b" columns → only values that are safe to put in a mailto:, tel: or wa.me link.
const list = (value, ok) => String(value || '').split(',').map(s => s.trim()).filter(s => ok.test(s));
export function jobContacts(job) {
  return {
    emails: list(job.contact_email, /^[^\s@<>"'?&]+@[^\s@<>"'?&]+\.[a-z]{2,}$/i),
    phones: list(job.contact_phone, /^\+\d{9,15}$/),
    whatsapp: list(job.contact_whatsapp, /^\+\d{9,15}$/),
  };
}
// +256772123456 → 0772 123456, the way numbers are written in Uganda.
export const nicePhone = p => /^\+256\d{9}$/.test(p) ? `0${p.slice(4, 7)} ${p.slice(7)}` : p;

const TYPE_MAP = { 'full-time': 'FULL_TIME', 'full time': 'FULL_TIME', 'part-time': 'PART_TIME', 'part time': 'PART_TIME', contract: 'CONTRACTOR', temporary: 'TEMPORARY', internship: 'INTERN', volunteer: 'VOLUNTEER' };
function schemaType(value) {
  const key = String(value || '').toLowerCase().trim();
  return TYPE_MAP[key] || Object.entries(TYPE_MAP).find(([k]) => key.includes(k))?.[1];
}


export async function onRequestGet({ params }) {
  const id = idFromSlug(params.slug);
  if (!id) return notFound({ section: '/jobs', label: 'Vacancy' });

  let job, related;
  try {
    [job] = await db('mwalimu_site_content', `select=${FIELDS}&id=eq.${id}&content_type=eq.job&is_published=eq.true&admin_hidden=eq.false`);
    if (!job) return notFound({ section: '/jobs', label: 'Vacancy' });
    const today = kampalaToday();
    related = await db('mwalimu_site_content',
      `select=id,title,employer,location,deadline,school_level&content_type=eq.job&is_published=eq.true&admin_hidden=eq.false&id=neq.${id}` +
      `&or=(deadline.is.null,deadline.gte.${today})&order=created_at.desc&limit=40`);
  } catch (e) {
    return errorPage('/jobs');
  }

  const canonical = '/jobs/' + slugFor(job.title, job.id);
  if (params.slug !== canonical.slice(6)) return redirect(canonical);

  const today = kampalaToday();
  const closed = !!(job.deadline && job.deadline < today);
  const employer = employerName(job);
  const location = jobLocation(job);
  const level = job.school_level || '';
  const subjects = String(job.subjects || '').split(',').map(s => s.trim()).filter(Boolean);
  const sourceUrl = safeUrl(job.source_url) || safeUrl(job.link_url);
  const applyUrl = safeUrl(job.application_url) || sourceUrl;
  const details = paragraphs(cleanJobText(job.body)).filter(p => !/^Qualifications and requirements:/i.test(p));
  const qualifications = cleanJobText(job.qualifications);
  const { emails, phones, whatsapp } = jobContacts(job);
  const hasContacts = emails.length + phones.length + whatsapp.length > 0;
  const mailto = e => `mailto:${e}?subject=${encodeURIComponent(`Application: ${job.title}`)}`;
  const waLink = p => `https://wa.me/${p.slice(1)}?text=${encodeURIComponent(`Hello, I saw the ${job.title} vacancy on Mwalimu.site and I would like to apply.`)}`;
  const posted = job.posted_at || job.created_at;

  const intro = `${employer || 'A school'} ${closed ? 'was recruiting' : 'is recruiting'} a ${job.title}${location ? ` in ${location}` : ''}, Uganda` +
    `${level ? ` (${level.toLowerCase()} level)` : ''}.` + (job.deadline ? ` ${closed ? 'Applications closed on' : 'Apply by'} ${niceDate(job.deadline)}.` : '');

  const descriptionHtml = [
    `<p>${esc(intro)}</p>`,
    subjects.length ? `<p><strong>Subjects:</strong> ${esc(subjects.join(', '))}</p>` : '',
    qualifications ? `<p><strong>Qualifications and requirements:</strong> ${esc(qualifications)}</p>` : '',
    job.roles ? `<p><strong>Roles:</strong> ${esc(oneLine(job.roles))}</p>` : '',
    ...details.map(p => `<p>${esc(p)}</p>`),
  ].filter(Boolean).join('');

  const ld = [];
  if (!closed) {
    ld.push({
      '@type': 'JobPosting',
      title: job.title,
      description: descriptionHtml,
      datePosted: isoDate(posted),
      validThrough: job.deadline ? `${job.deadline}T23:59:59+03:00` : undefined,
      employmentType: schemaType(job.employment_type),
      hiringOrganization: { '@type': 'Organization', name: employer || 'School in Uganda', ...(sourceUrl ? { sameAs: sourceUrl } : {}) },
      jobLocation: { '@type': 'Place', address: { '@type': 'PostalAddress', ...(location ? { addressLocality: location } : {}), addressCountry: 'UG' } },
      industry: 'Education',
      occupationalCategory: '25-0000 Educational Instruction and Library Occupations',
      qualifications: qualifications || undefined,
      directApply: false,
      identifier: { '@type': 'PropertyValue', name: 'Mwalimu.site', value: job.id },
      url: SITE + canonical,
    });
  }

  const relevant = related
    .map(r => ({ r, score: (r.school_level === level ? 2 : 0) + (location && r.location === location ? 2 : 0) }))
    .sort((a, b) => b.score - a.score).slice(0, 8).map(x => x.r);

  const metaDesc = clip(`${job.title} vacancy${employer ? ` at ${employer}` : ''}${location ? `, ${location}` : ''}, Uganda. ` +
    `${job.deadline ? `Deadline ${niceDate(job.deadline)}. ` : ''}${subjects.length ? `Subjects: ${subjects.join(', ')}. ` : ''}Requirements and how to apply on Mwalimu.site.`);

  const facts = [
    ['Employer', employer], ['Location', location ? `${location}, Uganda` : 'Uganda'], ['School level', level],
    ['Subjects', subjects.join(', ')], ['Employment type', job.employment_type],
    ['Application deadline', job.deadline ? niceDate(job.deadline) : 'See the original notice'],
    ['Posted', niceDate(posted)], ['Source', oneLine(job.source_name)],
    ['Last checked', job.last_checked_at ? niceDate(job.last_checked_at) : ''],
  ].filter(([, v]) => v);

  const body = `
<div class="item">
  <article class="card">
    <span class="eyebrow">${esc(level ? level + ' teaching job' : 'Teaching job')} in Uganda</span>
    <h1>${esc(job.title)}${employer ? ` <span style="display:block;font-size:.55em;color:#46564d;margin-top:8px">${esc(employer)}${location ? ' · ' + esc(location) : ''}</span>` : ''}</h1>
    ${closed ? `<div class="notice closed"><strong>This vacancy has closed.</strong> The deadline was ${esc(niceDate(job.deadline))}. See <a href="/jobs">current teaching jobs in Uganda</a>.</div>` : ''}
    <p class="lede">${esc(intro)}</p>
    ${subjects.length ? `<ul class="chips">${subjects.map(s => `<li>${esc(s)}</li>`).join('')}${level ? `<li>${esc(level)}</li>` : ''}</ul>` : ''}
    ${qualifications ? `<h2>Qualifications and requirements</h2><p>${esc(qualifications)}</p>` : ''}
    ${job.roles ? `<h2>Roles and responsibilities</h2><p>${esc(oneLine(job.roles))}</p>` : ''}
    ${details.length ? `<h2>Vacancy details</h2>${details.map(p => `<p>${esc(p)}</p>`).join('')}` : ''}
    <h2>How to apply</h2>
    ${job.how_to_apply ? `<p>${esc(oneLine(job.how_to_apply))}</p>` : ''}
    ${hasContacts ? `${job.how_to_apply ? '' : `<p>Contact ${esc(employer || 'the school')} directly${job.deadline && !closed ? ` before ${esc(niceDate(job.deadline))}` : ''}.</p>`}
    <dl class="facts">
      ${emails.length ? `<div><dt>Email</dt><dd>${emails.map(e => `<a href="${esc(mailto(e))}" style="overflow-wrap:anywhere">${esc(e)}</a>`).join('<br>')}</dd></div>` : ''}
      ${phones.length ? `<div><dt>Phone</dt><dd>${phones.map(p => `<a href="tel:${esc(p)}">${esc(nicePhone(p))}</a>`).join('<br>')}</dd></div>` : ''}
      ${whatsapp.length ? `<div><dt>WhatsApp</dt><dd>${whatsapp.map(p => `<a href="${esc(waLink(p))}" target="_blank" rel="noopener nofollow">${esc(nicePhone(p))}</a>`).join('<br>')}</dd></div>` : ''}
    </dl>` : applyUrl ? `<p>Open the ${sourceUrl ? 'original vacancy notice' : 'application page'} to confirm the full requirements and application steps, then apply directly to the employer${job.deadline ? ` before ${esc(niceDate(job.deadline))}` : ''}.</p>` : ''}
    <div class="notice"><strong>Stay safe:</strong> genuine schools never ask teachers to pay to be shortlisted or interviewed. Check every vacancy with the employer before sending money or documents.</div>
  </article>
  <aside>
    <div class="card">
      <dl class="facts">${facts.map(([k, v]) => `<div><dt>${esc(k)}</dt><dd>${esc(v)}</dd></div>`).join('')}</dl>
      ${!closed && emails.length ? `<a class="btn" href="${esc(mailto(emails[0]))}">Apply by email</a>` : ''}
      ${!closed && whatsapp.length ? `<a class="btn" href="${esc(waLink(whatsapp[0]))}" target="_blank" rel="noopener nofollow">Apply on WhatsApp</a>` : ''}
      ${!closed && phones.length ? `<a class="btn${emails.length + whatsapp.length ? ' secondary' : ''}" href="tel:${esc(phones[0])}">Call ${esc(nicePhone(phones[0]))}</a>` : ''}
      ${!closed && applyUrl && (!hasContacts || applyUrl !== sourceUrl) ? `<a class="btn${hasContacts ? ' secondary' : ''}" href="${esc(applyUrl)}" target="_blank" rel="noopener nofollow">${sourceUrl ? 'Apply / view vacancy' : 'Apply online'} ↗</a>` : ''}
      ${sourceUrl && (sourceUrl !== applyUrl || (hasContacts && !closed)) ? `<a class="btn secondary" href="${esc(sourceUrl)}" target="_blank" rel="noopener nofollow">Original notice ↗</a>` : ''}
      <a class="btn secondary" href="/jobs">All teaching jobs</a>
      <a class="btn secondary" href="/community">Get job alerts on WhatsApp</a>
    </div>
  </aside>
</div>
${relevant.length ? `<section class="card" style="margin-bottom:40px"><h2 style="margin-top:0">More teaching jobs in Uganda</h2><ul class="related">${relevant.map(r => {
    const loc = jobLocation(r); const emp = employerName(r);
    return `<li><a href="/jobs/${esc(slugFor(r.title, r.id))}">${esc(r.title)}<small>${esc([emp, loc, r.school_level, r.deadline && 'Apply by ' + niceDate(r.deadline)].filter(Boolean).join(' · '))}</small></a></li>`;
  }).join('')}</ul></section>` : ''}`;

  return htmlResponse(page({
    title: `${job.title}${employer ? ' at ' + employer : ''}${location ? ', ' + location : ''} | Teaching Job in Uganda`,
    description: metaDesc,
    path: canonical,
    section: '/jobs',
    crumbs: [['/', 'Home'], ['/jobs', 'Teaching jobs'], [canonical, job.title]],
    ld,
    noindex: closed,
    body,
  }));
}
