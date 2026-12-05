// Stamps the "Downloaded from: mwalimu.site" badge in the bottom-right corner of every page
// of a PDF, in the visitor's browser, at the moment they download it.
// Only PDFs are stamped. Any other file (Word, PowerPoint, …) is returned unchanged, and if a
// PDF cannot be stamped (password-protected, damaged, too slow) the original file is returned,
// so a download never fails because of the watermark.
// The badge is /mwalimu-watermark.pdf (vector: Inter wordmark, site colours, emblem), drawn
// with the pdf-lib library hosted on this site (/vendor/pdf-lib.min.js, MIT licence).
(function () {
  const LIB_URL = '/vendor/pdf-lib.min.js';
  const STAMP_URL = '/mwalimu-watermark.pdf';
  const TIME_LIMIT_MS = 25000;
  const A4_WIDTH = 595.28;
  const MARGIN_RIGHT = 34;   // 12 mm on an A4 page
  const MARGIN_BOTTOM = 25.5; // 9 mm on an A4 page

  let libPromise = null;
  let stampPromise = null;

  function loadLib() {
    if (window.PDFLib) return Promise.resolve(window.PDFLib);
    if (!libPromise) {
      libPromise = new Promise((resolve, reject) => {
        const script = document.createElement('script');
        script.src = LIB_URL;
        script.async = true;
        script.onload = () => window.PDFLib ? resolve(window.PDFLib) : reject(new Error('PDF library missing'));
        script.onerror = () => { libPromise = null; reject(new Error('PDF library could not load')); };
        document.head.appendChild(script);
      });
    }
    return libPromise;
  }

  function loadStamp() {
    if (!stampPromise) {
      stampPromise = fetch(STAMP_URL).then(r => {
        if (!r.ok) throw new Error('Watermark file could not load');
        return r.arrayBuffer();
      }).catch(err => { stampPromise = null; throw err; });
    }
    return stampPromise;
  }

  // Start fetching the library and badge early (e.g. when Download is pressed) so stamping adds little wait.
  function preload() {
    loadLib().catch(() => {});
    loadStamp().catch(() => {});
  }

  async function isPdf(blob) {
    if (!blob || blob.size < 5) return false;
    const head = new Uint8Array(await blob.slice(0, 1024).arrayBuffer());
    // "%PDF-" may be preceded by a few junk bytes in some files.
    for (let i = 0; i + 4 < head.length; i++) {
      if (head[i] === 0x25 && head[i + 1] === 0x50 && head[i + 2] === 0x44 && head[i + 3] === 0x46 && head[i + 4] === 0x2d) return true;
    }
    return false;
  }

  async function stampPdf(blob) {
    const [PDFLib, stampBytes, fileBytes] = await Promise.all([loadLib(), loadStamp(), blob.arrayBuffer()]);
    const { PDFDocument, degrees } = PDFLib;
    // Password-protected PDFs throw here and are left as they are.
    const doc = await PDFDocument.load(fileBytes, { updateMetadata: false });
    const [badge] = await doc.embedPdf(stampBytes);

    for (const page of doc.getPages()) {
      const box = page.getCropBox();
      const x0 = box.x, y0 = box.y, x1 = box.x + box.width, y1 = box.y + box.height;
      const rotation = ((page.getRotation().angle % 360) + 360) % 360;
      const sideways = rotation === 90 || rotation === 270;
      const shownWidth = sideways ? box.height : box.width;
      // Same size as the sample on A4; scaled for smaller or larger pages.
      const scale = Math.min(2, Math.max(0.6, shownWidth / A4_WIDTH));
      const w = badge.width * scale;
      const h = badge.height * scale;
      const mr = MARGIN_RIGHT * scale;
      const mb = MARGIN_BOTTOM * scale;
      const along = shownWidth - mr - w; // distance from the shown left edge to the badge

      // Place the badge at the bottom-right of the page as it is shown, whatever its /Rotate.
      let x, y;
      if (rotation === 90) { x = x1 - mb; y = y0 + along; }
      else if (rotation === 180) { x = x1 - along; y = y1 - mb; }
      else if (rotation === 270) { x = x0 + mb; y = y1 - along; }
      else { x = x0 + along; y = y0 + mb; }

      page.drawPage(badge, { x, y, width: w, height: h, rotate: degrees(rotation) });
    }

    const out = await doc.save();
    return new Blob([out], { type: 'application/pdf' });
  }

  // Returns the blob to give the visitor: stamped if it is a PDF, otherwise the original.
  async function watermarkDownload(blob) {
    try {
      if (!(await isPdf(blob))) return blob;
      const timeout = new Promise((_, reject) => setTimeout(() => reject(new Error('Watermark took too long')), TIME_LIMIT_MS));
      return await Promise.race([stampPdf(blob), timeout]);
    } catch (error) {
      console.warn('Mwalimu watermark skipped:', error && error.message);
      return blob;
    }
  }

  window.MwalimuWatermark = { watermarkDownload, preload, isPdf };
})();
