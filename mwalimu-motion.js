/* mwalimu.site: gentle scroll reveal and card polish shared by all public pages.
   - Content is only hidden once this script runs, so pages stay readable without JavaScript.
   - Honours "reduce motion" settings: no movement, everything shown at once. */
(function () {
  'use strict';
  var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var docEl = document.documentElement;

  var css = [
    /* scroll reveal */
    'html.mw-motion .mw-reveal{opacity:0;transform:translateY(18px);transition:opacity .6s cubic-bezier(.2,.65,.3,1),transform .6s cubic-bezier(.2,.65,.3,1);transition-delay:var(--mw-delay,0ms)}',
    'html.mw-motion .mw-reveal.mw-in{opacity:1;transform:none}',
    /* cards: soft lift on hover */
    '.level-card,.resource-card,.job-card,.homepage-job-card,.course-card,.instructor-card,.mwc-card,.mwc-links a{transition:transform .25s ease,box-shadow .25s ease,border-color .25s ease,opacity .6s cubic-bezier(.2,.65,.3,1)}',
    '@media (hover:hover){.level-card:hover,.resource-card:hover,.job-card:hover,.homepage-job-card:hover,.course-card:hover,.instructor-card:hover,.mwc-card:hover,.mwc-links a:hover{transform:translateY(-4px);box-shadow:0 16px 34px rgba(24,55,41,.12)}}',
    /* page headings: small gold accent */
    '.mw-page h2{position:relative;padding-bottom:10px}',
    '.mw-page h2::after{content:"";position:absolute;left:0;bottom:0;width:44px;height:3px;border-radius:3px;background:linear-gradient(90deg,#B88A3B,#e3c27d)}',
    '.mw-page .mw-panel h2::after,.mwc .mwc-panel h2::after{left:50%;transform:translateX(-50%)}',
    '.mw-page .mw-panel:not(.mwc-panel) h2::after{left:0;transform:none}',
    /* buttons: gentle feedback */
    '.mw-button{transition:transform .2s ease,box-shadow .2s ease,background-color .2s ease}',
    '@media (hover:hover){.mw-button:hover{transform:translateY(-2px);box-shadow:0 10px 22px rgba(36,76,59,.22)}}',
    /* community page cards */
    '.mwc .mwc-card{position:relative;overflow:hidden;background:#fff;border:1px solid #e3e8e1;padding:20px 20px 18px}',
    '.mwc .mwc-card::before{content:"";position:absolute;inset:0 0 auto 0;height:4px;background:linear-gradient(90deg,#244c3b,#3f7a5d)}',
    '.mwc .mwc-card:nth-child(3n+2)::before{background:linear-gradient(90deg,#B88A3B,#e3c27d)}',
    '.mwc .mwc-card:nth-child(3n)::before{background:linear-gradient(90deg,#2f6f73,#5aa3a0)}',
    '.mwc .mwc-card h3::before{content:"";display:inline-block;width:10px;height:10px;margin-right:9px;border-radius:50%;background:#dcebe1;box-shadow:inset 0 0 0 3px #3f7a5d;vertical-align:1px}',
    '.mwc .mwc-links a{position:relative;background:#fff;border:1px solid #e3e8e1;border-left:4px solid #244c3b;padding:18px 44px 18px 18px}',
    '.mwc .mwc-links a:nth-child(2){border-left-color:#B88A3B}',
    '.mwc .mwc-links a:nth-child(3){border-left-color:#2f6f73}',
    '.mwc .mwc-links a:nth-child(4){border-left-color:#7a5c2e}',
    '.mwc .mwc-links a::after{content:"\\2192";position:absolute;right:18px;top:18px;font-weight:800;color:#244c3b;transition:transform .25s ease}',
    '@media (hover:hover){.mwc .mwc-links a:hover{border-color:#cfdcd2}.mwc .mwc-links a:hover::after{transform:translateX(4px)}}',
    '.mwc .mwc-panel{background:linear-gradient(135deg,#183729,#2b5a45);border:0;color:#fff}',
    '.mwc .mwc-panel h2{color:#fff}.mwc .mwc-panel p{color:#dce8e0}',
    '.mwc .mwc-panel .mw-button{background:#B88A3B}',
    '.mwc .mwc-faq summary{list-style:none;position:relative;padding-right:28px}',
    '.mwc .mwc-faq summary::-webkit-details-marker{display:none}',
    '.mwc .mwc-faq summary::after{content:"+";position:absolute;right:4px;top:-2px;font-size:20px;color:#B88A3B;transition:transform .25s ease}',
    '.mwc .mwc-faq[open] summary::after{transform:rotate(45deg)}'
  ].join('\n');
  var style = document.createElement('style');
  style.id = 'mwalimu-motion-styles';
  style.textContent = css;
  (document.head || docEl).appendChild(style);

  if (reduce || !('IntersectionObserver' in window)) return;

  /* What fades in: section headings, cards, panels and page text blocks.
     Carousel slides and the site header are left alone. */
  var TARGETS = [
    '.section-heading', '.section-intro', '.section-head', '.level-card', '.resource-card', '.job-card',
    '.homepage-job-card', '.course-card', '.instructor-card', '.mini-item', '.updates-grid > *',
    '.mw-page > h2', '.mw-page > p', '.mw-page > ul', '.mw-page > ol', '.mw-page > .mw-panel',
    '.mwc-card', '.mwc-links > a', '.mwc-cta', '.mw-footer-inner > *'
  ].join(',');

  docEl.classList.add('mw-motion');
  var io = new IntersectionObserver(function (entries) {
    entries.forEach(function (e) {
      if (e.isIntersecting) { e.target.classList.add('mw-in'); io.unobserve(e.target); }
    });
  }, { rootMargin: '0px 0px -8% 0px', threshold: 0.08 });

  function prepare(root) {
    var els = (root.querySelectorAll ? root.querySelectorAll(TARGETS) : []);
    for (var i = 0; i < els.length; i++) {
      var el = els[i];
      if (el.classList.contains('mw-reveal') || el.closest('.carousel-slide,.site-header,dialog')) continue;
      /* stagger cards that sit side by side */
      var idx = 0, sib = el.previousElementSibling;
      while (sib && idx < 5) { if (sib.classList && sib.classList.contains('mw-reveal')) idx++; sib = sib.previousElementSibling; }
      el.style.setProperty('--mw-delay', (idx * 70) + 'ms');
      el.classList.add('mw-reveal');
      io.observe(el);
    }
  }

  function start() {
    prepare(document);
    /* cards drawn later (jobs, resources, updates) also fade in */
    if ('MutationObserver' in window) {
      var queued = false;
      new MutationObserver(function () {
        if (queued) return;
        queued = true;
        requestAnimationFrame(function () { queued = false; prepare(document); });
      }).observe(document.body, { childList: true, subtree: true });
    }
    /* safety net: never leave content hidden (e.g. printing or an observer that never fires) */
    window.addEventListener('beforeprint', function () {
      var els = document.querySelectorAll('.mw-reveal');
      for (var i = 0; i < els.length; i++) els[i].classList.add('mw-in');
    });
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start);
  else start();
})();
