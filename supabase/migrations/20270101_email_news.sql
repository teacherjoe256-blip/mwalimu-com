-- News emails: who wants them, the emails themselves, and who each one went to.
-- kind 'weekly' and 'news' go only to members who said yes. 'notice' (important messages) goes to every member.

create table if not exists public.email_news (
  user_id uuid primary key references auth.users(id) on delete cascade,
  wants boolean not null,
  token text not null unique default replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', ''),
  source text not null,            -- where the last answer came from: signup, prompt, unsubscribe, brevo
  synced boolean not null default false, -- is the Brevo list up to date with this answer?
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.email_campaigns (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('weekly','news','notice')),
  subject text, body text,
  status text not null default 'draft' check (status in ('draft','sending','sent','cancelled')),
  asking text check (asking in ('subject','body')),
  chat_id bigint, bot_message_id bigint, user_id bigint, -- the Telegram chat it was written in
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.email_sends (
  campaign_id uuid not null references public.email_campaigns(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  status text not null default 'queued' check (status in ('queued','sending','sent','failed','skipped')),
  attempts int not null default 0,
  error text,
  updated_at timestamptz not null default now(),
  primary key (campaign_id, user_id)
);
create index if not exists email_sends_open on public.email_sends (status) where status in ('queued','sending');
create table if not exists public.email_settings (
  only_one boolean primary key default true check (only_one),
  weekly_on boolean not null default false,
  weekly_upto timestamptz not null default now() - interval '7 days', -- resources up to here were already announced
  brevo_list_id bigint
);
insert into public.email_settings default values on conflict do nothing;

alter table public.email_news enable row level security;
alter table public.email_campaigns enable row level security;
alter table public.email_sends enable row level security;
alter table public.email_settings enable row level security;
revoke all on public.email_news, public.email_campaigns, public.email_sends, public.email_settings from anon, authenticated;

-- For the signed-in member: true, false, or null when they have not been asked.
create or replace function public.get_my_email_news() returns boolean
language sql stable security definer set search_path = '' as $$
  select wants from public.email_news where user_id = auth.uid();
$$;
create or replace function public.set_my_email_news(p_wants boolean, p_source text) returns void
language plpgsql security definer set search_path = '' as $$
begin
  if auth.uid() is null or p_wants is null or p_source not in ('signup','prompt') then raise exception 'not allowed'; end if;
  insert into public.email_news (user_id, wants, source) values (auth.uid(), p_wants, p_source)
  on conflict (user_id) do update set wants = excluded.wants, source = excluded.source, synced = false, updated_at = now();
end $$;
revoke all on function public.get_my_email_news() from public, anon;
revoke all on function public.set_my_email_news(boolean, text) from public, anon;
grant execute on function public.get_my_email_news() to authenticated;
grant execute on function public.set_my_email_news(boolean, text) to authenticated;

-- Who an email of this kind goes to.
create or replace function public.email_audience(p_kind text) returns table (user_id uuid, email text)
language sql stable security definer set search_path = '' as $$
  select u.id, u.email::text from auth.users u
  left join public.email_news n on n.user_id = u.id
  where u.email is not null and u.email_confirmed_at is not null and u.deleted_at is null
    and (u.banned_until is null or u.banned_until < now())
    and (p_kind = 'notice' or n.wants);
$$;
create or replace function public.email_audience_count(p_kind text) returns int
language sql stable security definer set search_path = '' as $$ select count(*)::int from public.email_audience(p_kind) $$;

-- Starts sending a draft. Null when it was already started or is incomplete, so a double tap sends once.
create or replace function public.queue_email(p_id uuid) returns int
language plpgsql security definer set search_path = '' as $$
declare k text; n int;
begin
  update public.email_campaigns set status = 'sending', asking = null, updated_at = now()
    where id = p_id and status = 'draft' and subject is not null and body is not null returning kind into k;
  if not found then return null; end if;
  insert into public.email_sends (campaign_id, user_id) select p_id, a.user_id from public.email_audience(k) a;
  get diagnostics n = row_count;
  return n;
end $$;

-- Takes the next emails to send. At most p_daily in 24 hours, which leaves half of Brevo's free 300 a day
-- for welcome and password emails. The rest waits for the next day. Important messages go first.
create or replace function public.claim_email_sends(p_limit int default 25, p_daily int default 150)
returns table (campaign_id uuid, user_id uuid, email text, token text, kind text, subject text, body text)
language plpgsql security definer set search_path = '' as $$
declare room int;
begin
  perform pg_advisory_xact_lock(hashtext('email_sends'));
  -- Interrupted while sending: it may have gone out, so it is never sent again.
  update public.email_sends s set status = 'failed', error = 'interrupted', updated_at = now()
    where s.status = 'sending' and s.updated_at < now() - interval '15 minutes';
  -- Left the list, or the account was closed, after the email was queued.
  update public.email_sends s set status = 'skipped', updated_at = now() from public.email_campaigns c
    where s.status = 'queued' and c.id = s.campaign_id
      and not exists (select 1 from public.email_audience(c.kind) a where a.user_id = s.user_id);
  select least(p_limit, p_daily - count(*)) into room from public.email_sends s
    where s.attempts > 0 and s.updated_at > now() - interval '24 hours' and s.status <> 'queued';
  if room > 0 then
    return query
    with due as (
      select s.campaign_id cid, s.user_id uid from public.email_sends s join public.email_campaigns c on c.id = s.campaign_id
      where s.status = 'queued' and c.status = 'sending' order by (c.kind = 'notice') desc, c.updated_at, s.user_id limit room
    ), claimed as (
      update public.email_sends s set status = 'sending', attempts = s.attempts + 1, updated_at = now()
      from due where s.campaign_id = due.cid and s.user_id = due.uid returning s.campaign_id cid, s.user_id uid
    )
    select c.id, u.id, u.email::text, n.token, c.kind, c.subject, c.body
    from claimed k join public.email_campaigns c on c.id = k.cid join auth.users u on u.id = k.uid
    left join public.email_news n on n.user_id = u.id;
  end if;
end $$;

-- Marks finished emails and returns them with their numbers, once each.
create or replace function public.finish_emails() returns table (id uuid, kind text, subject text, chat_id bigint, sent bigint, failed bigint)
language sql security definer set search_path = '' as $$
  with done as (
    update public.email_campaigns c set status = 'sent', updated_at = now()
    where c.status = 'sending' and not exists (select 1 from public.email_sends s where s.campaign_id = c.id and s.status in ('queued','sending'))
    returning c.id, c.kind, c.subject, c.chat_id
  )
  select d.id, d.kind, d.subject, d.chat_id,
    (select count(*) from public.email_sends s where s.campaign_id = d.id and s.status = 'sent'),
    (select count(*) from public.email_sends s where s.campaign_id = d.id and s.status = 'failed')
  from done d;
$$;

-- Answers not yet copied to the Brevo list.
create or replace function public.unsynced_email_news() returns table (user_id uuid, email text, wants boolean, updated_at timestamptz)
language sql stable security definer set search_path = '' as $$
  select n.user_id, u.email::text, n.wants, n.updated_at from public.email_news n join auth.users u on u.id = n.user_id
  where not n.synced and u.email is not null order by n.updated_at limit 50;
$$;
-- People who unsubscribed from an email written in Brevo itself.
create or replace function public.stop_email_news(p_emails text[]) returns int
language plpgsql security definer set search_path = '' as $$
declare n int;
begin
  update public.email_news e set wants = false, source = 'brevo', synced = true, updated_at = now()
    from auth.users u where u.id = e.user_id and e.wants and e.synced and lower(u.email) = any (p_emails);
  get diagnostics n = row_count;
  return n;
end $$;

revoke all on function public.email_audience(text), public.email_audience_count(text), public.queue_email(uuid), public.claim_email_sends(int, int),
  public.finish_emails(), public.unsynced_email_news(), public.stop_email_news(text[]) from public, anon, authenticated;
grant execute on function public.email_audience(text), public.email_audience_count(text), public.queue_email(uuid), public.claim_email_sends(int, int),
  public.finish_emails(), public.unsynced_email_news(), public.stop_email_news(text[]) to service_role;

-- Every 5 minutes, only when there is something to send or copy.
select cron.schedule('mwalimu-news-mail', '*/5 * * * *', $cron$
  select net.http_post(
    url := 'https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/news-mail?action=run',
    headers := jsonb_build_object('Content-Type','application/json','x-mwalimu-cron-secret',
      (select decrypted_secret from vault.decrypted_secrets where name = 'mwalimu_auto_jobs_cron_secret' limit 1)),
    body := '{}'::jsonb, timeout_milliseconds := 60000)
  where exists (select 1 from public.email_campaigns where status = 'sending') or exists (select 1 from public.email_news where not synced)
$cron$);
-- Friday 18:12 in Kampala. Sends nothing until weekly_on is set, and nothing when there are no new resources.
select cron.schedule('mwalimu-weekly-mail', '12 15 * * 5', $cron$
  select net.http_post(
    url := 'https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/news-mail?action=weekly',
    headers := jsonb_build_object('Content-Type','application/json','x-mwalimu-cron-secret',
      (select decrypted_secret from vault.decrypted_secrets where name = 'mwalimu_auto_jobs_cron_secret' limit 1)),
    body := '{}'::jsonb, timeout_milliseconds := 60000)
  where exists (select 1 from public.email_settings where weekly_on)
$cron$);
