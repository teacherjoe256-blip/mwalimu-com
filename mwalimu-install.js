/* mwalimu.site: the "Install Mwalimu" pop-up on public pages.
   - Chrome, Edge, Samsung Internet…: the Install button opens the browser's own install window.
     The pop-up waits for the browser to say the site can be installed (beforeinstallprompt), so it
     never appears where installing is impossible or already done.
   - iPhone and iPad: Apple gives websites no install button, so the pop-up shows the steps.
   - "Not now" hides it for 14 days. It is never shown inside the installed app. */
(() => {
  if ('serviceWorker' in navigator) navigator.serviceWorker.register('/sw.js').catch(() => {});

  const LATER = 'mw-install-later', WAIT_DAYS = 14, DELAY_MS = 4000;
  const standalone = matchMedia('(display-mode: standalone)').matches || navigator.standalone === true;
  if (standalone) return;

  const snoozed = () => { try { return Number(localStorage.getItem(LATER) || 0) > Date.now(); } catch { return false; } };
  const snooze = () => { try { localStorage.setItem(LATER, String(Date.now() + WAIT_DAYS * 86400000)); } catch { /* storage blocked */ } };

  let installEvent = null, card = null;
  const close = () => { card?.remove(); card = null; };

  function show(ios) {
    if (card || snoozed()) return;
    if (!document.getElementById('mw-install-styles')) {
      const style = document.createElement('style');
      style.id = 'mw-install-styles';
      // z-index 39: under the site menu and the sign-in window, like the emails card.
      style.textContent = `
#mwInstallCard{position:fixed;z-index:39;left:12px;right:12px;bottom:calc(12px + env(safe-area-inset-bottom));max-width:420px;margin:0 auto;box-sizing:border-box;padding:16px 18px;background:#fffdf7;border:1px solid #cfdacf;border-radius:18px;box-shadow:0 12px 34px rgba(24,55,41,.22);color:#183729;font-family:Inter,system-ui,-apple-system,"Segoe UI",sans-serif;line-height:1.45;animation:mw-install-in .35s ease-out}
@keyframes mw-install-in{from{transform:translateY(24px);opacity:0}}
@media(prefers-reduced-motion:reduce){#mwInstallCard{animation:none}}
#mwInstallCard .mwi-top{display:flex;gap:14px;align-items:center}
#mwInstallCard img{flex:none;width:52px;height:52px}
#mwInstallCard strong{display:block;font-size:17px}
#mwInstallCard p,#mwInstallCard ol{margin:2px 0 0;font-size:14px;color:#4d5d54}
#mwInstallCard ol{margin-top:12px;padding-left:22px;color:#183729}
#mwInstallCard li{margin:4px 0}
#mwInstallCard li svg{width:18px;height:18px;vertical-align:-3px}
#mwInstallCard .mwi-buttons{display:flex;gap:8px;margin-top:14px}
#mwInstallCard button{min-height:44px;padding:0 22px;border:0;border-radius:999px;background:none;color:#244c3b;font:700 14px/1 inherit;font-family:inherit;font-weight:700;font-size:14px;cursor:pointer}
#mwInstallCard .mwi-go{background:#244c3b;color:#fff}
#mwInstallCard button:focus-visible{outline:3px solid #B88A3B;outline-offset:2px}
body:has(#emailNewsCard) #mwInstallCard{display:none}`; // one card at a time
      document.head.append(style);
    }
    card = document.createElement('section');
    card.id = 'mwInstallCard';
    card.setAttribute('aria-label', 'Install Mwalimu');
    card.innerHTML = `
<div class="mwi-top"><img src="/app-icon-192.png" alt=""><div><strong>Install Mwalimu</strong><p>Open resources, jobs and AI tools straight from your ${ios || /Android/i.test(navigator.userAgent) ? 'home screen' : 'desktop'}.</p></div></div>
${ios ? `<ol><li>Tap the Share button <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 15V3M8 7l4-4 4 4M7 11H5v10h14V11h-2"/></svg> in your browser</li><li>Choose <b>Add to Home Screen</b></li></ol>` : ''}
<div class="mwi-buttons">${ios ? '' : '<button type="button" class="mwi-go">Install</button>'}<button type="button" class="mwi-later${ios ? ' mwi-go' : ''}">${ios ? 'Got it' : 'Not now'}</button></div>`;
    card.querySelector('.mwi-later').addEventListener('click', () => { snooze(); close(); });
    if (!ios) card.querySelector('.mwi-go').addEventListener('click', async () => {
      const event = installEvent;
      installEvent = null; // the browser allows each event to be used once
      close();
      if (!event) return;
      event.prompt();
      const { outcome } = await event.userChoice;
      if (outcome !== 'accepted') snooze();
    });
    document.body.append(card);
  }

  const soon = ios => setTimeout(() => { if (ios || installEvent) show(ios); }, Math.max(0, DELAY_MS - performance.now()));

  addEventListener('beforeinstallprompt', event => {
    event.preventDefault(); // our pop-up replaces the browser's own small bar
    installEvent = event;
    soon(false);
  });
  addEventListener('appinstalled', () => { installEvent = null; close(); });

  // iPadOS calls itself a Mac, but only iPads have a touch screen. Browsers inside other apps
  // (WhatsApp, Facebook…) cannot add to the home screen; they leave "Safari/" out or name themselves.
  const ua = navigator.userAgent;
  const isIos = /iPhone|iPad|iPod/.test(ua) || (/Macintosh/.test(ua) && navigator.maxTouchPoints > 1);
  if (isIos && /Safari\//.test(ua) && !/FBAN|FBAV|Instagram|WhatsApp|Line\/|GSA\//.test(ua)) soon(true);
})();
