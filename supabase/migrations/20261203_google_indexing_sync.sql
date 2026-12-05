-- Google Indexing API sync for job pages (see supabase/functions/google-indexing-sync).
-- Tracks what Google has been told about each /jobs/<slug> URL, and runs the sync every 15 minutes.

create table if not exists public.mwalimu_indexing_state (
  url          text primary key,
  content_id   uuid,
  last_type    text not null,            -- URL_UPDATED (live) | CLOSED | URL_DELETED | PENDING
  notified_at  timestamptz,              -- last successful notification
  last_status  integer,
  last_error   text,
  updated_at   timestamptz not null default now()
);

-- Only the edge function (service role) may read or write this table.
alter table public.mwalimu_indexing_state enable row level security;
revoke all on public.mwalimu_indexing_state from anon, authenticated;

-- The cron secret lives in Vault (created separately so its value is never committed):
--   select vault.create_secret('<random>', 'mwalimu_indexing_cron_secret');
-- and the same value is set as the INDEXING_CRON_SECRET edge-function secret.

select cron.unschedule(jobid) from cron.job where jobname = 'mwalimu-google-indexing-sync';
select cron.schedule(
  'mwalimu-google-indexing-sync',
  '*/15 * * * *',
  $$
  select net.http_post(
    url := 'https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/google-indexing-sync',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-mwalimu-cron-secret',
      (select decrypted_secret from vault.decrypted_secrets where name = 'mwalimu_indexing_cron_secret' limit 1)
    ),
    body := '{}'::jsonb,
    timeout_milliseconds := 60000
  );
  $$
);
