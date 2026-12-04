// Worker entry for mwalimu.site: serves the static site and runs the dynamic pages
// (individual jobs, resources and updates, and the sitemap) that were written as Pages Functions.
import { onRequestGet as jobPage } from '../functions/jobs/[slug].js';
import { onRequestGet as resourcePage } from '../functions/resources/[slug].js';
import { onRequestGet as updatePage } from '../functions/updates/[slug].js';
import { onRequestGet as sitemap } from '../functions/sitemap.xml.js';

const PAGES = { jobs: jobPage, resources: resourcePage, updates: updatePage };

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === 'GET' || request.method === 'HEAD') {
      if (url.pathname === '/sitemap.xml') return sitemap();
      const m = url.pathname.match(/^\/(jobs|resources|updates)\/([^/]+)\/?$/);
      if (m) return PAGES[m[1]]({ params: { slug: decodeURIComponent(m[2]) } });
    }
    return env.ASSETS.fetch(request);
  }
};
