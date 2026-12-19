// Worker entry for mwalimu.site: serves the static site and runs the dynamic pages
// (individual jobs, resources and updates, and the sitemap) that were written as Pages Functions.
import { onRequestGet as jobPage } from '../functions/jobs/[slug].js';
import { onRequestGet as resourcePage } from '../functions/resources/[slug].js';
import { onRequestGet as updatePage } from '../functions/updates/[slug].js';
import { onRequestGet as sitemap } from '../functions/sitemap.xml.js';
import { onRequestGet as oldUpdateLink } from '../functions/updates/index.js';
import { applySeo } from './seo.js';
import { addListings } from './listings.js';
import { handleFiles } from './files.js';

const PAGES = { jobs: jobPage, resources: resourcePage, updates: updatePage };

export default {
  async fetch(request, env) {
    return applySeo(request, await addListings(request, await route(request, env)));
  }
};

async function route(request, env) {
    const url = new URL(request.url);
    if (url.pathname === '/api/files') return handleFiles(request, env);
    if (request.method === 'GET' || request.method === 'HEAD') {
      if (url.pathname === '/sitemap.xml') return sitemap();
      // Old shared links /updates?article=<id> and /updates.html?article=<id> → the article's own page.
      if ((url.pathname === '/updates' || url.pathname === '/updates.html') && url.searchParams.has('article')) {
        return oldUpdateLink({ request, next: () => env.ASSETS.fetch(request) });
      }
      const m = url.pathname.match(/^\/(jobs|resources|updates)\/([^/]+)\/?$/);
      if (m) return PAGES[m[1]]({ params: { slug: decodeURIComponent(m[2]) } });
    }
    return env.ASSETS.fetch(request);
}
