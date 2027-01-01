-- One welcome email per new member. pg_cron calls the welcome-email function every 5 minutes; it claims
-- waiting members here first, so nobody is emailed twice. Sign-up itself never depends on this.

create table if not exists public.welcome_emails (
  user_id uuid primary key references auth.users(id) on delete cascade,
  status text not null default 'sending' check (status in ('sending','sent','retry','failed')),
  attempts int not null default 1,
  error text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.welcome_emails enable row level security;
revoke all on public.welcome_emails from anon, authenticated;

-- Members from before this feature are marked as done, so only new sign-ups get the email.
insert into public.welcome_emails (user_id, status, attempts, error)
select id, 'sent', 0, 'joined before welcome emails' from auth.users
on conflict do nothing;

-- Takes up to p_limit waiting members: joined in the last 48 hours, never emailed or due a retry.
-- At most p_daily a day, which leaves room in Brevo's free 300 a day and limits abuse by fake sign-ups.
create or replace function public.claim_welcome_emails(p_limit int default 10, p_daily int default 100)
returns table (user_id uuid, email text)
language plpgsql security definer set search_path = '' as $$
declare room int;
begin
  perform pg_advisory_xact_lock(hashtext('welcome_emails'));
  select least(p_limit, p_daily - count(*)) into room from public.welcome_emails w
    where w.attempts > 0 and w.updated_at > now() - interval '24 hours';
  if room <= 0 then return; end if;
  return query
  with due as (
    select u.id, u.email::text as address from auth.users u
    left join public.welcome_emails w on w.user_id = u.id
    where u.email is not null and u.email_confirmed_at is not null and u.deleted_at is null
      and u.created_at > now() - interval '48 hours'
      and (w.user_id is null or (w.status = 'retry' and w.attempts < 3))
    order by u.created_at limit room
  ), claimed as (
    insert into public.welcome_emails as t (user_id) select d.id from due d
    on conflict on constraint welcome_emails_pkey
      do update set status = 'sending', attempts = t.attempts + 1, updated_at = now()
    returning t.user_id
  )
  select d.id, d.address from due d join claimed c on c.user_id = d.id;
end $$;
revoke all on function public.claim_welcome_emails(int, int) from public, anon, authenticated;
grant execute on function public.claim_welcome_emails(int, int) to service_role;

select cron.schedule('mwalimu-welcome-email', '*/5 * * * *', $cron$
  select net.http_post(
    url := 'https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/welcome-email',
    headers := jsonb_build_object('Content-Type','application/json','x-mwalimu-cron-secret',
      (select decrypted_secret from vault.decrypted_secrets where name = 'mwalimu_indexing_cron_secret' limit 1)),
    body := '{}'::jsonb, timeout_milliseconds := 60000)
  where exists (
    select 1 from auth.users u left join public.welcome_emails w on w.user_id = u.id
    where u.created_at > now() - interval '48 hours' and (w.user_id is null or (w.status = 'retry' and w.attempts < 3)))
$cron$);
