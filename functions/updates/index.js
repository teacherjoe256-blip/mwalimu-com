// /updates — the static news page, except for old shared links of the form
// /updates?article=<id> (and /updates.html?article=<id>, which Cloudflare first redirects here).
// Google indexed those as separate pages, so send them permanently to the article's own page.
import { db, slugFor, SITE } from '../_lib/site.js';

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export async function onRequestGet(context) {
  const id = new URL(context.request.url).searchParams.get('article') || '';
  if (!UUID.test(id)) return context.next();
  try {
    const [item] = await db('mwalimu_site_content', `select=id,title&id=eq.${id}&content_type=eq.update&is_published=eq.true`);
    const location = item ? `${SITE}/updates/${slugFor(item.title, item.id)}` : `${SITE}/updates`;
    return new Response(null, { status: 301, headers: { Location: location, 'Cache-Control': 'public, max-age=3600' } });
  } catch {
    return context.next();
  }
}
