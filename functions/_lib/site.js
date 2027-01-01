// Shared helpers for the server-rendered item pages (/jobs/:slug, /resources/:slug,
// /updates/:slug) and the live sitemap. These run as Cloudflare Pages Functions, so every
// job, resource or update that is published in Supabase gets its own crawlable page
// automatically — nothing needs to be rebuilt or redeployed when new content is added.

export const SITE = 'https://mwalimu.site';
const SUPABASE_URL = 'https://ilzbxafrtxfurccqdpub.supabase.co';
// Public (publishable) key: read access is limited by row-level security to published rows.
const SUPABASE_KEY = 'sb_publishable_xodjAhF80sHdlo_8TyDCEA_B2ZCA5t_';

const UUID_AT_END = /([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})$/i;

/* ---------- Data ---------- */

// Read rows through the Supabase REST API. `query` is a PostgREST query string.
export async function db(table, query) {
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${table}?${query}`, {
    headers: { apikey: SUPABASE_KEY, Authorization: `Bearer ${SUPABASE_KEY}`, Accept: 'application/json' },
    cf: { cacheTtl: 300, cacheEverything: true },
  });
  if (!res.ok) throw new Error(`Supabase ${table} ${res.status}`);
  return res.json();
}

/* ---------- Slugs ---------- */

// Must stay identical to window.mwSlug in /mwalimu-slug.js (used by the listing pages).
export function slugFor(title, id) {
  let base = String(title || '')
    .normalize('NFKD').replace(/[\u0300-\u036f]/g, '')
    .toLowerCase().replace(/&/g, ' and ')
    .replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
  if (base.length > 70) {
    base = base.slice(0, 70);
    const cut = base.lastIndexOf('-');
    if (cut > 30) base = base.slice(0, cut);
  }
  return (base ? base + '-' : '') + id;
}

export function idFromSlug(slug) {
  const m = String(slug || '').match(UUID_AT_END);
  return m ? m[1].toLowerCase() : null;
}

/* ---------- Text ---------- */

export function esc(value) {
  return String(value ?? '').replace(/[&<>"']/g, ch => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[ch]);
}

const ENTITIES = { amp: '&', lt: '<', gt: '>', quot: '"', apos: "'", nbsp: ' ', hellip: '…', ndash: '–', mdash: '—', rsquo: '’', lsquo: '‘', rdquo: '”', ldquo: '“' };
export function decodeText(value) {
  return String(value || '')
    .replace(/<[^>]*>/g, ' ')
    .replace(/&#x([0-9a-f]+);/gi, (_, h) => String.fromCodePoint(parseInt(h, 16)))
    .replace(/&#(\d+);/g, (_, d) => String.fromCodePoint(Number(d)))
    .replace(/&([a-z]+);/gi, (m, n) => ENTITIES[n.toLowerCase()] ?? m)
    .replace(/\u00a0/g, ' ');
}

export function oneLine(value) {
  return decodeText(value).replace(/\s+/g, ' ').trim();
}

// Shorten to a meta-description length on a word boundary.
export function clip(text, max = 158) {
  const t = oneLine(text);
  return t.length > max ? t.slice(0, max - 1).replace(/\s+\S*$/, '') + '…' : t;
}

export function paragraphs(text) {
  return decodeText(text).split(/\n{2,}|\r\n\r\n/).map(p => p.replace(/\s+/g, ' ').trim()).filter(Boolean);
}

export function safeUrl(value) {
  try {
    const u = new URL(String(value || '').trim());
    return u.protocol === 'https:' || u.protocol === 'http:' ? u.href : '';
  } catch { return ''; }
}

export function kampalaToday() {
  return new Intl.DateTimeFormat('en-CA', { timeZone: 'Africa/Kampala', year: 'numeric', month: '2-digit', day: '2-digit' }).format(new Date());
}

// Postgres returns "2026-11-28 12:01:18.29+00"; make it ISO-8601 so Date can parse it.
function parseDate(value) {
  const s = String(value || '');
  if (!s) return null;
  const d = new Date(s.length === 10 ? s + 'T00:00:00+03:00' : s.replace(' ', 'T').replace(/([+-]\d{2})$/, '$1:00'));
  return Number.isNaN(d.getTime()) ? null : d;
}

export function niceDate(value) {
  const d = parseDate(value);
  if (!d) return '';
  return new Intl.DateTimeFormat('en-UG', { day: 'numeric', month: 'long', year: 'numeric', timeZone: 'Africa/Kampala' }).format(d);
}

export function isoDate(value) {
  const d = parseDate(value);
  return d ? d.toISOString() : undefined;
}

/* ---------- Page shell ---------- */

const NAV = [['/', 'Home'], ['/resources', 'Resources'], ['/ai', 'Mwalimu AI'], ['/jobs', 'Jobs'], ['/community', 'Community'], ['/updates', 'Updates']];

const CSS = `
:root{--forest:#244c3b;--forest-deep:#183729;--cream:#f7f4eb;--paper:#fffdf7;--mint:#dcebe1;--ink:#1d2b24;--muted:#5c6b63;--line:#e5e7df;--gold:#B88A3B}
*{box-sizing:border-box}
body{margin:0;background:var(--cream);color:var(--ink);font-family:Inter,ui-sans-serif,system-ui,-apple-system,"Segoe UI",sans-serif;line-height:1.6}
a{color:inherit}
.wrap{width:min(1080px,calc(100% - 32px));margin:0 auto}
.topline{background:var(--forest-deep);color:#edf5ee;text-align:center;padding:8px 14px;font-size:12px;letter-spacing:.04em}
.site-header{position:sticky;top:0;z-index:20;background:rgba(247,244,235,.96);backdrop-filter:blur(14px);border-bottom:1px solid rgba(36,76,59,.1)}
.header-inner{min-height:70px;display:flex;align-items:center;justify-content:space-between;gap:16px;position:relative}
.brand{display:inline-flex;align-items:center;gap:11px;text-decoration:none;white-space:nowrap}
.brand-mark{width:44px;height:44px;border-radius:14px;background:var(--forest-deep);padding:7px;display:grid;place-items:center}
.brand-mark img{width:100%;height:100%;object-fit:contain;display:block}
.brand-name{font-size:22px;font-weight:850;letter-spacing:-1px;color:var(--forest-deep)}
.brand-name span{color:var(--gold)}
.site-nav{display:flex;gap:22px;font-size:13px;font-weight:700;color:#53645a}
.site-nav a{text-decoration:none;padding:8px 0}
.site-nav a.active{color:var(--forest);border-bottom:2px solid var(--gold)}
.menu-toggle{display:none;min-height:44px;padding:10px 16px;border:0;border-radius:14px;background:var(--mint);color:var(--forest-deep);font:800 14px/1 inherit;cursor:pointer}
@media(max-width:760px){.menu-toggle{display:inline-flex;align-items:center}.site-nav{display:none;position:absolute;top:calc(100% + 8px);left:0;right:0;flex-direction:column;gap:3px;padding:12px;background:#fbfcf8;border:1px solid var(--line);border-radius:18px;box-shadow:0 16px 35px rgba(24,55,41,.16)}.site-nav.open{display:flex}.site-nav a{padding:11px 14px;border-radius:12px}.site-nav a.active{background:#eaf3ec;border:0}}
.crumbs{font-size:13px;color:var(--muted);margin:26px 0 0}
.crumbs ol{list-style:none;padding:0;margin:0;display:flex;flex-wrap:wrap;gap:6px}
.crumbs li+li:before{content:"›";margin-right:6px;color:#9aa79f}
.crumbs a{text-decoration:none;color:var(--forest);font-weight:650}
.item{display:grid;grid-template-columns:minmax(0,1fr) 320px;gap:28px;margin:18px 0 56px;align-items:start}
@media(max-width:880px){.item{grid-template-columns:1fr}}
.card{background:var(--paper);border:1px solid var(--line);border-radius:22px;padding:clamp(20px,4vw,34px);box-shadow:0 12px 30px rgba(27,57,42,.06)}
.eyebrow{display:inline-flex;align-items:center;gap:8px;color:var(--forest);font-size:11px;font-weight:850;letter-spacing:1.6px;text-transform:uppercase}
.eyebrow:before{content:"";width:22px;height:2px;background:var(--gold)}
h1{font-family:Georgia,serif;font-size:clamp(30px,5vw,46px);line-height:1.1;letter-spacing:-1px;color:var(--forest-deep);margin:12px 0 10px;overflow-wrap:anywhere}
h2{font-size:19px;color:var(--forest);margin:28px 0 8px}
.lede{color:#46564d;font-size:16px;margin:0 0 6px}
.item p,.item li{color:#3d4d44;overflow-wrap:anywhere}
.chips{display:flex;flex-wrap:wrap;gap:8px;margin:16px 0 4px;padding:0;list-style:none}
.chips li{background:var(--mint);color:var(--forest-deep);padding:6px 12px;border-radius:999px;font-size:12px;font-weight:750}
.facts{margin:0;display:grid;gap:12px}
.facts div{display:grid;gap:2px;padding-bottom:12px;border-bottom:1px solid var(--line)}
.facts div:last-child{border:0;padding-bottom:0}
.facts dt{font-size:11px;font-weight:800;text-transform:uppercase;letter-spacing:.08em;color:#7a877f}
.facts dd{margin:0;font-weight:650;color:var(--ink);overflow-wrap:anywhere}
.btn{display:flex;align-items:center;justify-content:center;text-align:center;min-height:48px;padding:12px 20px;border-radius:999px;background:var(--forest);color:#fff;font-weight:800;text-decoration:none;margin-top:12px;border:0;cursor:pointer;font-size:15px;width:100%}
.btn.secondary{background:var(--mint);color:var(--forest-deep)}
.btn:hover{filter:brightness(1.08)}
.notice{background:#fbf3e2;border:1px solid #ecd9ad;color:#6b4e16;border-radius:16px;padding:14px 16px;margin:16px 0;font-size:14px}
.notice.closed{background:#f8e9e6;border-color:#e8c4bd;color:#7a2e23}
.small{font-size:13px;color:var(--muted)}
.related{margin:0;padding:0;list-style:none;display:grid;gap:8px}
.related a{display:block;padding:11px 14px;border-radius:13px;background:#eef5ef;text-decoration:none;font-weight:650;font-size:14px;color:var(--forest-deep)}
.related a:hover{background:var(--mint)}
.related small{display:block;font-weight:500;color:var(--muted);font-size:12px}
.hero-img{width:100%;max-height:420px;object-fit:cover;border-radius:16px;margin:16px 0 4px;background:#e8efe8}
.mw-footer{margin-top:40px;background:var(--forest-deep);color:#edf5ee;padding:40px 0 18px}
.mw-footer .cols{display:grid;grid-template-columns:repeat(auto-fit,minmax(160px,1fr));gap:24px}
.mw-footer h2{font-size:12px;text-transform:uppercase;letter-spacing:.08em;color:var(--gold);margin:0 0 10px}
.mw-footer a{display:block;color:#e1ebe4;text-decoration:none;font-size:14px;padding:3px 0}
.mw-footer a:hover{color:#fff;text-decoration:underline}
.mw-footer .logo{font-size:24px;font-weight:800;color:#fff;letter-spacing:-.04em}
.mw-footer .logo span{color:var(--gold)}
.mw-footer .bottom{margin-top:26px;padding-top:14px;border-top:1px solid rgba(255,255,255,.16);font-size:13px;color:#c6d6cc;display:flex;justify-content:space-between;flex-wrap:wrap;gap:8px}
`;

export function breadcrumbLd(items) {
  return {
    '@type': 'BreadcrumbList',
    itemListElement: items.map(([url, name], i) => ({ '@type': 'ListItem', position: i + 1, name, item: SITE + url })),
  };
}

function crumbsHtml(items) {
  return `<nav class="crumbs" aria-label="Breadcrumb"><ol>${items.map(([url, name], i) =>
    i === items.length - 1 ? `<li aria-current="page">${esc(name)}</li>` : `<li><a href="${esc(url)}">${esc(name)}</a></li>`).join('')}</ol></nav>`;
}

// Escape a JSON-LD payload so it cannot close its <script> tag.
function ldScript(data) {
  return `<script type="application/ld+json">${JSON.stringify(data).replace(/</g, '\\u003c')}</script>`;
}

export function page({ title, description, path, section, crumbs, ld = [], image, ogType = 'article', noindex = false, body }) {
  const url = SITE + path;
  const img = image || SITE + '/mwalimu-social-share.jpg';
  const graph = { '@context': 'https://schema.org', '@graph': [breadcrumbLd(crumbs), ...ld] };
  return `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(title)}</title>
<meta name="description" content="${esc(description)}">
<meta name="robots" content="${noindex ? 'noindex, follow' : 'index, follow, max-image-preview:large, max-snippet:-1'}">
<link rel="canonical" href="${esc(url)}">
<link rel="icon" type="image/svg+xml" href="/favicon.svg">
<link rel="manifest" href="/manifest.webmanifest">
<link rel="alternate icon" type="image/png" href="/favicon-32.png">
<link rel="apple-touch-icon" href="/apple-touch-icon.png">
<meta name="theme-color" content="#244c3b">
<meta property="og:type" content="${ogType}">
<meta property="og:locale" content="en_UG">
<meta property="og:site_name" content="Mwalimu.site">
<meta property="og:title" content="${esc(title)}">
<meta property="og:description" content="${esc(description)}">
<meta property="og:url" content="${esc(url)}">
<meta property="og:image" content="${esc(img)}">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="${esc(title)}">
<meta name="twitter:description" content="${esc(description)}">
<meta name="twitter:image" content="${esc(img)}">
${ldScript(graph)}
<style>${CSS}</style>
</head>
<body>
<div class="topline">A home for Uganda's teachers, ideas and opportunities</div>
<header class="site-header">
  <div class="wrap header-inner">
    <a class="brand" href="/" aria-label="Mwalimu home"><span class="brand-mark" aria-hidden="true"><img src="/mwalimu-emblem.svg" alt=""></span><span class="brand-name">mwalimu<span>.site</span></span></a>
    <nav class="site-nav" id="siteNav" aria-label="Main navigation">
      ${NAV.map(([href, label]) => `<a href="${href}"${href === section ? ' class="active"' : ''}>${label}</a>`).join('')}
    </nav>
    <button class="menu-toggle" id="menuToggle" type="button" aria-expanded="false" aria-controls="siteNav">Menu ☰</button>
  </div>
</header>
<main class="wrap">
${crumbsHtml(crumbs)}
${body}
</main>
<footer class="mw-footer" role="contentinfo">
  <div class="wrap">
    <div class="cols">
      <div><a class="logo" href="/">mwalimu<span>.site</span></a><p style="color:#d4e1d8;font-size:14px">Uganda's digital platform for teachers — resources, jobs, professional development, AI support and an educator community.</p></div>
      <div><h2>Explore</h2><a href="/resources">Teaching resources</a><a href="/jobs">Teaching jobs in Uganda</a><a href="/academy">Mwalimu Academy</a><a href="/ai">AI tools for teachers</a><a href="/updates">Education updates</a></div>
      <div><h2>About &amp; Contact</h2><a href="/about">About mwalimu.site</a><a href="/contact">Contact us</a><a href="/privacy">Privacy policy</a><a href="/terms">Terms of use</a><a href="/community">Teachers community</a></div>
    </div>
    <div class="bottom"><span>© mwalimu.site ${new Date().getFullYear()}</span><span>Built for the people who teach.</span></div>
  </div>
</footer>
<script>(()=>{const b=document.getElementById('menuToggle'),n=document.getElementById('siteNav');b&&b.addEventListener('click',()=>{const o=n.classList.toggle('open');b.setAttribute('aria-expanded',String(o));});})();</script>
<script src="/mwalimu-analytics.js" defer></script>
<script src="/mwalimu-install.js" defer></script>
<script src="/mwalimu-motion.js" defer></script>
</body>
</html>`;
}

export function htmlResponse(html, status = 200, maxAge = 600) {
  return new Response(html, {
    status,
    headers: {
      'Content-Type': 'text/html; charset=utf-8',
      // Browsers re-check after 10 minutes; Cloudflare's edge keeps a copy for the same time.
      'Cache-Control': status === 200 ? `public, max-age=${maxAge}, s-maxage=${maxAge}` : 'no-store',
    },
  });
}

export function redirect(path) {
  return new Response(null, { status: 301, headers: { Location: SITE + path, 'Cache-Control': 'public, max-age=3600' } });
}

export function notFound({ section, label }) {
  const html = page({
    title: `${label} not found | Mwalimu.site`,
    description: `This ${label.toLowerCase()} is no longer available on Mwalimu.site.`,
    path: section, section, noindex: true,
    crumbs: [['/', 'Home'], [section, label === 'Vacancy' ? 'Jobs' : label === 'Resource' ? 'Resources' : 'Updates'], ['', 'Not found']],
    body: `<div class="item" style="grid-template-columns:1fr"><div class="card"><span class="eyebrow">Not found</span><h1>This ${esc(label.toLowerCase())} is no longer available</h1><p class="lede">It may have been removed or replaced. Browse the latest listings instead.</p><a class="btn" style="max-width:320px" href="${section}">Go to ${esc(section.slice(1))} →</a></div></div>`,
  });
  return htmlResponse(html, 404);
}

export function errorPage(section) {
  const html = page({
    title: 'Temporarily unavailable | Mwalimu.site', description: 'Please try again shortly.', path: section, section, noindex: true,
    crumbs: [['/', 'Home'], ['', 'Temporarily unavailable']],
    body: `<div class="item" style="grid-template-columns:1fr"><div class="card"><h1>We couldn't load this page just now</h1><p class="lede">Please refresh in a moment.</p><a class="btn" style="max-width:320px" href="${section}">Back to ${esc(section.slice(1))}</a></div></div>`,
  });
  return new Response(html, { status: 503, headers: { 'Content-Type': 'text/html; charset=utf-8', 'Retry-After': '120', 'Cache-Control': 'no-store' } });
}

export const ORG = { '@type': 'Organization', '@id': SITE + '/#organization', name: 'Mwalimu.site', url: SITE + '/', logo: SITE + '/apple-touch-icon.png' };
