/* Mwalimu.site item URLs. Must stay identical to slugFor() in functions/_lib/site.js.
   Builds the address of a job, resource or update's own page, e.g.
   mwItemUrl('jobs', 'Mathematics Teacher', 'af14…') → /jobs/mathematics-teacher-af14… */
(() => {
  function mwSlug(title, id) {
    let base = String(title || '')
      .normalize('NFKD').replace(/[̀-ͯ]/g, '')
      .toLowerCase().replace(/&/g, ' and ')
      .replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
    if (base.length > 70) {
      base = base.slice(0, 70);
      const cut = base.lastIndexOf('-');
      if (cut > 30) base = base.slice(0, cut);
    }
    return (base ? base + '-' : '') + id;
  }
  window.mwSlug = mwSlug;
  window.mwItemUrl = (section, title, id) => '/' + section + '/' + mwSlug(title, id);
})();
