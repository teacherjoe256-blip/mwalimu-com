// /updates/:slug — one indexable page per education news update, with NewsArticle data.
// Rendered from Supabase on request, so new updates get their own page automatically.
import {
  SITE, ORG, db, slugFor, idFromSlug, esc, oneLine, clip, safeUrl, niceDate, isoDate,
  page, htmlResponse, redirect, notFound, errorPage,
} from '../_lib/site.js';

const FIELDS = 'id,title,summary,body,image_url,link_url,created_at,updated_at';

// Mirrors cleanStory() on /updates: strips navigation and share-bar text picked up by the importer.
export function cleanStory(item) {
  let text = oneLine(item.body);
  const headline = oneLine(item.title);
  const at = text.toLowerCase().lastIndexOf(headline.toLowerCase());
  if (headline && at >= 0) text = text.slice(at + headline.length);
  if (/you are here:/i.test(text)) {
    const crumb = text.match(/you are here:.*?(?:…|\.\.\.)\s*/i);
    text = crumb ? text.slice(crumb.index + crumb[0].length) : text.replace(/^.*?you are here:\s*/i, '');
  }
  text = text.replace(/^\s*\d{1,2}\s+[A-Z][a-z]{2}\s+\d{2}\s+Notice\s+No\s+Comments\s*/i, '')
    .replace(/(?:Share this post|Share on X|Share on Facebook|Share on WhatsApp|Author:).*$/i, '')
    .replace(/(?:Source:\s*[^.]+\.?\s*)?(?:Published\s+\d{4}-\d{2}-\d{2}\.?\s*)?$/i, '')
    .replace(/\s+[A-Z][a-z]+\s+\d{1,2},\s+\d{4}\s*$/, '')
    .replace(/\b(?:Home ABOUT US|Skip to content|Go to Top|Search Search:)\b/gi, ' ')
    .replace(/\s+/g, ' ').trim();
  if (text.length < 45 || text.toLowerCase().replace(/[.\s]/g, '') === headline.toLowerCase().replace(/[.\s]/g, '')) return '';
  return text;
}

export function imageFor(item) {
  let raw = String(item.image_url || '').trim();
  const attr = raw.match(/(?:src|content)\s*=\s*["']([^"']+)["']/i);
  if (attr) raw = attr[1];
  raw = raw.replace(/^['"\s]+|['"\s]+$/g, '');
  if (raw.startsWith('//')) raw = 'https:' + raw;
  return safeUrl(raw);
}

function sourceName(url) {
  try { return new URL(url).hostname.replace(/^www\./, ''); } catch { return ''; }
}

export async function onRequestGet({ params }) {
  const id = idFromSlug(params.slug);
  if (!id) return notFound({ section: '/updates', label: 'Update' });

  let item, more;
  try {
    [item] = await db('mwalimu_site_content', `select=${FIELDS}&id=eq.${id}&content_type=eq.update&is_published=eq.true`);
    if (!item) return notFound({ section: '/updates', label: 'Update' });
    more = await db('mwalimu_site_content', `select=id,title,created_at&content_type=eq.update&is_published=eq.true&id=neq.${id}&order=created_at.desc&limit=6`);
  } catch (e) {
    return errorPage('/updates');
  }

  const canonical = '/updates/' + slugFor(item.title, item.id);
  if (params.slug !== canonical.slice(9)) return redirect(canonical);

  const story = cleanStory(item);
  const sentences = story ? story.split(/(?<=[.!?])\s+(?=[A-Z0-9])/) : [];
  const paras = [];
  for (let i = 0; i < sentences.length; i += 2) paras.push(sentences.slice(i, i + 2).join(' ').trim());
  const link = safeUrl(item.link_url);
  const source = sourceName(link);
  const img = imageFor(item);
  const summary = story || oneLine(item.summary) || `${item.title} — the latest education news for teachers in Uganda.`;

  const ld = [{
    '@type': 'NewsArticle',
    headline: clip(item.title, 110),
    description: clip(summary),
    image: img ? [img] : [SITE + '/mwalimu-social-share.jpg'],
    datePublished: isoDate(item.created_at),
    dateModified: isoDate(item.updated_at || item.created_at),
    mainEntityOfPage: SITE + canonical,
    author: source ? { '@type': 'Organization', name: source, url: `https://${source}/` } : ORG,
    publisher: ORG,
    isBasedOn: link || undefined,
    inLanguage: 'en',
  }];

  const body = `
<div class="item">
  <article class="card">
    <span class="eyebrow">Education news · Uganda</span>
    <h1>${esc(item.title)}</h1>
    <p class="small">${esc([source, niceDate(item.created_at)].filter(Boolean).join(' · '))}</p>
    ${img ? `<img class="hero-img" src="${esc(img)}" alt="${esc(item.title)}" loading="eager" decoding="async" referrerpolicy="no-referrer" onerror="this.remove()">` : ''}
    ${paras.length ? paras.map(p => `<p>${esc(p)}</p>`).join('') : `<p>${esc(img ? 'The source published this update as an image notice, shown above. Open the original source for any further details.' : 'Read the complete report from the original publisher using the link below.')}</p>`}
    ${link ? `<p class="small">Source: <a href="${esc(link)}" target="_blank" rel="noopener">${esc(source || 'original publisher')} ↗</a></p>` : ''}
  </article>
  <aside>
    <div class="card">
      ${link ? `<a class="btn" href="${esc(link)}" target="_blank" rel="noopener">Read the original ↗</a>` : ''}
      <a class="btn secondary" href="/updates">All education updates</a>
      <a class="btn secondary" href="/community">Join the teachers community</a>
      ${more.length ? `<h2>More updates</h2><ul class="related">${more.map(m => `<li><a href="/updates/${esc(slugFor(m.title, m.id))}">${esc(m.title)}<small>${esc(niceDate(m.created_at))}</small></a></li>`).join('')}</ul>` : ''}
    </div>
  </aside>
</div>`;

  return htmlResponse(page({
    title: `${item.title} | Education News Uganda`,
    description: clip(summary),
    path: canonical,
    section: '/updates',
    crumbs: [['/', 'Home'], ['/updates', 'Updates'], [canonical, item.title]],
    ld,
    image: img || undefined,
    body,
  }));
}
