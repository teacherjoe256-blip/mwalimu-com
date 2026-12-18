-- SEO autopilot schedule (all times UTC; Uganda is UTC+3). Each job calls one seo-engine task.
-- Uses the same Vault secret as the Google indexing job (mwalimu_indexing_cron_secret).
do $$
declare
  j record;
begin
  for j in select * from (values
    ('mwalimu-seo-collect',  '15 2 * * *',    'collect'),   -- Search Console data, daily
    ('mwalimu-seo-inspect',  '25 * * * *',    'inspect'),   -- index status of pages, hourly
    ('mwalimu-seo-enrich',   '*/20 * * * *',  'enrich'),    -- read new uploads, write summaries
    ('mwalimu-seo-hubs',     '40 3,15 * * *', 'hubs'),      -- class/subject page intros, twice daily
    ('mwalimu-seo-health',   '5 5 * * *',     'health'),    -- site checks + self-repair, daily
    ('mwalimu-seo-gaps',     '30 4 * * 1',    'gaps'),      -- upload wishlist, Mondays
    ('mwalimu-seo-optimize', '40 4 * * 1',    'optimize'),  -- title experiments, Mondays
    ('mwalimu-seo-report',   '20 5 * * 1',    'report')     -- weekly report, Mondays
  ) as t(name, sched, task)
  loop
    perform cron.unschedule(jobid) from cron.job where jobname = j.name;
    perform cron.schedule(j.name, j.sched, format($job$
      select net.http_post(
        url := 'https://ilzbxafrtxfurccqdpub.supabase.co/functions/v1/seo-engine',
        headers := jsonb_build_object(
          'Content-Type', 'application/json',
          'x-mwalimu-cron-secret',
          (select decrypted_secret from vault.decrypted_secrets where name = 'mwalimu_indexing_cron_secret' limit 1)
        ),
        body := %L::jsonb,
        timeout_milliseconds := 150000
      );
    $job$, json_build_object('task', j.task)::text));
  end loop;
end $$;
