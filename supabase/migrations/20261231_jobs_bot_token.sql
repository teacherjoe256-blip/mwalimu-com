-- Lets the owner connect the Mwalimu Jobs bot from a one-time page (connect-jobs-bot.html) without
-- opening Supabase. The bot's token is kept encrypted in Vault; only the server can read it.

create table if not exists public.bot_setup_codes (
  code_sha256 text primary key,
  expires_at timestamptz not null,
  used_at timestamptz,
  created_at timestamptz not null default now()
);
alter table public.bot_setup_codes enable row level security;
revoke all on public.bot_setup_codes from anon, authenticated;

create or replace function public.get_telegram_jobs_token() returns text
language sql security definer set search_path = '' as $$
  select decrypted_secret from vault.decrypted_secrets where name = 'telegram_jobs_bot_token' limit 1;
$$;

create or replace function public.set_telegram_jobs_token(new_token text) returns void
language plpgsql security definer set search_path = '' as $$
declare existing uuid;
begin
  select id into existing from vault.secrets where name = 'telegram_jobs_bot_token';
  if existing is null then
    perform vault.create_secret(new_token, 'telegram_jobs_bot_token', 'Mwalimu Jobs Telegram bot');
  else
    perform vault.update_secret(existing, new_token);
  end if;
end $$;

revoke all on function public.get_telegram_jobs_token() from public, anon, authenticated;
revoke all on function public.set_telegram_jobs_token(text) from public, anon, authenticated;
grant execute on function public.get_telegram_jobs_token() to service_role;
grant execute on function public.set_telegram_jobs_token(text) to service_role;
