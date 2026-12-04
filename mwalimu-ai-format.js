/* Mwalimu AI — answer formatting and typing effect.
   renderMarkdown() turns the AI's Markdown (##, **bold**, dashes, numbered lists, tables)
   into real page elements. It builds elements with textContent only and never uses
   innerHTML, so text coming from the AI cannot inject HTML or scripts. */
(function (global) {
  'use strict';

  function el(tag, text) {
    var n = document.createElement(tag);
    if (text != null) n.textContent = text;
    return n;
  }

  function safeUrl(raw) {
    try {
      var u = new URL(String(raw).trim(), location.origin);
      return (u.protocol === 'http:' || u.protocol === 'https:' || u.protocol === 'mailto:') ? u.href : '';
    } catch (e) { return ''; }
  }

  // ---- inline: **bold**, *italic*, `code`, [text](url), <br> ----------------
  var INLINE_SRC = '(\\*\\*[^*\\n]+?\\*\\*|`[^`\\n]+`|\\*[^*\\s][^*\\n]*?\\*|\\[[^\\]\\n]+\\]\\([^)\\s]+\\))';

  function inline(parent, text) {
    var parts = String(text).split(/<br\s*\/?>/i);
    parts.forEach(function (part, i) {
      if (i > 0) parent.appendChild(document.createElement('br'));
      inlineSegment(parent, part);
    });
  }

  function inlineSegment(parent, text) {
    var last = 0, m;
    // a fresh regex per call: inline() calls itself for nested text, so a shared one would loop forever
    var re = new RegExp(INLINE_SRC, 'g');
    while ((m = re.exec(text))) {
      if (m.index > last) parent.appendChild(document.createTextNode(text.slice(last, m.index)));
      var t = m[0], node;
      if (t.indexOf('**') === 0) {
        node = el('strong'); inline(node, t.slice(2, -2));
      } else if (t.charAt(0) === '`') {
        node = el('code', t.slice(1, -1));
      } else if (t.charAt(0) === '[') {
        var mm = /^\[([^\]]+)\]\(([^)\s]+)\)$/.exec(t), url = mm && safeUrl(mm[2]);
        if (url) {
          node = el('a'); node.href = url; node.target = '_blank'; node.rel = 'noopener noreferrer';
          node.textContent = mm[1];
        } else node = document.createTextNode(t);
      } else {
        node = el('em'); inline(node, t.slice(1, -1));
      }
      parent.appendChild(node);
      last = m.index + t.length;
    }
    if (last < text.length) parent.appendChild(document.createTextNode(text.slice(last)));
  }

  // ---- block level ----------------------------------------------------------
  var RE_FENCE = /^\s*```/;
  var RE_HEAD = /^\s{0,3}(#{1,6})\s+(.*?)\s*#*\s*$/;
  var RE_HR = /^\s*([-*_])(\s*\1){2,}\s*$/;
  var RE_LIST = /^(\s*)([-*•+]|\d{1,3}[.)])\s+(.*)$/;
  var RE_QUOTE = /^\s{0,3}>\s?(.*)$/;
  var RE_TSEP = /^\s*\|?\s*:?-{2,}:?\s*(\|\s*:?-{2,}:?\s*)*\|?\s*$/;

  function indentOf(s) { return s.replace(/\t/g, '    ').length; }

  function splitRow(line) {
    var s = line.trim();
    if (s.charAt(0) === '|') s = s.slice(1);
    if (s.charAt(s.length - 1) === '|' && s.charAt(s.length - 2) !== '\\') s = s.slice(0, -1);
    return s.split(/(?<!\\)\|/).map(function (c) { return c.replace(/\\\|/g, '|').trim(); });
  }

  function startsBlock(line, next) {
    if (!line.trim()) return true;
    if (RE_FENCE.test(line) || RE_HEAD.test(line) || RE_HR.test(line) || RE_LIST.test(line) || RE_QUOTE.test(line)) return true;
    if (line.indexOf('|') >= 0 && next != null && RE_TSEP.test(next) && next.indexOf('-') >= 0) return true;
    return false;
  }

  function renderTable(rows) {
    var wrap = el('div'); wrap.className = 'table-wrap';
    var table = el('table'), thead = el('thead'), tbody = el('tbody');
    var head = splitRow(rows[0]), cols = head.length;
    var tr = el('tr');
    head.forEach(function (c) { var th = el('th'); inline(th, c); tr.appendChild(th); });
    thead.appendChild(tr);
    rows.slice(2).forEach(function (r) {
      var cells = splitRow(r), row = el('tr');
      for (var i = 0; i < cols; i++) { var td = el('td'); inline(td, cells[i] || ''); row.appendChild(td); }
      tbody.appendChild(row);
    });
    table.appendChild(thead); table.appendChild(tbody); wrap.appendChild(table);
    return wrap;
  }

  function renderBlocks(lines, frag) {
    var i = 0;
    while (i < lines.length) {
      var line = lines[i];
      if (!line.trim()) { i++; continue; }

      if (RE_FENCE.test(line)) {
        var code = []; i++;
        while (i < lines.length && !RE_FENCE.test(lines[i])) code.push(lines[i++]);
        i++;
        var pre = el('pre'); pre.appendChild(el('code', code.join('\n'))); frag.appendChild(pre);
        continue;
      }
      var h = RE_HEAD.exec(line);
      if (h) {
        var level = Math.min(h[1].length, 4), hn = el('h' + level); inline(hn, h[2]); frag.appendChild(hn); i++;
        continue;
      }
      if (RE_HR.test(line)) { frag.appendChild(el('hr')); i++; continue; }

      if (line.indexOf('|') >= 0 && i + 1 < lines.length && RE_TSEP.test(lines[i + 1]) && lines[i + 1].indexOf('-') >= 0) {
        var rows = [lines[i], lines[i + 1]]; i += 2;
        while (i < lines.length && lines[i].trim() && lines[i].indexOf('|') >= 0) rows.push(lines[i++]);
        frag.appendChild(renderTable(rows));
        continue;
      }
      if (RE_QUOTE.test(line)) {
        var q = [];
        while (i < lines.length && RE_QUOTE.test(lines[i])) q.push(RE_QUOTE.exec(lines[i++])[1]);
        var bq = el('blockquote'); renderBlocks(q, bq); frag.appendChild(bq);
        continue;
      }
      if (RE_LIST.test(line)) { i = renderList(lines, i, frag); continue; }

      // paragraph
      var para = [];
      while (i < lines.length && lines[i].trim() && !(para.length && startsBlock(lines[i], lines[i + 1]))) para.push(lines[i++]);
      var p = el('p');
      para.forEach(function (l, k) { if (k) p.appendChild(document.createElement('br')); inline(p, l.trim()); });
      frag.appendChild(p);
    }
  }

  function renderList(lines, i, frag) {
    var stack = []; // { indent, list, lastLi }
    while (i < lines.length) {
      var line = lines[i], m = RE_LIST.exec(line);
      if (!m) {
        if (!line.trim()) {
          // a blank line continues the list only if another list item follows
          var j = i; while (j < lines.length && !lines[j].trim()) j++;
          if (j < lines.length && RE_LIST.test(lines[j]) && stack.length) { i = j; continue; }
          break;
        }
        // indented continuation of the previous item
        if (stack.length && indentOf(line) > stack[stack.length - 1].indent && !startsBlock(line, lines[i + 1])) {
          var top = stack[stack.length - 1];
          if (top.lastLi) { top.lastLi.appendChild(document.createElement('br')); inline(top.lastLi, line.trim()); }
          i++; continue;
        }
        break;
      }
      var indent = indentOf(m[1]), ordered = /\d/.test(m[2].charAt(0));
      while (stack.length && stack[stack.length - 1].indent > indent) stack.pop();
      var cur = stack[stack.length - 1];
      if (!cur || cur.indent < indent || cur.ordered !== ordered) {
        if (cur && cur.indent === indent) stack.pop(); // list type changed at same level
        var list = el(ordered ? 'ol' : 'ul');
        var parentTop = stack[stack.length - 1];
        if (parentTop && parentTop.lastLi) parentTop.lastLi.appendChild(list); else frag.appendChild(list);
        if (ordered && /^\d+/.test(m[2])) { var start = parseInt(m[2], 10); if (start > 1 && !(parentTop && parentTop.lastLi)) list.setAttribute('start', String(start)); }
        cur = { indent: indent, ordered: ordered, list: list, lastLi: null };
        stack.push(cur);
      }
      var li = el('li'); inline(li, m[3]); cur.list.appendChild(li); cur.lastLi = li;
      i++;
    }
    return i;
  }

  // While text is still being typed, hide an unfinished **bold** or `code` marker so raw symbols never flash.
  function stabilize(text) {
    var t = text;
    var bold = t.split('**').length - 1;
    if (bold % 2 === 1) { var k = t.lastIndexOf('**'); t = t.slice(0, k) + t.slice(k + 2); }
    // an italic that has opened but not closed yet on the last line, e.g. "*raw mat"
    t = t.replace(/(^|\n)([^\n]*?[^*\n]|)\*(?=[^*\s])([^*\n]*)$/, function (m, nl, before, rest) { return nl + before + rest; });
    var ticks = (t.match(/`/g) || []).length;
    if (ticks % 2 === 1) { var b = t.lastIndexOf('`'); t = t.slice(0, b) + t.slice(b + 1); }
    return t;
  }

  function renderMarkdown(src) {
    var frag = document.createDocumentFragment();
    renderBlocks(String(src == null ? '' : src).replace(/\r/g, '').split('\n'), frag);
    return frag;
  }

  // ---- typing effect --------------------------------------------------------
  function createTyper(bubble, opts) {
    opts = opts || {};
    var reduced = global.matchMedia && global.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var target = '', shown = 0, finished = false, stopped = false, raf = 0, lastT = 0, lastDraw = 0;
    var resolveDone, whenDone = new Promise(function (r) { resolveDone = r; });
    var BASE_CPS = 170;

    function caretHost() {
      var host = bubble.lastElementChild;
      while (host && host.lastElementChild && /^(UL|OL|LI|BLOCKQUOTE)$/.test(host.tagName)) host = host.lastElementChild;
      return host && /^(P|LI|H[1-4])$/.test(host.tagName) ? host : bubble;
    }

    function draw(final) {
      var text = target.slice(0, shown);
      bubble.replaceChildren(renderMarkdown(final ? text : stabilize(text)));
      if (!final) { var c = el('span'); c.className = 'caret'; c.setAttribute('aria-hidden', 'true'); caretHost().appendChild(c); }
      if (opts.onDraw) opts.onDraw();
    }

    function finish() {
      cancelAnimationFrame(raf);
      draw(true);
      resolveDone(target.slice(0, shown));
    }

    function frame(t) {
      if (stopped) return;
      var dt = Math.min(80, t - (lastT || t)); lastT = t;
      var backlog = target.length - shown;
      if (backlog > 0) {
        var cps;
        if (reduced) cps = 1e6;
        else if (backlog > 800) cps = backlog / Math.min(9, Math.max(1.5, backlog / 450)); // a big block arrives at once: type it over a few seconds
        else cps = Math.max(BASE_CPS, backlog / 1.2);                                         // live stream: stay close behind the AI
        shown = Math.min(target.length, shown + Math.max(1, Math.round(cps * dt / 1000)));
        if (t - lastDraw > 45 || shown >= target.length) { draw(false); lastDraw = t; }
      }
      if (finished && shown >= target.length) { finish(); return; }
      raf = requestAnimationFrame(frame);
    }

    return {
      push: function (s) { if (stopped) return; target += s; if (!raf) raf = requestAnimationFrame(frame); },
      end: function () { finished = true; if (!raf) raf = requestAnimationFrame(frame); return whenDone; },
      // stop typing right now and keep what is on screen
      stop: function () { stopped = true; cancelAnimationFrame(raf); target = target.slice(0, shown); draw(true); resolveDone(target); return target; },
      // show everything immediately
      skip: function () { shown = target.length; },
      text: function () { return target.slice(0, shown); },
      hasText: function () { return target.length > 0; },
      whenDone: whenDone
    };
  }

  global.MwalimuFormat = { renderMarkdown: renderMarkdown, createTyper: createTyper, stabilize: stabilize };
})(window);
