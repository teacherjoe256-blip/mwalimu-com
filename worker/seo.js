// Applies the SEO engine's decisions to every HTML page the Worker serves:
//  • title/description experiments from public.seo_overrides (status testing or kept)
//  • a "New on Mwalimu.site" block on the homepage and /resources linking to pages that
//    Google has not indexed yet (public.seo_url_status where boosted), so crawlers find them.
// Data is cached for 5 minutes per Worker instance; if Supabase is unreachable pages are served unchanged.
import { db, esc } from '../functions/_lib/site.js';

const TTL_MS = 5 * 60 * 1000;
let cache = { at: 0, data: { overrides: new Map(), boosted: [] } };

async function loadSeo() {
  if (Date.now() - cache.at < TTL_MS) return cache.data;
  try {
    const [overrides, boosted] = await Promise.all([
      db('seo_overrides', 'select=path,title,description&status=in.(testing,kept)'),
      db('seo_url_status', 'select=url&boosted=eq.true&in_sitemap=eq.true&order=first_seen.desc&limit=24'),
    ]);
    cache = { at: Date.now(), data: { overrides: new Map(overrides.map(o => [o.path, o])), boosted: boosted.map(b => b.url) } };
  } catch {
    cache.at = Date.now() - TTL_MS + 30_000; // try again in 30 s
  }
  return cache.data;
}

// "/resources/senior-6-chemistry-…uuid" → "Senior 6 Chemistry"
function labelFor(url) {
  const path = new URL(url).pathname;
  const section = path.split('/')[1];
  const slug = path.split('/').pop().replace(/-?[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i, '');
  const words = slug.split('-').filter(Boolean).map(w => /^[sp]\d$/i.test(w) ? w.toUpperCase() : w.charAt(0).toUpperCase() + w.slice(1));
  return { text: words.join(' ') || 'New page', kind: section === 'jobs' ? 'Job' : section === 'updates' ? 'News' : 'Resource' };
}

function boostBlock(urls) {
  const items = urls.map(u => { const l = labelFor(u); return `<li><a href="${esc(new URL(u).pathname)}"><small>${l.kind}</small>${esc(l.text)}</a></li>`; }).join('');
  return `<section class="mw-new" aria-label="New on Mwalimu.site"><div class="mw-new-in"><h2>New on Mwalimu.site</h2><ul>${items}</ul></div></section>
<style>.mw-new{background:#fffdf7;border-top:1px solid #e5e7df;padding:30px 0}.mw-new-in{width:min(1160px,calc(100% - 32px));margin:0 auto}.mw-new h2{margin:0 0 14px;font-size:20px;color:#183729}.mw-new ul{list-style:none;margin:0;padding:0;display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:8px}.mw-new a{display:block;padding:10px 14px;border-radius:12px;background:#eef5ef;color:#183729;text-decoration:none;font-weight:650;font-size:14px}.mw-new a:hover{background:#dcebe1}.mw-new small{display:block;font-size:11px;font-weight:800;letter-spacing:.06em;text-transform:uppercase;color:#7a877f}</style>`;
}

const BOOST_PAGES = new Set(['/', '/resources']);

export async function applySeo(request, response) {
  const type = response.headers.get('Content-Type') || '';
  if (request.method !== 'GET' || response.status !== 200 || !type.includes('text/html')) return response;
  const path = new URL(request.url).pathname.replace(/\.html$/, '').replace(/\/index$/, '/') || '/';
  const { overrides, boosted } = await loadSeo();
  const o = overrides.get(path);
  const boost = BOOST_PAGES.has(path) && boosted.length ? boostBlock(boosted) : '';
  if (!o && !boost) return response;

  let rw = new HTMLRewriter();
  if (o?.title) {
    rw = rw.on('title', { element(e) { e.setInnerContent(o.title); } })
      .on('meta[property="og:title"]', { element(e) { e.setAttribute('content', o.title); } })
      .on('meta[name="twitter:title"]', { element(e) { e.setAttribute('content', o.title); } });
  }
  if (o?.description) {
    rw = rw.on('meta[name="description"]', { element(e) { e.setAttribute('content', o.description); } })
      .on('meta[property="og:description"]', { element(e) { e.setAttribute('content', o.description); } })
      .on('meta[name="twitter:description"]', { element(e) { e.setAttribute('content', o.description); } });
  }
  if (boost) {
    let placed = false;
    rw = rw.on('footer', { element(e) { if (!placed) { e.before(boost, { html: true }); placed = true; } } });
  }
  return rw.transform(response);
}
