/* Mwalimu.site admin analytics dashboard.
   Draws the "Analytics" view of the admin page from the admin-only
   mwalimu_admin_analytics(p_days) database function. Charts are plain SVG. */
(() => {
  if (window.__MWALIMU_ADMIN_ANALYTICS__) return;
  window.__MWALIMU_ADMIN_ANALYTICS__ = true;

  const GREEN = "#21875a";
  const GOLD = "#c08a2e";
  const HEAT = ["#eef5f0", "#cfe5d7", "#9fcbb0", "#5fa982", "#21875a", "#135c3c"];
  const DOW = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  const METRICS = {
    visitors: { label: "Unique visitors", color: GREEN, unit: "visitors" },
    visits: { label: "Visits", color: GREEN, unit: "visits" },
    downloads: { label: "Downloads", color: GOLD, unit: "downloads" },
    signups: { label: "New members", color: GREEN, unit: "sign-ups" }
  };

  const state = { days: 30, metric: "visitors", data: null, loading: false, loadedAt: null };
  const nf = new Intl.NumberFormat("en-UG");
  const fmt = n => nf.format(Number(n || 0));
  const esc = s => String(s ?? "").replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
  const day = iso => new Date(iso + "T00:00:00");
  const shortDate = iso => day(iso).toLocaleDateString("en-GB", { day: "numeric", month: "short" });
  const longDate = iso => day(iso).toLocaleDateString("en-GB", { weekday: "short", day: "numeric", month: "short", year: "numeric" });
  const $ = id => document.getElementById(id);

  function niceMax(v) {
    if (v <= 4) return 4;
    const p = Math.pow(10, Math.floor(Math.log10(v)));
    const n = v / p;
    return (n <= 1 ? 1 : n <= 2 ? 2 : n <= 2.5 ? 2.5 : n <= 5 ? 5 : 10) * p;
  }

  function timeAgo(ts) {
    const s = Math.max(0, (Date.now() - new Date(ts).getTime()) / 1000);
    if (s < 60) return "just now";
    if (s < 3600) return `${Math.floor(s / 60)} min ago`;
    if (s < 86400) return `${Math.floor(s / 3600)} h ago`;
    const d = Math.floor(s / 86400);
    return d === 1 ? "yesterday" : `${d} days ago`;
  }

  function prettyPath(path) {
    const clean = (path || "/").replace(/\.html$/, "");
    if (clean === "/" || clean === "/index") return { section: "Home", name: "Homepage" };
    const parts = clean.split("/").filter(Boolean);
    const section = parts[0].charAt(0).toUpperCase() + parts[0].slice(1).replace(/-/g, " ");
    if (parts.length === 1) return { section, name: `${section} page` };
    const slug = decodeURIComponent(parts.slice(1).join(" ")).replace(/-?[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i, "");
    const name = slug.replace(/[-_]+/g, " ").trim();
    return { section, name: name ? name.charAt(0).toUpperCase() + name.slice(1) : section };
  }

  /* ---------- styles ---------- */
  function addStyles() {
    if ($("mw-admin-analytics-style")) return;
    const style = document.createElement("style");
    style.id = "mw-admin-analytics-style";
    style.textContent = `
.mwa{max-width:1180px;margin:26px auto 40px;padding:0 18px;color:#17231e;--ink:#183729;--muted:#66756c;--line:#e4ebe5;--card:#fff;--soft:#f3f7f3}
.mwa *{box-sizing:border-box}
.mwa-hero{display:flex;justify-content:space-between;align-items:flex-end;gap:18px;flex-wrap:wrap;padding:clamp(22px,4vw,38px);border-radius:28px;background:radial-gradient(120% 140% at 100% 0%,#2a5a43 0%,#183729 55%,#12291f 100%);color:#fff;box-shadow:0 18px 45px #1b392a22;position:relative;overflow:hidden}
.mwa-hero:after{content:"";position:absolute;right:-60px;top:-60px;width:220px;height:220px;border-radius:50%;background:radial-gradient(circle,#c08a2e33,transparent 70%)}
.mwa-kicker{display:inline-block;padding:6px 11px;border-radius:999px;background:#ffffff18;color:#e9d3a6;font-size:10px;font-weight:900;letter-spacing:1.4px}
.mwa-hero h1{font-size:clamp(28px,4vw,44px);line-height:1.07;letter-spacing:-1.4px;margin:14px 0 8px;color:#fff}
.mwa-hero h1 em{font-style:normal;color:#e2b765}
.mwa-hero p{margin:0;color:#cfe0d5;font-size:14px;max-width:560px}
.mwa-controls{display:flex;gap:10px;align-items:center;flex-wrap:wrap;position:relative;z-index:1}
.mwa-seg{display:inline-flex;padding:4px;border-radius:999px;background:#ffffff16;border:1px solid #ffffff22}
.mwa-seg button{border:0;background:transparent;color:#dce9df;font:inherit;font-size:13px;font-weight:800;padding:8px 14px;border-radius:999px;cursor:pointer}
.mwa-seg button[aria-pressed=true]{background:#fff;color:#183729;box-shadow:0 3px 10px #0002}
.mwa-refresh{border:1px solid #ffffff33;background:transparent;color:#fff;border-radius:999px;padding:9px 14px;font:inherit;font-size:13px;font-weight:800;cursor:pointer}
.mwa-refresh:disabled{opacity:.6;cursor:wait}
.mwa-updated{width:100%;text-align:right;font-size:11px;color:#a9c4b2}
.mwa-today{display:flex;gap:10px;flex-wrap:wrap;margin:16px 0 0}
.mwa-today span{display:inline-flex;align-items:center;gap:8px;background:#fff;border:1px solid var(--line);border-radius:999px;padding:8px 14px;font-size:13px;color:var(--muted);box-shadow:0 4px 14px #1b392a0a}
.mwa-today b{color:var(--ink);font-size:15px}
.mwa-dot{width:8px;height:8px;border-radius:50%;background:${GREEN};box-shadow:0 0 0 4px #21875a22;animation:mwaPulse 2s infinite}
@keyframes mwaPulse{50%{box-shadow:0 0 0 7px #21875a10}}
.mwa-kpis{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px;margin:16px 0}
.mwa-kpi{all:unset;box-sizing:border-box;cursor:pointer;background:var(--card);border:1px solid var(--line);border-radius:20px;padding:16px 16px 10px;box-shadow:0 7px 22px rgba(24,55,41,.055);display:flex;flex-direction:column;min-width:0;transition:transform .15s,box-shadow .15s,border-color .15s}
.mwa-kpi:hover{transform:translateY(-2px);box-shadow:0 12px 28px rgba(24,55,41,.09)}
.mwa-kpi:focus-visible{outline:3px solid #21875a55;outline-offset:2px}
.mwa-kpi[aria-pressed=true]{border-color:#21875a;box-shadow:0 0 0 3px #21875a1f,0 12px 28px rgba(24,55,41,.08)}
.mwa-kpi .lbl{font-size:12px;font-weight:800;color:var(--muted);display:flex;align-items:center;gap:7px}
.mwa-kpi .lbl i{width:9px;height:9px;border-radius:3px;display:inline-block}
.mwa-kpi strong{font-size:clamp(26px,3vw,34px);line-height:1.1;letter-spacing:-1px;color:var(--ink);margin:8px 0 2px}
.mwa-delta{font-size:12px;font-weight:800;color:var(--muted)}
.mwa-delta.up{color:#1a7a4f}.mwa-delta.down{color:#a5432d}
.mwa-kpi svg{display:block;width:100%;height:38px;margin-top:8px}
.mwa-grid{display:grid;grid-template-columns:minmax(0,1.6fr) minmax(0,1fr);gap:14px;margin-top:14px}
.mwa-grid.even{grid-template-columns:repeat(2,minmax(0,1fr))}
.mwa-card{background:var(--card);border:1px solid var(--line);border-radius:22px;padding:20px;box-shadow:0 7px 22px rgba(24,55,41,.05);min-width:0;position:relative}
.mwa-card h2{font-size:17px;letter-spacing:-.3px;margin:0;color:var(--ink)}
.mwa-card .sub{font-size:12px;color:var(--muted);margin:3px 0 14px}
.mwa-head{display:flex;justify-content:space-between;gap:12px;align-items:flex-start;flex-wrap:wrap}
.mwa-tabs{display:inline-flex;gap:4px;padding:4px;border-radius:999px;background:var(--soft)}
.mwa-tabs{max-width:100%;overflow-x:auto;scrollbar-width:none}.mwa-tabs button{white-space:nowrap;flex:0 0 auto;border:0;background:transparent;color:var(--muted);font:inherit;font-size:12px;font-weight:800;padding:7px 12px;border-radius:999px;cursor:pointer}
.mwa-tabs button[aria-pressed=true]{background:#fff;color:var(--ink);box-shadow:0 2px 8px #1b392a14}
.mwa-chart{position:relative;width:100%}
.mwa-chart svg{display:block;width:100%;overflow:visible}
.mwa-chart text{font:11px Inter,system-ui,sans-serif;fill:#7b887f}
.mwa-tip{position:absolute;pointer-events:none;background:#183729;color:#fff;border-radius:12px;padding:9px 12px;font-size:12px;line-height:1.4;box-shadow:0 10px 24px #0b1f1533;white-space:nowrap;transform:translate(-50%,calc(-100% - 12px));opacity:0;transition:opacity .12s;z-index:5}
.mwa-tip b{font-size:15px}
.mwa-tip small{color:#bcd3c4;display:block}
.mwa-tip.on{opacity:1}
.mwa-list{display:grid;gap:4px}
.mwa-row{display:grid;grid-template-columns:22px minmax(0,1fr) auto;gap:10px;align-items:center;padding:9px 6px;border-radius:12px}
.mwa-row:hover{background:var(--soft)}
.mwa-row .rank{font-size:12px;font-weight:900;color:#9aa79f;text-align:center}
.mwa-row .name{min-width:0}
.mwa-row .name b{display:block;font-size:13px;color:var(--ink);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.mwa-row .name small{display:block;font-size:11px;color:var(--muted);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.mwa-row .val{font-size:14px;font-weight:850;color:var(--ink);text-align:right}
.mwa-row .val small{display:block;font-size:10px;font-weight:700;color:var(--muted)}
.mwa-bar{grid-column:2/4;height:6px;border-radius:99px;background:var(--soft);overflow:hidden;margin-top:-2px}
.mwa-bar span{display:block;height:100%;border-radius:99px}
.mwa-row a{color:inherit;text-decoration:none}
.mwa-row a:hover b{text-decoration:underline}
.mwa-empty{padding:22px 10px;text-align:center;color:var(--muted);font-size:13px}
.mwa-heat{display:grid;grid-template-columns:34px repeat(24,minmax(0,1fr));gap:3px;align-items:center}
.mwa-heat span{font-size:10px;color:#7b887f}
.mwa-heat i{display:block;aspect-ratio:1;border-radius:4px;min-height:9px;cursor:default;transition:transform .1s}
.mwa-heat i:hover{transform:scale(1.35);outline:2px solid #fff;box-shadow:0 2px 8px #0003}
.mwa-heat .hr{font-size:9px;text-align:center}
.mwa-legend{display:flex;align-items:center;gap:4px;justify-content:flex-end;font-size:10px;color:#7b887f;margin-top:10px}
.mwa-legend i{width:14px;height:10px;border-radius:3px;display:inline-block}
.mwa-feed{display:grid;grid-template-columns:minmax(0,1fr);gap:2px}
.mwa-feed div{display:flex;gap:12px;align-items:center;padding:9px 4px;border-bottom:1px solid #eef2ee;font-size:13px}
.mwa-feed div:last-child{border-bottom:0}
.mwa-feed .ic{width:30px;height:30px;flex:0 0 30px;border-radius:10px;background:#f7eedc;color:${GOLD};display:grid;place-items:center}
.mwa-feed .ic svg{width:15px;height:15px}
.mwa-feed b{display:block;color:var(--ink);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;font-size:13px}
.mwa-feed small{color:var(--muted);font-size:11px}.mwa-feed>div>small{white-space:nowrap;flex:0 0 auto}
.mwa-note{font-size:12px;color:var(--muted);margin:8px 0 0;line-height:1.6}
.mwa-feed .t{min-width:0;flex:1}
.mwa-tag{font-size:10px;font-weight:900;letter-spacing:.6px;text-transform:uppercase;padding:3px 7px;border-radius:6px;background:#e7f1ea;color:#28533e;margin-right:6px}
.mwa-tag.job{background:#f7eedc;color:#7c5a1c}
.mwa-foot{display:flex;justify-content:space-between;gap:12px;flex-wrap:wrap;margin-top:16px;font-size:12px;color:var(--muted)}
.mwa-foot details{max-width:100%}
.mwa-foot summary{cursor:pointer;font-weight:800;color:#244c3b}
.mwa-table-wrap{overflow-x:auto;margin-top:10px;background:#fff;border:1px solid var(--line);border-radius:14px}
.mwa-table{width:100%;border-collapse:collapse;font-size:12px}
.mwa-table th,.mwa-table td{text-align:right;padding:8px 12px;border-bottom:1px solid #eef2ee;white-space:nowrap}
.mwa-table th:first-child,.mwa-table td:first-child{text-align:left}
.mwa-table th{color:var(--muted);font-weight:800;background:#f8faf8}
.mwa-status{font-size:13px;color:var(--muted);margin:12px 2px}
.mwa-status.error{color:#a52d2d}
.mwa-skel{background:linear-gradient(90deg,#eef3ef 0%,#f7faf7 50%,#eef3ef 100%);background-size:200% 100%;animation:mwaSk 1.2s infinite;border-radius:10px;color:transparent!important}
@keyframes mwaSk{to{background-position:-200% 0}}
.mwa-home-strip{display:grid;grid-template-columns:repeat(3,minmax(0,1fr)) auto;gap:12px;align-items:stretch;margin:0 0 14px}
.mwa-home-strip .overview-card strong{font-size:28px}
.mwa-home-strip .overview-card small b{color:#1a7a4f}
.mwa-home-strip .overview-link{margin:0;align-self:center;white-space:nowrap}
@media(max-width:980px){.mwa-kpis{grid-template-columns:repeat(2,minmax(0,1fr))}.mwa-grid,.mwa-grid.even{grid-template-columns:1fr}}
@media(max-width:700px){.mwa{padding:0 12px;margin-top:16px}.mwa-hero{border-radius:22px}.mwa-updated{text-align:left}.mwa-card{padding:16px;border-radius:18px}.mwa-kpi{padding:13px 13px 8px}.mwa-heat{grid-template-columns:28px repeat(24,minmax(0,1fr));gap:2px}.mwa-heat i{border-radius:3px;min-height:7px}.mwa-home-strip{grid-template-columns:1fr 1fr}.mwa-home-strip .overview-link{grid-column:1/-1;justify-self:start}}
@media(prefers-reduced-motion:reduce){.mwa *{animation:none!important;transition:none!important}}
`;
    document.head.appendChild(style);
  }

  /* ---------- skeleton ---------- */
  function buildView(root) {
    root.innerHTML = `
<div class="mwa">
  <div class="mwa-hero">
    <div>
      <span class="mwa-kicker">WEBSITE ANALYTICS</span>
      <h1>How teachers use <em>mwalimu.site</em></h1>
      <p>Visitors, downloads and new members, counted per day in Kampala time.</p>
    </div>
    <div class="mwa-controls">
      <div class="mwa-seg" role="group" aria-label="Date range">
        <button type="button" data-mwa-days="7">7 days</button>
        <button type="button" data-mwa-days="30">30 days</button>
        <button type="button" data-mwa-days="90">90 days</button>
      </div>
      <button type="button" class="mwa-refresh" id="mwaRefresh">Refresh ↻</button>
      <div class="mwa-updated" id="mwaUpdated"></div>
    </div>
  </div>

  <div class="mwa-today" id="mwaToday"></div>
  <p class="mwa-status" id="mwaStatus" role="status" hidden></p>

  <section class="mwa-card" style="margin-top:16px">
    <h2>Visitors from Uganda</h2><p class="sub" id="mwaUgSub">&nbsp;</p>
    <div class="mwa-today" id="mwaUg" style="margin:0 0 14px"></div>
    <div class="mwa-grid" style="margin-top:0">
      <div><h3 style="margin:0 0 8px;font-size:14px">Pages Ugandans open</h3><div class="mwa-list" id="mwaUgPages"></div></div>
      <div><h3 style="margin:0 0 8px;font-size:14px">Visitors by country</h3><div class="mwa-list" id="mwaCountries"></div></div>
    </div>
  </section>

  <div class="mwa-kpis" id="mwaKpis" role="group" aria-label="Choose the metric for the daily chart"></div>

  <section class="mwa-card">
    <div class="mwa-head">
      <div><h2 id="mwaMainTitle">Unique visitors per day</h2><p class="sub" id="mwaMainSub">&nbsp;</p></div>
      <div class="mwa-tabs" role="group" aria-label="Metric" id="mwaTabs"></div>
    </div>
    <div class="mwa-chart" id="mwaMain"></div>
  </section>

  <div class="mwa-grid">
    <section class="mwa-card">
      <h2>Most downloaded resources</h2><p class="sub" id="mwaResSub">In the selected period</p>
      <div class="mwa-list" id="mwaTopRes"></div>
    </section>
    <section class="mwa-card">
      <h2>Where visitors go</h2><p class="sub">Visits by section of the site</p>
      <div class="mwa-list" id="mwaSections"></div>
    </section>
  </div>

  <div class="mwa-grid even">
    <section class="mwa-card">
      <h2>Downloads per day</h2><p class="sub" id="mwaDlSub">&nbsp;</p>
      <div class="mwa-chart" id="mwaDlChart"></div>
    </section>
    <section class="mwa-card">
      <h2>When visitors arrive</h2><p class="sub">Visits by weekday and hour · Kampala time</p>
      <div id="mwaHeat"></div>
    </section>
  </div>

  <div class="mwa-grid">
    <section class="mwa-card">
      <h2>Top landing pages</h2><p class="sub">The page each visit started on</p>
      <div class="mwa-list" id="mwaPages"></div>
    </section>
    <section class="mwa-card">
      <h2>Latest downloads</h2><p class="sub">Live feed, newest first</p>
      <div class="mwa-feed" id="mwaFeed"></div>
      <h2 style="margin-top:18px">Most read updates &amp; jobs</h2><p class="sub">Opened in the selected period</p>
      <div class="mwa-list" id="mwaContent"></div>
    </section>
  </div>

  <div class="mwa-foot">
    <details id="mwaTableWrap"><summary>View daily numbers as a table</summary><div class="mwa-table-wrap"><table class="mwa-table" id="mwaTable"></table></div></details>
    <span id="mwaSince"></span>
  </div>
  <p class="mwa-note">A <b>visit</b> is one browsing session (repeat page loads by the same visitor within 30 minutes count once). <b>Unique visitors</b> are distinct browsers. Downloads count every successful file download by a signed-in member.</p>
</div>`;

    root.querySelectorAll("[data-mwa-days]").forEach(b => b.addEventListener("click", () => {
      state.days = Number(b.dataset.mwaDays);
      load();
    }));
    $("mwaRefresh").addEventListener("click", () => load());
    const tabs = $("mwaTabs");
    tabs.innerHTML = Object.entries(METRICS).map(([k, m]) => `<button type="button" data-mwa-metric="${k}">${m.label}</button>`).join("");
    tabs.addEventListener("click", e => {
      const b = e.target.closest("[data-mwa-metric]");
      if (b) setMetric(b.dataset.mwaMetric);
    });
    $("mwaKpis").addEventListener("click", e => {
      const b = e.target.closest("[data-mwa-metric]");
      if (b) setMetric(b.dataset.mwaMetric);
    });
    let t;
    window.addEventListener("resize", () => { clearTimeout(t); t = setTimeout(renderCharts, 120); });
    syncButtons();
    renderSkeleton();
  }

  function setMetric(k) {
    state.metric = k;
    syncButtons();
    renderMain();
  }

  function syncButtons() {
    document.querySelectorAll("[data-mwa-days]").forEach(b => b.setAttribute("aria-pressed", String(Number(b.dataset.mwaDays) === state.days)));
    document.querySelectorAll("[data-mwa-metric]").forEach(b => b.setAttribute("aria-pressed", String(b.dataset.mwaMetric === state.metric)));
  }

  function renderSkeleton() {
    $("mwaKpis").innerHTML = Object.entries(METRICS).map(([k, m]) =>
      `<button type="button" class="mwa-kpi" data-mwa-metric="${k}" aria-pressed="${k === state.metric}"><span class="lbl">${m.label}</span><strong class="mwa-skel">0000</strong><span class="mwa-delta mwa-skel">loading</span><svg></svg></button>`).join("");
    $("mwaMain").innerHTML = `<div class="mwa-skel" style="height:260px"></div>`;
  }

  /* ---------- data ---------- */
  async function load() {
    const db = window.__MWALIMU_DB__;
    if (!db || state.loading) return;
    state.loading = true;
    syncButtons();
    const btn = $("mwaRefresh");
    if (btn) { btn.disabled = true; btn.textContent = "Loading…"; }
    const status = $("mwaStatus");
    try {
      const [{ data, error }, geo] = await Promise.all([
        db.rpc("mwalimu_admin_analytics", { p_days: state.days }),
        db.rpc("mwalimu_admin_countries", { p_days: state.days })
      ]);
      if (error) throw error;
      state.data = data;
      state.geo = geo.error ? null : geo.data;
      state.loadedAt = new Date();
      status.hidden = true;
      render();
      renderHomeStrip();
    } catch (err) {
      status.hidden = false;
      status.className = "mwa-status error";
      status.textContent = `Analytics could not be loaded: ${err.message || err}. Make sure the supabase/migrations/20261208_admin_analytics.sql migration has been run.`;
      console.warn("Mwalimu admin analytics:", err);
    } finally {
      state.loading = false;
      if (btn) { btn.disabled = false; btn.textContent = "Refresh ↻"; }
    }
  }

  function delta(cur, prev) {
    cur = Number(cur || 0); prev = Number(prev || 0);
    if (!prev && !cur) return { cls: "", text: "No change" };
    if (!prev) return { cls: "up", text: "▲ New this period" };
    const pct = Math.round(((cur - prev) / prev) * 100);
    if (pct === 0) return { cls: "", text: "No change vs previous" };
    return { cls: pct > 0 ? "up" : "down", text: `${pct > 0 ? "▲" : "▼"} ${Math.abs(pct)}% vs previous ${state.days} days` };
  }

  function render() {
    const d = state.data;
    const t = d.today || {};
    $("mwaToday").innerHTML = `
      <span><i class="mwa-dot"></i>Today</span>
      <span><b>${fmt(t.visitors)}</b> visitors</span>
      <span><b>${fmt(t.visits)}</b> visits</span>
      <span><b>${fmt(t.downloads)}</b> downloads</span>
      <span><b>${fmt(d.all_time?.members)}</b> members in total</span>`;
    $("mwaUpdated").textContent = `${shortDate(d.range.from)} – ${shortDate(d.range.to)} · updated ${state.loadedAt.toLocaleTimeString("en-GB", { hour: "2-digit", minute: "2-digit" })}`;
    const since = d.all_time?.tracking_since;
    $("mwaSince").textContent = since ? `Visitor tracking since ${new Date(since).toLocaleDateString("en-GB", { day: "numeric", month: "long", year: "numeric" })} · ${fmt(d.all_time.visitors)} unique visitors and ${fmt(d.all_time.downloads)} downloads all time` : "";

    const tot = d.totals || {}, prev = d.previous || {};
    const sub = {
      visitors: `${fmt(tot.new_visitors)} first-time`,
      visits: `${(Number(tot.visits || 0) / Math.max(1, Number(tot.visitors || 0))).toFixed(1)} per visitor`,
      downloads: `by ${fmt(tot.downloaders)} member${Number(tot.downloaders) === 1 ? "" : "s"}`,
      signups: `${fmt(d.all_time?.members)} members in total`
    };
    $("mwaKpis").innerHTML = Object.entries(METRICS).map(([k, m]) => {
      const dl = delta(tot[k], prev[k]);
      return `<button type="button" class="mwa-kpi" data-mwa-metric="${k}" aria-pressed="${k === state.metric}" aria-label="${m.label}: ${fmt(tot[k])}. Show daily chart">
        <span class="lbl"><i style="background:${m.color}"></i>${m.label}</span>
        <strong>${fmt(tot[k])}</strong>
        <span class="mwa-delta ${dl.cls}">${dl.text}</span>
        <span class="mwa-delta" style="font-weight:600">${sub[k]}</span>
        ${sparkline(d.daily.map(r => Number(r[k] || 0)), m.color)}
      </button>`;
    }).join("");

    renderLists();
    renderHeat();
    renderTable();
    renderCharts();
  }

  function renderCharts() {
    if (!state.data) return;
    renderMain();
    renderDownloads();
  }

  /* ---------- charts ---------- */
  function sparkline(values, color) {
    const w = 200, h = 38, n = values.length;
    const max = Math.max(1, ...values);
    const x = i => (n === 1 ? w / 2 : (i / (n - 1)) * w);
    const y = v => h - 3 - (v / max) * (h - 8);
    const line = values.map((v, i) => `${i ? "L" : "M"}${x(i).toFixed(1)},${y(v).toFixed(1)}`).join("");
    const gid = "sp" + Math.random().toString(36).slice(2, 8);
    return `<svg viewBox="0 0 ${w} ${h}" preserveAspectRatio="none" aria-hidden="true">
      <defs><linearGradient id="${gid}" x1="0" x2="0" y1="0" y2="1"><stop offset="0" stop-color="${color}" stop-opacity=".22"/><stop offset="1" stop-color="${color}" stop-opacity="0"/></linearGradient></defs>
      <path d="${line}L${w},${h}L0,${h}Z" fill="url(#${gid})"/>
      <path d="${line}" fill="none" stroke="${color}" stroke-width="2" vector-effect="non-scaling-stroke" stroke-linejoin="round" stroke-linecap="round"/></svg>`;
  }

  function axisLabels(daily, plotW, padL) {
    const n = daily.length;
    const want = Math.max(2, Math.min(n, Math.floor(plotW / 70)));
    const step = Math.max(1, Math.ceil((n - 1) / (want - 1)));
    const out = [];
    for (let i = 0; i < n; i += step) out.push(i);
    if (out[out.length - 1] !== n - 1 && (n - 1 - out[out.length - 1]) >= step / 2) out.push(n - 1);
    return out;
  }

  function renderMain() {
    const d = state.data;
    if (!d) return;
    const key = state.metric, m = METRICS[key];
    const daily = d.daily;
    const vals = daily.map(r => Number(r[key] || 0));
    const total = vals.reduce((a, b) => a + b, 0);
    // Unique visitors cannot be summed across days: use the de-duplicated period total.
    const periodTotal = Number(d.totals?.[key] ?? total);
    const peakI = vals.indexOf(Math.max(...vals));
    $("mwaMainTitle").textContent = `${m.label} per day`;
    $("mwaMainSub").textContent = total
      ? `${fmt(periodTotal)} ${key === "visitors" ? "unique visitors in total" : m.unit} · busiest day ${longDate(daily[peakI].day)} (${fmt(vals[peakI])}) · average ${(total / vals.length).toFixed(1)} a day`
      : `No ${m.unit} recorded in this period yet`;

    const host = $("mwaMain");
    const W = Math.max(300, host.clientWidth || 700), H = W < 520 ? 220 : 280;
    const padL = 36, padR = 12, padT = 16, padB = 28;
    const pw = W - padL - padR, ph = H - padT - padB;
    const max = niceMax(Math.max(...vals, 1));
    const n = vals.length;
    const x = i => padL + (n === 1 ? pw / 2 : (i / (n - 1)) * pw);
    const y = v => padT + ph - (v / max) * ph;
    const ticks = [0, max / 4, max / 2, (3 * max) / 4, max];
    const line = vals.map((v, i) => `${i ? "L" : "M"}${x(i).toFixed(1)},${y(v).toFixed(1)}`).join("");
    const area = `${line}L${x(n - 1).toFixed(1)},${padT + ph}L${x(0).toFixed(1)},${padT + ph}Z`;
    const labels = axisLabels(daily, pw, padL);

    host.innerHTML = `<svg viewBox="0 0 ${W} ${H}" height="${H}" role="img" aria-label="${m.label} per day, ${shortDate(d.range.from)} to ${shortDate(d.range.to)}">
      <defs><linearGradient id="mwaArea" x1="0" x2="0" y1="0" y2="1"><stop offset="0" stop-color="${m.color}" stop-opacity=".26"/><stop offset="1" stop-color="${m.color}" stop-opacity=".02"/></linearGradient></defs>
      ${ticks.map(t => `<line x1="${padL}" x2="${W - padR}" y1="${y(t)}" y2="${y(t)}" stroke="#eef2ee" ${t ? 'stroke-dasharray="3 4"' : ""}/>
        <text x="${padL - 8}" y="${y(t) + 4}" text-anchor="end">${fmt(Math.round(t * 10) / 10)}</text>`).join("")}
      ${labels.map(i => `<text x="${x(i)}" y="${H - 8}" text-anchor="${i === 0 ? "start" : i === n - 1 ? "end" : "middle"}">${shortDate(daily[i].day)}</text>`).join("")}
      <path d="${area}" fill="url(#mwaArea)"/>
      <path d="${line}" fill="none" stroke="${m.color}" stroke-width="2.5" stroke-linejoin="round" stroke-linecap="round"/>
      ${total && n <= 45 ? `<circle cx="${x(peakI)}" cy="${y(vals[peakI])}" r="5" fill="${m.color}" stroke="#fff" stroke-width="2"/>` : ""}
      <g id="mwaCross" style="display:none"><line y1="${padT}" y2="${padT + ph}" stroke="#183729" stroke-opacity=".25" stroke-dasharray="3 3"/><circle r="5.5" fill="${m.color}" stroke="#fff" stroke-width="2.5"/></g>
      <rect x="${padL}" y="0" width="${pw}" height="${H}" fill="transparent" id="mwaHit"/>
    </svg><div class="mwa-tip" id="mwaTip"></div>`;

    const svg = host.querySelector("svg"), cross = $("mwaCross"), tip = $("mwaTip");
    const show = clientX => {
      const r = svg.getBoundingClientRect();
      const sx = ((clientX - r.left) / r.width) * W;
      const i = Math.max(0, Math.min(n - 1, Math.round(((sx - padL) / pw) * (n - 1))));
      const cx = x(i), cy = y(vals[i]);
      cross.style.display = "";
      cross.querySelector("line").setAttribute("x1", cx);
      cross.querySelector("line").setAttribute("x2", cx);
      cross.querySelector("circle").setAttribute("cx", cx);
      cross.querySelector("circle").setAttribute("cy", cy);
      const row = daily[i];
      tip.innerHTML = `<small>${longDate(row.day)}</small><b>${fmt(vals[i])}</b> ${vals[i] === 1 ? m.unit.replace(/s$/, "") : m.unit}` +
        (key === "visitors" ? `<small>${fmt(row.visits)} visits · ${fmt(row.downloads)} downloads</small>` : "");
      const px = (cx / W) * r.width, py = (cy / H) * r.height;
      tip.style.left = `${Math.min(Math.max(px, 70), r.width - 70)}px`;
      tip.style.top = `${py}px`;
      tip.classList.add("on");
    };
    const hide = () => { cross.style.display = "none"; tip.classList.remove("on"); };
    svg.addEventListener("pointermove", e => show(e.clientX));
    svg.addEventListener("pointerdown", e => show(e.clientX));
    svg.addEventListener("pointerleave", hide);
  }

  function renderDownloads() {
    const d = state.data, daily = d.daily;
    const vals = daily.map(r => Number(r.downloads || 0));
    const total = vals.reduce((a, b) => a + b, 0);
    $("mwaDlSub").textContent = total ? `${fmt(total)} downloads · ${fmt(d.totals.downloaders)} members downloading` : "No downloads in this period yet";
    const host = $("mwaDlChart");
    const W = Math.max(280, host.clientWidth || 500), H = 200;
    const padL = 30, padR = 6, padT = 12, padB = 26;
    const pw = W - padL - padR, ph = H - padT - padB, n = vals.length;
    const max = niceMax(Math.max(...vals, 1));
    const slot = pw / n, gap = Math.min(4, Math.max(2, slot * 0.25)), bw = Math.max(1.5, slot - gap);
    const y = v => padT + ph - (v / max) * ph;
    const labels = axisLabels(daily, pw, padL);
    const bar = (v, i) => {
      if (!v) return "";
      const x0 = padL + i * slot + gap / 2, top = y(v), h = padT + ph - top, r = Math.min(4, bw / 2, h);
      return `<path d="M${x0},${padT + ph}V${top + r}Q${x0},${top} ${x0 + r},${top}H${x0 + bw - r}Q${x0 + bw},${top} ${x0 + bw},${top + r}V${padT + ph}Z" fill="${GOLD}"/>`;
    };
    host.innerHTML = `<svg viewBox="0 0 ${W} ${H}" height="${H}" role="img" aria-label="Downloads per day">
      ${[0, max / 2, max].map(t => `<line x1="${padL}" x2="${W - padR}" y1="${y(t)}" y2="${y(t)}" stroke="#eef2ee" ${t ? 'stroke-dasharray="3 4"' : ""}/><text x="${padL - 7}" y="${y(t) + 4}" text-anchor="end">${fmt(t)}</text>`).join("")}
      ${vals.map(bar).join("")}
      ${labels.map(i => `<text x="${padL + i * slot + slot / 2}" y="${H - 7}" text-anchor="${i === 0 ? "start" : i === n - 1 ? "end" : "middle"}">${shortDate(daily[i].day)}</text>`).join("")}
      ${vals.map((v, i) => `<rect x="${padL + i * slot}" y="${padT}" width="${slot}" height="${ph}" fill="transparent" data-i="${i}"/>`).join("")}
    </svg><div class="mwa-tip" id="mwaDlTip"></div>`;
    const svg = host.querySelector("svg"), tip = $("mwaDlTip");
    const show = e => {
      const i = Number(e.target.dataset?.i);
      if (Number.isNaN(i)) return;
      const r = svg.getBoundingClientRect();
      tip.innerHTML = `<small>${longDate(daily[i].day)}</small><b>${fmt(vals[i])}</b> download${vals[i] === 1 ? "" : "s"}`;
      tip.style.left = `${Math.min(Math.max(((padL + i * slot + slot / 2) / W) * r.width, 60), r.width - 60)}px`;
      tip.style.top = `${(y(vals[i]) / H) * r.height}px`;
      tip.classList.add("on");
    };
    svg.addEventListener("pointermove", show);
    svg.addEventListener("pointerdown", show);
    svg.addEventListener("pointerleave", () => tip.classList.remove("on"));
  }

  function renderHeat() {
    const cells = new Map((state.data.heatmap || []).map(c => [`${c.dow}-${c.hour}`, Number(c.visits)]));
    const max = Math.max(0, ...cells.values());
    const color = v => (!v ? "#f3f6f3" : HEAT[Math.min(HEAT.length - 1, 1 + Math.floor((v / max) * (HEAT.length - 1.001)))]);
    let html = `<div class="mwa-heat" role="img" aria-label="Visits by weekday and hour"><span></span>`;
    for (let h = 0; h < 24; h++) html += `<span class="hr">${h % 6 === 0 ? String(h).padStart(2, "0") : ""}</span>`;
    DOW.forEach((name, di) => {
      html += `<span>${name}</span>`;
      for (let h = 0; h < 24; h++) {
        const v = cells.get(`${di + 1}-${h}`) || 0;
        html += `<i style="background:${color(v)}" title="${name} ${String(h).padStart(2, "0")}:00–${String(h).padStart(2, "0")}:59 · ${fmt(v)} visit${v === 1 ? "" : "s"}"></i>`;
      }
    });
    html += `</div><div class="mwa-legend">Fewer ${HEAT.map(c => `<i style="background:${c}"></i>`).join("")} More</div>`;
    if (!max) html = `<div class="mwa-empty">No visits recorded in this period yet.</div>`;
    $("mwaHeat").innerHTML = html;
  }

  /* ---------- lists ---------- */
  function rankRows(items, { name, sub, value, valueSub, color, href }) {
    if (!items.length) return `<div class="mwa-empty">Nothing recorded in this period yet.</div>`;
    const max = Math.max(1, ...items.map(value));
    return items.map((it, i) => {
      const label = `<b>${esc(name(it))}</b><small>${esc(sub(it))}</small>`;
      const link = href ? href(it) : "";
      return `<div class="mwa-row">
        <span class="rank">${i + 1}</span>
        <span class="name">${link ? `<a href="${esc(link)}" target="_blank" rel="noopener">${label}</a>` : label}</span>
        <span class="val">${fmt(value(it))}${valueSub ? `<small>${esc(valueSub(it))}</small>` : ""}</span>
        <span class="mwa-bar"><span style="width:${Math.max(3, (value(it) / max) * 100)}%;background:${color}"></span></span>
      </div>`;
    }).join("");
  }

  function renderCountries() {
    const g = state.geo;
    if (!g) {
      $("mwaUgSub").textContent = "Country figures could not be loaded.";
      ["mwaUg", "mwaUgPages", "mwaCountries"].forEach(id => { $(id).innerHTML = ""; });
      return;
    }
    const since = g.since ? new Date(g.since).toLocaleDateString("en-GB", { day: "numeric", month: "long" }) : "";
    $("mwaUgSub").textContent = since
      ? `Last ${state.days} days. Country recorded since ${since}. Many foreign visits are bots, so this is the truer count.`
      : "Country is recorded from now on. The first visits will appear here soon.";
    const u = g.uganda || {}, o = g.other || {};
    $("mwaUg").innerHTML = `
      <span><b>${fmt(u.visitors_today)}</b> from Uganda today</span>
      <span><b>${fmt(u.visitors)}</b> Ugandan visitors</span>
      <span><b>${fmt(u.visits)}</b> Ugandan visits</span>
      <span><b>${fmt(o.visitors)}</b> visitors from elsewhere</span>`;
    let names = null;
    try { names = new Intl.DisplayNames(["en"], { type: "region" }); } catch (e) { /* show the code */ }
    const country = c => { try { return names?.of(c) || c; } catch (e) { return c; } };
    const visits = x => `${fmt(x.visits)} visit${Number(x.visits) === 1 ? "" : "s"}`;
    $("mwaUgPages").innerHTML = rankRows(g.uganda_pages || [], { name: p => p.path, sub: visits, value: p => Number(p.visitors), color: GREEN, href: p => p.path });
    $("mwaCountries").innerHTML = rankRows(g.countries || [], { name: c => country(c.country), sub: visits, value: c => Number(c.visitors), color: GOLD });
  }

  function renderLists() {
    renderCountries();
    const d = state.data;
    $("mwaResSub").textContent = `Last ${state.days} days · ${fmt(d.totals.downloads)} downloads in total`;
    $("mwaTopRes").innerHTML = rankRows(d.top_resources || [], {
      name: r => r.title,
      sub: r => [r.class_level, r.subject].filter(Boolean).join(" · ") || "Resource",
      value: r => Number(r.downloads),
      valueSub: r => `${fmt(r.downloaders)} member${Number(r.downloaders) === 1 ? "" : "s"}`,
      color: GOLD
    });
    const secTotal = (d.sections || []).reduce((a, s) => a + Number(s.visits), 0) || 1;
    $("mwaSections").innerHTML = rankRows(d.sections || [], {
      name: s => s.section,
      sub: s => `${fmt(s.visitors)} unique visitor${Number(s.visitors) === 1 ? "" : "s"}`,
      value: s => Number(s.visits),
      valueSub: s => `${Math.round((Number(s.visits) / secTotal) * 100)}%`,
      color: GREEN
    });
    $("mwaPages").innerHTML = rankRows(d.top_pages || [], {
      name: p => prettyPath(p.path).name,
      sub: p => `${prettyPath(p.path).section} · ${p.path}`,
      value: p => Number(p.visits),
      valueSub: p => `${fmt(p.visitors)} visitor${Number(p.visitors) === 1 ? "" : "s"}`,
      color: GREEN,
      href: p => p.path
    });
    const dlIcon = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3v12m-5-5 5 5 5-5M4 17v3h16v-3" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>';
    const feed = d.recent_downloads || [];
    $("mwaFeed").innerHTML = feed.length ? feed.map(f => `<div><span class="ic">${dlIcon}</span><span class="t"><b>${esc(f.title)}</b><small>${new Date(f.at).toLocaleString("en-GB", { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit" })}</small></span><small>${timeAgo(f.at)}</small></div>`).join("") : `<div class="mwa-empty">No downloads yet.</div>`;
    $("mwaContent").innerHTML = rankRows(d.top_content || [], {
      name: c => c.title,
      sub: c => c.kind,
      value: c => Number(c.views),
      color: GREEN
    }).replace(/<small>(Job|Update)<\/small>/g, (_, k) => `<small><span class="mwa-tag ${k === "Job" ? "job" : ""}">${k}</span></small>`);
  }

  function renderTable() {
    const rows = [...state.data.daily].reverse();
    $("mwaTable").innerHTML = `<thead><tr><th>Day</th><th>Unique visitors</th><th>Visits</th><th>Downloads</th><th>New members</th></tr></thead><tbody>` +
      rows.map(r => `<tr><td>${longDate(r.day)}</td><td>${fmt(r.visitors)}</td><td>${fmt(r.visits)}</td><td>${fmt(r.downloads)}</td><td>${fmt(r.signups)}</td></tr>`).join("") + "</tbody>";
  }

  /* ---------- dashboard-home strip ---------- */
  function renderHomeStrip() {
    const host = $("analyticsHomeStrip");
    if (!host || !state.data) return;
    const d = state.data, t = d.today || {};
    const tot = d.totals || {};
    const last7 = d.daily.slice(-7);
    const sum = k => last7.reduce((a, r) => a + Number(r[k] || 0), 0);
    host.innerHTML = `
      <article class="overview-card"><span>Visitors today</span><strong>${fmt(t.visitors)}</strong><small>${fmt(sum("visits"))} visits in the last 7 days</small></article>
      <article class="overview-card"><span>Downloads today</span><strong>${fmt(t.downloads)}</strong><small>${fmt(sum("downloads"))} in the last 7 days</small></article>
      <article class="overview-card"><span>Unique visitors · ${state.days} days</span><strong>${fmt(tot.visitors)}</strong><small>${fmt(tot.signups)} new members</small></article>
      <button type="button" class="overview-link" data-view="analyticsView">Open analytics →</button>`;
    host.hidden = false;
    host.querySelector("[data-view]").addEventListener("click", () => window.showAdminView?.("analyticsView"));
  }

  /* ---------- boot ---------- */
  function init() {
    addStyles();
    const root = $("analyticsView");
    if (!root) return;
    buildView(root);
    // Load once an admin session exists; the admin page sets __MWALIMU_DB__.
    const tryLoad = () => {
      const db = window.__MWALIMU_DB__;
      if (!db) return;
      db.auth.getSession().then(({ data }) => {
        if (data?.session?.user?.app_metadata?.role === "admin" && !state.data) load();
      });
    };
    tryLoad();
    window.__MWALIMU_DB__?.auth.onAuthStateChange((event, session) => {
      if (session?.user?.app_metadata?.role === "admin" && !state.data && (event === "SIGNED_IN" || event === "INITIAL_SESSION")) setTimeout(load, 0);
    });
    // Redraw charts at the right width when the view becomes visible.
    new MutationObserver(() => { if (!root.hidden && state.data) renderCharts(); })
      .observe(root, { attributes: true, attributeFilter: ["hidden"] });
    // Keep "today" fresh while the dashboard is left open.
    setInterval(() => { if (!document.hidden && state.data) load(); }, 5 * 60 * 1000);
  }

  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init, { once: true });
  else init();
})();
