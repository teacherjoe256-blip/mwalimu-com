/* Mwalimu AI — "Paper check" for generated examination papers.
   Runs in the browser on the finished answer (no AI request, no tokens): question numbering,
   marks adding up, every question showing its marks, item count against the instructions,
   diagrams that are referred to but not described, placeholders left behind, and a missing END.
   The server sends what to expect (meta.exam_expect: question count, total, section A marks). */
(function (global) {
  'use strict';

  var WORDNUM = { one: 1, two: 2, three: 3, four: 4, five: 5, six: 6, seven: 7, eight: 8, nine: 9, ten: 10, eleven: 11, twelve: 12 };
  var RE_MARK = /[(\[]\s*(\d{1,3})\s*(?:marks?|mks?|scores?|pts?|points?)\s*[)\]]/gi;
  var RE_QSTART = /^\s*(?:q(?:uestion)?\.?\s*)?(\d{1,2})\s*[.)]\s+\S/i;
  var RE_ITEM = /^\s*item\s*(\d{1,2})\b/i;

  function plain(line) { return line.replace(/\*\*|__|`/g, '').replace(/^\s*#{1,6}\s*/, '').replace(/^\s*>\s?/, ''); }
  function toNum(w) { w = String(w).toLowerCase(); return /^\d+$/.test(w) ? Number(w) : (WORDNUM[w] || null); }
  function list(nums) {
    if (nums.length <= 6) return nums.join(', ');
    return nums.slice(0, 6).join(', ') + ' and ' + (nums.length - 6) + ' more';
  }

  function check(text, expect) {
    expect = expect || {};
    var raw = String(text || '').replace(/\r/g, '').split('\n');
    var lines = raw.map(plain);
    var passed = [], problems = [];

    // The paper proper: from SECTION A (or the first numbered question after the instructions) to END.
    var end = lines.length;
    for (var e = 0; e < lines.length; e++) {
      if (/^\s*END\.?\s*$/i.test(lines[e]) || /^\s*(CONFIDENTIAL|MARKING GUIDE|SCORING GUIDE|ANSWERS?)\b/i.test(lines[e])) { end = e; break; }
    }
    var start = -1;
    for (var s = 0; s < end; s++) if (/^\s*SECTION\s*(A|ONE|I)\b/i.test(lines[s])) { start = s; break; }
    if (start < 0) {
      var instr = -1;
      for (var k = 0; k < end; k++) if (/instructions/i.test(lines[k])) { instr = k; break; }
      start = 0;
      if (instr >= 0) { // skip the numbered instruction list
        var j = instr + 1;
        while (j < end && (!lines[j].trim() || RE_QSTART.test(lines[j]) || /^\s*[-•*]/.test(lines[j]))) j++;
        start = j;
      }
    }
    var header = lines.slice(0, start).join('\n');

    // ---- questions or items ----
    var isItems = false, starts = [];
    for (var a = start; a < end; a++) if (RE_ITEM.test(lines[a])) { isItems = true; break; }
    for (var b = start; b < end; b++) {
      if (raw[b].trim().charAt(0) === '|') continue; // table rows are not questions
      var m = isItems ? RE_ITEM.exec(lines[b]) : RE_QSTART.exec(lines[b]);
      if (m) starts.push({ n: Number(m[1]), line: b });
    }
    var unit = isItems ? 'item' : 'question', Unit = isItems ? 'Item' : 'Question';
    var blocks = starts.map(function (q, i) { return { n: q.n, from: q.line, to: i + 1 < starts.length ? starts[i + 1].line : end }; });

    // EITHER/OR versions of one question share its number (PLE SST 36-40, 51-55): keep the first, skip the rest
    var seen = {}, dupes = [], used = [];
    blocks.forEach(function (bk) {
      if (seen[bk.n]) {
        var between = lines.slice(seen[bk.n].from, bk.from).join('\n');
        if (!/\bOR\b|\beither\b/i.test(between + '\n' + lines[bk.from])) dupes.push(bk.n);
        return;
      }
      seen[bk.n] = bk; used.push(bk);
    });
    var nums = used.map(function (x) { return x.n; }), max = nums.length ? Math.max.apply(null, nums) : 0, gaps = [];
    for (var n = 1; n <= max; n++) if (!seen[n]) gaps.push(n);

    if (!used.length) {
      problems.push({ key: 'numbering', text: 'No numbered questions or items were found, so the paper could not be checked.' });
    } else {
      if (gaps.length) problems.push({ key: 'numbering', text: Unit + (gaps.length > 1 ? 's ' : ' ') + list(gaps) + (gaps.length > 1 ? ' are' : ' is') + ' missing from the numbering.' });
      if (dupes.length) problems.push({ key: 'numbering', text: Unit + ' number' + (dupes.length > 1 ? 's ' : ' ') + list(dupes) + ' appear' + (dupes.length > 1 ? '' : 's') + ' twice.' });
      if (expect.questions && !isItems && max !== expect.questions) {
        problems.push({ key: 'count', text: 'The paper has ' + max + ' questions; this layout has ' + expect.questions + '.' });
      } else if (!gaps.length && !dupes.length) {
        passed.push(Unit + 's are numbered 1 to ' + max + (expect.questions && !isItems ? ', as the layout requires' : '') + '.');
      }
    }

    // ---- items promised in the instructions (secondary papers) ----
    if (isItems) {
      var said = /consists?\s+of\s+(\w+)\s+(?:compulsory\s+)?items/i.exec(header) || /(\w+)\s+items\s+in\s+(?:two|three|\d)\s+sections/i.exec(header);
      var promised = said && toNum(said[1]);
      if (promised && promised !== used.length) problems.push({ key: 'count', text: 'The instructions say ' + promised + ' items, but the paper has ' + used.length + '.' });
      else if (promised) passed.push('The paper has the ' + promised + ' items its instructions promise.');
      var noTask = used.filter(function (bk) { return !/\btasks?\b/i.test(lines.slice(bk.from, bk.to).join('\n')); }).map(function (bk) { return bk.n; });
      if (noTask.length) problems.push({ key: 'task', text: 'Item' + (noTask.length > 1 ? 's ' : ' ') + list(noTask) + (noTask.length > 1 ? ' have' : ' has') + ' no Task for learners to do.' });
    }

    // ---- marks ----
    if (expect.marksRequired && used.length) {
      var total = 0, missing = [], inner = [];
      used.forEach(function (bk) {
        var marks = [], firstLineMarks = [];
        for (var L = bk.from; L < bk.to; L++) {
          var mm, re = new RegExp(RE_MARK.source, 'gi');
          while ((mm = re.exec(lines[L]))) { marks.push(Number(mm[1])); if (L === bk.from) firstLineMarks.push(Number(mm[1])); }
        }
        var qMarks;
        if (!marks.length) {
          if (expect.aTo && bk.n <= expect.aTo && expect.aEach) qMarks = expect.aEach; // section A items carry a fixed mark
          else { missing.push(bk.n); return; }
        } else if (firstLineMarks.length === 1 && marks.length > 1 && /\((?:a|i)\)/i.test(lines.slice(bk.from + 1, bk.to).join('\n')) &&
                   !/\((?:a|i)\)/i.test(lines[bk.from].slice(0, lines[bk.from].search(RE_MARK)))) {
          // the question states its total and its parts carry marks too: they should agree
          var parts = marks.slice(1).reduce(function (x, y) { return x + y; }, 0);
          if (parts !== marks[0]) inner.push(bk.n + ' (parts add up to ' + parts + ', the question says ' + marks[0] + ')');
          qMarks = marks[0];
        } else qMarks = marks.reduce(function (x, y) { return x + y; }, 0);
        total += qMarks;
      });
      if (missing.length) problems.push({ key: 'marks', text: 'No marks are shown for ' + unit + (missing.length > 1 ? 's ' : ' ') + list(missing) + '.' });
      if (inner.length) problems.push({ key: 'marks', text: 'Marks do not agree inside ' + unit + (inner.length > 1 ? 's ' : ' ') + inner.join('; ') + '.' });
      var stated = expect.total || null;
      var sm = /(?:total|out of|maximum)[^\n\d]{0,20}(\d{2,3})\s*(?:marks|scores)/i.exec(header) || /\b(\d{2,3})\s*marks\b/i.exec(header);
      if (sm) stated = Number(sm[1]);
      if (!missing.length && stated) {
        if (total !== stated) problems.push({ key: 'total', text: 'The marks add up to ' + total + ', but the paper is out of ' + stated + '.' });
        else passed.push('The marks add up to ' + stated + '.');
      } else if (!missing.length && total) passed.push('Every ' + unit + ' shows its marks (' + total + ' in total).');
    }

    // ---- diagrams and tables referred to but not given ----
    var noPic = used.filter(function (bk) {
      var body = lines.slice(bk.from, bk.to).join('\n'), rawBody = raw.slice(bk.from, bk.to).join('\n');
      if (!/\b(diagram|map|figure|graph|picture|sketch|illustration|table)\s+(below|above|provided|shown)\b/i.test(body)) return false;
      return !/\[[^\]]*(diagram|map|figure|graph|picture|sketch|drawing|table|illustration)/i.test(body) && rawBody.indexOf('|') < 0;
    }).map(function (bk) { return bk.n; });
    if (noPic.length) problems.push({ key: 'diagram', text: Unit + (noPic.length > 1 ? 's ' : ' ') + list(noPic) + ' refer' + (noPic.length > 1 ? '' : 's') + ' to a diagram, map or table that is not described.' });

    // ---- placeholders and an unfinished paper ----
    var whole = raw.join('\n');
    var ph = whole.match(/\[(?!school name\])(?:insert|add|enter|your|to be|tbd|placeholder|fill in)[^\]\n]{0,40}\]|\bTBD\b|lorem ipsum|\bxx+\b(?!\s*marks)/gi);
    if (ph) problems.push({ key: 'placeholder', text: 'Unfinished text was left in: ' + ph.slice(0, 3).map(function (x) { return '"' + x + '"'; }).join(', ') + '.' });
    var hasEnd = lines.some(function (l) { return /^\s*END\.?\s*$/i.test(l); });
    if (!hasEnd) problems.push({ key: 'end', text: 'The paper does not finish with END, so it may have been cut off.' });
    else passed.push('The paper is complete (it finishes with END).');

    return { passed: passed, problems: problems };
  }

  function fixPrompt(result) {
    return 'Correct the examination paper above. A check found these problems:\n' +
      result.problems.map(function (p, i) { return (i + 1) + '. ' + p.text; }).join('\n') +
      '\nFix every problem, and also re-check that every calculation, figure and answer in the scenarios is correct and consistent. ' +
      'Keep the same layout, items and style unless a fix needs a change. Write out the complete corrected paper.';
  }

  function render(body, text, expect, onFix) {
    var result = check(text, expect);
    var box = document.createElement('div');
    box.className = 'exam-check ' + (result.problems.length ? 'has-problems' : 'all-good');
    var h = document.createElement('div'); h.className = 'exam-check-title';
    h.textContent = result.problems.length ? 'Paper check: ' + result.problems.length + ' thing' + (result.problems.length > 1 ? 's' : '') + ' to fix' : 'Paper check: no problems found';
    box.appendChild(h);
    var ul = document.createElement('ul');
    result.problems.forEach(function (p) { var li = document.createElement('li'); li.className = 'bad'; li.textContent = p.text; ul.appendChild(li); });
    result.passed.forEach(function (p) { var li = document.createElement('li'); li.className = 'good'; li.textContent = p; ul.appendChild(li); });
    box.appendChild(ul);
    var note = document.createElement('p'); note.className = 'exam-check-note';
    note.textContent = 'Checked automatically. Numbers inside the scenarios are not checked: read the calculations before printing.';
    box.appendChild(note);
    if (result.problems.length && onFix) {
      var btn = document.createElement('button'); btn.type = 'button'; btn.className = 'msg-btn exam-fix';
      btn.textContent = 'Fix these problems';
      btn.addEventListener('click', function () { btn.disabled = true; onFix(fixPrompt(result)); });
      box.appendChild(btn);
    }
    var bar = body.querySelector('.message-actions');
    body.insertBefore(box, bar || null);
    return result;
  }

  global.MwalimuExamCheck = { check: check, render: render, fixPrompt: fixPrompt };
})(window);
