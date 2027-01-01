// Service worker for the installed Mwalimu app. Older Android browsers only offer "Install" when a
// site has one. It saves no pages or files, so visitors always get the latest version of the site;
// it only shows a friendly message when a page is opened without internet.
const OFFLINE = `<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>No internet | Mwalimu.site</title>
<style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#f7f4eb;color:#183729;font-family:system-ui,-apple-system,"Segoe UI",sans-serif;text-align:center}main{padding:24px;max-width:360px}h1{font-size:24px;margin:0 0 8px}p{margin:0 0 20px;line-height:1.55}button{min-height:48px;padding:0 26px;border:0;border-radius:999px;background:#244c3b;color:#fff;font:700 16px system-ui,sans-serif}</style></head>
<body><main><h1>You are offline</h1><p>Mwalimu.site needs the internet. Check your data or Wi-Fi, then try again.</p><button onclick="location.reload()">Try again</button></main></body></html>`;

self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', event => event.waitUntil(self.clients.claim()));
self.addEventListener('fetch', event => {
  if (event.request.mode !== 'navigate' || event.request.method !== 'GET') return;
  event.respondWith(fetch(event.request).catch(() =>
    new Response(OFFLINE, { status: 503, headers: { 'Content-Type': 'text/html; charset=utf-8' } })));
});
