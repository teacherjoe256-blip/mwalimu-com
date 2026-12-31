-- The Telegram channel the jobs bot posts to: each new job, and one message a day about new resources.
create table if not exists public.telegram_channel (
  only_one boolean primary key default true check (only_one),
  chat_id bigint not null,
  title text,
  username text,
  active boolean not null default true,
  added_by bigint not null,
  last_digest_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.telegram_channel enable row level security;
revoke all on public.telegram_channel from anon, authenticated;

-- Which channel message shows a job, so edits and removals reach the channel too.
alter table public.telegram_jobs add column if not exists channel_chat_id bigint;
alter table public.telegram_jobs add column if not exists channel_message_id bigint;

-- 19:05 in Kampala. The bot sends nothing when there is no channel or nothing new.
select cron.schedule('mwalimu-channel-daily', '5 16 * * *', $cron$
  select net.http_post(
    url := 'https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/telegram-jobs?action=daily',
    headers := jsonb_build_object('Content-Type','application/json','x-mwalimu-cron-secret',
      (select decrypted_secret from vault.decrypted_secrets where name = 'mwalimu_auto_jobs_cron_secret' limit 1)),
    body := '{}'::jsonb, timeout_milliseconds := 60000)
  where exists (select 1 from public.telegram_channel where active);
$cron$);
