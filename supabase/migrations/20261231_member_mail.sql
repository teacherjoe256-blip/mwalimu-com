-- Brevo key storage (Vault), one-time setup links for it, and limits for password reset emails.

create table if not exists public.mail_setup_codes (
  code_sha256 text primary key,
  expires_at timestamptz not null,
  used_at timestamptz,
  created_at timestamptz not null default now()
);
alter table public.mail_setup_codes enable row level security;
revoke all on public.mail_setup_codes from anon, authenticated;

create or replace function public.get_brevo_key() returns text
language sql security definer set search_path = '' as $$
  select decrypted_secret from vault.decrypted_secrets where name = 'brevo_api_key' limit 1;
$$;

-- Saves the key and uses up the setup link in one step. False when the link is expired or already used.
create or replace function public.save_brevo_key(p_code_sha256 text, p_key text) returns boolean
language plpgsql security definer set search_path = '' as $$
declare existing uuid;
begin
  update public.mail_setup_codes set used_at = now()
    where code_sha256 = p_code_sha256 and used_at is null and expires_at > now();
  if not found then return false; end if;
  select id into existing from vault.secrets where name = 'brevo_api_key';
  if existing is null then
    perform vault.create_secret(p_key, 'brevo_api_key', 'Brevo API key for mwalimu.site emails');
  else
    perform vault.update_secret(existing, p_key);
  end if;
  return true;
end $$;

create table if not exists public.password_reset_requests (
  id bigint generated always as identity primary key,
  user_id uuid references auth.users(id) on delete cascade,
  ip_hash text not null,
  created_at timestamptz not null default now()
);
create index if not exists password_reset_requests_created on public.password_reset_requests (created_at);
alter table public.password_reset_requests enable row level security;
revoke all on public.password_reset_requests from anon, authenticated;

-- 'send' = email a link; 'skip' = no such member, or one was just sent; 'busy' = too many from this connection.
-- Limits: per member 1 a minute and 5 a day; per connection 20 an hour; whole site 100 a day.
create or replace function public.claim_password_reset(p_email text, p_ip_hash text) returns text
language plpgsql security definer set search_path = '' as $$
declare member uuid;
begin
  perform pg_advisory_xact_lock(hashtext('password_reset_requests'));
  delete from public.password_reset_requests where created_at < now() - interval '2 days';
  if (select count(*) from public.password_reset_requests where ip_hash = p_ip_hash and created_at > now() - interval '1 hour') >= 20 then
    return 'busy';
  end if;
  select id into member from auth.users where email = lower(p_email) and deleted_at is null and not is_sso_user limit 1;
  if member is not null and (
    exists (select 1 from public.password_reset_requests where user_id = member and created_at > now() - interval '1 minute')
    or (select count(*) from public.password_reset_requests where user_id = member and created_at > now() - interval '1 day') >= 5
    or (select count(*) from public.password_reset_requests where user_id is not null and created_at > now() - interval '1 day') >= 100
  ) then member := null; end if;
  insert into public.password_reset_requests (user_id, ip_hash) values (member, p_ip_hash);
  return case when member is null then 'skip' else 'send' end;
end $$;

revoke all on function public.get_brevo_key() from public, anon, authenticated;
revoke all on function public.save_brevo_key(text, text) from public, anon, authenticated;
revoke all on function public.claim_password_reset(text, text) from public, anon, authenticated;
grant execute on function public.get_brevo_key() to service_role;
grant execute on function public.save_brevo_key(text, text) to service_role;
grant execute on function public.claim_password_reset(text, text) to service_role;
