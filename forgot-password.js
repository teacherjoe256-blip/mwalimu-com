// Adds "Forgot password?" under the password field of the member sign-in boxes.
// The link is emailed by the member-mail function and opens /reset-password.
(() => {
  const form = document.getElementById("authForm") || document.getElementById("workspaceAuthForm");
  const password = form && form.querySelector('input[type="password"]');
  const email = form && form.querySelector('input[type="email"]');
  if (!password || !email) return;

  const button = document.createElement("button");
  button.type = "button";
  button.id = "forgotPassword";
  button.textContent = "Forgot password?";
  button.style.cssText = "display:block;width:auto;margin:4px 0 0 auto;padding:10px 2px;border:0;background:none;box-shadow:none;color:#244c3b;font-family:inherit;font-size:13px;font-weight:700;line-height:1.4;text-decoration:underline;cursor:pointer";
  const status = document.createElement("p");
  status.setAttribute("role", "status");
  status.style.cssText = "margin:4px 0 0;font-size:13px;line-height:1.5;color:#183729";
  status.hidden = true;
  password.after(button, status);
  const show = text => { status.textContent = text; status.hidden = !text; };

  button.addEventListener("click", async () => {
    const address = email.value.trim();
    if (!address || !email.checkValidity()) { show("Type your email address above, then tap “Forgot password?” again."); email.focus(); return; }
    button.disabled = true;
    show("Sending…");
    try {
      const response = await fetch("https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/member-mail?action=reset", {
        method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ email: address })
      });
      const result = await response.json();
      show(result.ok
        ? "If " + address + " has an account, we have emailed it a link to choose a new password. Check your spam folder too."
        : result.error || "That did not work. Please try again.");
    } catch {
      show("Couldn't connect. Check your internet and try again.");
    } finally {
      button.disabled = false;
    }
  });

  // "Get a new link" on /reset-password opens the sign-in box here.
  if (new URLSearchParams(location.search).has("signin")) {
    const modal = document.getElementById("authModal"), toggle = document.getElementById("authModeToggle");
    if (modal && toggle) { modal.classList.add("show"); if (/already have/i.test(toggle.textContent)) toggle.click(); }
  }
})();
