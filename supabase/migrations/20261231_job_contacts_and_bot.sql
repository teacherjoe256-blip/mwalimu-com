-- Contacts on vacancies, so teachers can apply from mwalimu.site without opening another website,
-- and the drafts table of the Mwalimu Jobs Telegram bot (supabase/functions/telegram-jobs).

alter table public.mwalimu_site_content
  add column if not exists contact_email text,
  add column if not exists contact_phone text,
  add column if not exists contact_whatsapp text,
  add column if not exists how_to_apply text;

create table if not exists public.telegram_jobs (
  id uuid primary key default gen_random_uuid(),
  chat_id bigint not null,
  user_id bigint not null,
  bot_message_id bigint,
  source_text text not null,
  details jsonb not null default '{}'::jsonb,
  posted_details jsonb,
  asking text,
  status text not null default 'draft' check (status in ('draft', 'posting', 'posted', 'cancelled')),
  content_id uuid references public.mwalimu_site_content(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists telegram_jobs_asking_idx on public.telegram_jobs (chat_id) where asking is not null;
create index if not exists telegram_jobs_content_idx on public.telegram_jobs (content_id);
-- Only the bot (service role) uses this table.
alter table public.telegram_jobs enable row level security;
revoke all on public.telegram_jobs from anon, authenticated;

-- Jobs from the bot that give no deadline come down 30 days after they were posted or last edited.
select cron.unschedule(jobid) from cron.job where jobname = 'mwalimu-close-undated-jobs';
select cron.schedule('mwalimu-close-undated-jobs', '20 1 * * *', $$
  update public.mwalimu_site_content c set is_published = false, updated_at = now()
  where c.content_type = 'job' and c.is_published and c.deadline is null
    and c.updated_at < now() - interval '30 days'
    and exists (select 1 from public.telegram_jobs t where t.content_id = c.id)
$$);

-- The importer skips a run if one finished in the last 12 hours. Runs are exactly 12 hours apart,
-- so every second one would be skipped; 11 hours lets each one through.
select cron.alter_job(jobid, command := replace(command, 'interval ''12 hours''', 'interval ''11 hours'''))
from cron.job where jobname = 'mwalimu-auto-education-jobs';

-- Great Uganda Jobs links that were cut short at the apostrophe in the school's name.
with fixed(short, full_url) as (values
  ('job-Technical-Drawing-%E2%80%93-1-teacher;-7-years', 'job-Technical-Drawing-%E2%80%93-1-teacher;-7-years''-experience-at-O-and-A-levels-job-at-Viva-College-School-112956'),
  ('job-Swahili-%E2%80%93-1-Teacher;-5-Years', 'job-Swahili-%E2%80%93-1-Teacher;-5-Years''-Experience-at-O-and-A-Levels-job-at-Viva-College-School-112958'),
  ('job-Geography-History-%E2%80%93-1-teacher;-7-years', 'job-Geography-History-%E2%80%93-1-teacher;-7-years''-experience-at-O-and-A-levels-job-at-Viva-College-School-112959'),
  ('job-History-and-Political-Education-Teacher-job-at-St-Joseph', 'job-History-and-Political-Education-Teacher-job-at-St-Joseph''s-Secondary-School-Kakindu-112947'),
  ('job-CRE-Teacher-job-at-St-Joseph', 'job-CRE-Teacher-job-at-St-Joseph''s-Secondary-School-Kakindu-112939'),
  ('job-Entrepreneurship-Teacher-job-at-St-Joseph', 'job-Entrepreneurship-Teacher-job-at-St-Joseph''s-Secondary-School-Kakindu-112940'),
  ('job-Physics-Teacher-job-at-St-Joseph', 'job-Physics-Teacher-job-at-St-Joseph''s-Secondary-School-Kakindu-112941')
), base as (select 'https://greatugandajobs.com/search-job/job-detail/'::text as url),
logs as (
  update public.mwalimu_auto_jobs_log l set source_url = base.url || f.full_url
  from fixed f, base where l.source_url = base.url || f.short
  returning l.published_content_id, l.source_url, f.short
)
update public.mwalimu_site_content c
set source_url = logs.source_url, link_url = logs.source_url, application_url = logs.source_url,
    body = replace(c.body, base.url || logs.short, logs.source_url)
from logs, base where c.id = logs.published_content_id;
