// "Email me new resources and Mwalimu news": a box on the sign-up form, and the same question
// once after signing in for members who have not answered. Answers are saved with set_my_email_news.
(() => {
  const form = document.getElementById("authForm") || document.getElementById("workspaceAuthForm");
  if (!form || typeof supabaseClient === "undefined" || typeof authMode === "undefined") return;
  const workspace = form.id === "workspaceAuthForm";
  const PENDING = "mw-email-news-signup", ANSWERED = "mw-email-news-answered", LATER = "mw-email-news-later";
  const store = (area, key, value) => { try { if (value === undefined) return area.getItem(key); value === null ? area.removeItem(key) : area.setItem(key, value); } catch { return null; } };

  function tickBox(id) {
    const label = document.createElement("label");
    label.style.cssText = "display:flex;align-items:flex-start;gap:10px;margin:14px 0 4px;padding:6px 0;font-size:14px;font-weight:400;line-height:1.45;color:#183729;cursor:pointer";
    const box = document.createElement("input");
    box.type = "checkbox"; box.id = id; box.checked = true;
    box.style.cssText = "flex:none;width:20px;height:20px;min-height:0;margin:0;padding:0;accent-color:#244c3b";
    const text = document.createElement("span");
    text.textContent = "Email me new resources and Mwalimu news. I can unsubscribe at any time.";
    label.append(box, text);
    return { label, box };
  }

  // The sign-up form
  const signup = tickBox("emailNews");
  const submit = form.querySelector('button[type="submit"], button:not([type])');
  const status = document.getElementById("authStatus");
  (status && form.contains(status) ? status : submit).before(signup.label);
  const showBox = () => { signup.label.style.display = authMode === "signup" ? "flex" : "none"; };
  showBox();
  new MutationObserver(showBox).observe(submit, { childList: true, characterData: true, subtree: true }); // its words change with the mode
  form.addEventListener("submit", () => {
    const email = form.querySelector('input[type="email"]').value.trim().toLowerCase();
    store(sessionStorage, PENDING, authMode === "signup" ? JSON.stringify({ email, wants: signup.box.checked }) : null);
  }, true);

  async function save(user, wants, source) {
    const { error } = await supabaseClient.rpc("set_my_email_news", { p_wants: wants, p_source: source });
    if (error) throw error;
    store(localStorage, ANSWERED, user.id);
  }

  // After signing in
  let busy = false;
  async function check(user) {
    if (!user || busy || document.getElementById("emailNewsCard")) return;
    busy = true;
    try {
      const pending = JSON.parse(store(sessionStorage, PENDING) || "null");
      if (pending && pending.email === String(user.email).toLowerCase()) {
        await save(user, pending.wants, "signup");
        store(sessionStorage, PENDING, null);
        return;
      }
      if (store(localStorage, ANSWERED) === user.id || Number(store(localStorage, LATER) || 0) > Date.now()) return;
      const { data, error } = await supabaseClient.rpc("get_my_email_news");
      if (error) return;
      if (data === null) ask(user); else store(localStorage, ANSWERED, user.id);
    } catch { /* asked again on the next page */ } finally { busy = false; }
  }

  function ask(user) {
    const card = document.createElement("section");
    card.id = "emailNewsCard";
    card.setAttribute("aria-label", "Emails from Mwalimu.site");
    card.style.cssText = `position:fixed;z-index:39;left:12px;right:12px;${workspace ? "top:72px" : "bottom:calc(12px + env(safe-area-inset-bottom))"};max-width:420px;margin:0 auto;box-sizing:border-box;padding:16px 18px;background:#fffdf7;border:1px solid #cfdacf;border-radius:18px;box-shadow:0 12px 34px rgba(24,55,41,.22);color:#183729;font-family:inherit`;
    const title = document.createElement("strong");
    title.textContent = "Would you like our emails?";
    title.style.cssText = "display:block;font-size:17px";
    const choice = tickBox("emailNewsAsk");
    const buttons = document.createElement("div");
    buttons.style.cssText = "display:flex;gap:8px;margin-top:10px";
    const button = (text, css) => { const b = document.createElement("button"); b.type = "button"; b.textContent = text; b.style.cssText = "min-height:44px;padding:0 20px;border-radius:999px;font:700 14px inherit;font-family:inherit;cursor:pointer;" + css; buttons.append(b); return b; };
    const ok = button("Save", "border:0;background:#244c3b;color:#fff"), later = button("Not now", "border:0;background:none;color:#244c3b");
    const note = document.createElement("p");
    note.setAttribute("role", "status");
    note.style.cssText = "margin:8px 0 0;font-size:13px;line-height:1.5"; note.hidden = true;
    const say = text => { note.textContent = text; note.hidden = false; };
    later.addEventListener("click", () => { store(localStorage, LATER, String(Date.now() + 7 * 86400000)); card.remove(); });
    ok.addEventListener("click", async () => {
      ok.disabled = true; ok.textContent = "Saving…";
      try {
        await save(user, choice.box.checked, "prompt");
        choice.label.remove(); buttons.remove();
        title.textContent = choice.box.checked ? "Thank you. You are on the list." : "Saved. We won't send you news emails.";
        setTimeout(() => card.remove(), 3000);
      } catch { ok.disabled = false; ok.textContent = "Save"; say("It didn't save. Check your internet and try again."); }
    });
    card.append(title, choice.label, buttons, note);
    document.body.append(card);
  }

  // Outside the callback: Supabase must not be called while it is still running.
  supabaseClient.auth.onAuthStateChange((event, session) => {
    if (event === "SIGNED_IN" || event === "INITIAL_SESSION") setTimeout(() => check(session && session.user), 800);
  });
})();
