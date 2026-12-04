// /sitemap.xml — built live from Supabase, so every published job, resource and update
// is listed (and every closed or removed one drops out) without editing any file.
import { SITE, db, slugFor, kampalaToday, isoDate } from './_lib/site.js';

const STATIC_PAGES = ['/', '/resources', '/jobs', '/updates', '/academy', '/ai', '/community', '/about', '/contact', '/privacy', '/terms'];

const xmlEsc = s => String(s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&apos;' })[c]);

function entry(path, lastmod) {
  return `  <url><loc>${xmlEsc(SITE + path)}</loc>${lastmod ? `<lastmod>${lastmod}</lastmod>` : ''}</url>`;
}

export async function onRequestGet() {
  const urls = [];
  let newest = '';
  try {
    const today = kampalaToday();
    const [jobs, resources, updates] = await Promise.all([
      db('mwalimu_site_content', `select=id,title,updated_at,created_at&content_type=eq.job&is_published=eq.true&admin_hidden=eq.false&or=(deadline.is.null,deadline.gte.${today})&order=created_at.desc&limit=5000`),
      db('resources', 'select=id,title,updated_at,created_at&is_published=eq.true&order=created_at.desc&limit=5000'),
      db('mwalimu_site_content', 'select=id,title,updated_at,created_at&content_type=eq.update&is_published=eq.true&order=created_at.desc&limit=5000'),
    ]);
    const add = (prefix, rows) => rows.forEach(r => {
      const mod = isoDate(r.updated_at || r.created_at);
      if (mod && mod > newest) newest = mod;
      urls.push(entry(`${prefix}/${slugFor(r.title, r.id)}`, mod));
    });
    add('/jobs', jobs);
    add('/resources', resources);
    add('/updates', updates);
  } catch (e) {
    // If the database is unreachable, still serve the core pages rather than an error.
  }

  const body = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${STATIC_PAGES.map(p => entry(p, ['/', '/jobs', '/resources', '/updates'].includes(p) ? newest : '')).join('\n')}
${urls.join('\n')}
</urlset>
`;
  return new Response(body, {
    headers: { 'Content-Type': 'application/xml; charset=utf-8', 'Cache-Control': 'public, max-age=900, s-maxage=900' },
  });
}
