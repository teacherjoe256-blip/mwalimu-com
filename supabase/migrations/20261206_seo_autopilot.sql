-- SEO autopilot: data the seo-engine edge function collects and the decisions it makes.
-- Public pages read only the "what to show" tables (overrides, summaries, hub intros, boosts);
-- reports, wishlist and health are visible to admins only.

create table if not exists public.seo_search_daily (
  date date not null, query text not null, page text not null,
  clicks int not null default 0, impressions int not null default 0,
  ctr double precision, position double precision,
  primary key (date, query, page)
);
create index if not exists seo_search_daily_page on public.seo_search_daily (page, date);

create table if not exists public.seo_url_status (
  url text primary key,
  first_seen timestamptz not null default now(),
  last_inspected timestamptz,
  inspections int not null default 0,
  verdict text, coverage_state text, google_canonical text, last_crawl timestamptz,
  indexed boolean not null default false,
  boosted boolean not null default false,
  in_sitemap boolean not null default true,
  title text
);

create table if not exists public.seo_overrides (
  path text primary key,                    -- e.g. /resources/senior-6-chemistry
  title text, description text,
  status text not null default 'testing',   -- testing | kept | reverted
  previous jsonb,                           -- title/description before the change
  baseline jsonb,                           -- clicks/impressions/ctr/position before
  result jsonb,                             -- same, measured after
  queries text[],
  started_at timestamptz not null default now(),
  decided_at timestamptz
);

create table if not exists public.resource_seo (
  resource_id uuid primary key references public.resources(id) on delete cascade,
  summary text, topics text[], sample_questions text[], faq jsonb,
  source_updated_at timestamptz, generated_at timestamptz not null default now(),
  status text not null default 'ok', error text
);

create table if not exists public.hub_seo (
  path text primary key, intro text, faq jsonb, queries text[],
  content_hash text, generated_at timestamptz not null default now()
);

create table if not exists public.seo_wishlist (
  topic text primary key,                   -- e.g. "Senior 4 Physics" or a raw search
  class_level text, subject text, example_queries text[],
  impressions int not null default 0, has_content boolean not null default false,
  first_seen timestamptz not null default now(), last_seen timestamptz not null default now()
);

create table if not exists public.seo_health (
  id bigserial primary key, checked_at timestamptz not null default now(),
  check_name text not null, ok boolean not null, detail text
);

create table if not exists public.seo_reports (
  week_start date primary key, report jsonb not null, created_at timestamptz not null default now()
);

create table if not exists public.seo_runs (
  id bigserial primary key, task text not null, started_at timestamptz not null default now(),
  finished_at timestamptz, status text, details jsonb
);

-- Row-level security
do $$
declare t text;
begin
  foreach t in array array['seo_search_daily','seo_url_status','seo_overrides','resource_seo','hub_seo',
                           'seo_wishlist','seo_health','seo_reports','seo_runs'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists "Admins read %1$s" on public.%1$I', t);
    execute format($p$create policy "Admins read %1$s" on public.%1$I for select to authenticated
      using (((select auth.jwt()) -> 'app_metadata' ->> 'role') = 'admin')$p$, t);
  end loop;
end $$;

-- What the public site needs to render pages.
drop policy if exists "Public reads live overrides" on public.seo_overrides;
create policy "Public reads live overrides" on public.seo_overrides for select to anon, authenticated
  using (status in ('testing', 'kept'));
drop policy if exists "Public reads resource summaries" on public.resource_seo;
create policy "Public reads resource summaries" on public.resource_seo for select to anon, authenticated
  using (status = 'ok');
drop policy if exists "Public reads hub intros" on public.hub_seo;
create policy "Public reads hub intros" on public.hub_seo for select to anon, authenticated using (true);
drop policy if exists "Public reads boosted pages" on public.seo_url_status;
create policy "Public reads boosted pages" on public.seo_url_status for select to anon, authenticated
  using (boosted and in_sitemap);

-- Keep raw search rows for 16 months (Google's own retention).
create or replace function public.seo_prune() returns void language sql as $$
  delete from public.seo_search_daily where date < current_date - interval '16 months';
  delete from public.seo_health where checked_at < now() - interval '90 days';
  delete from public.seo_runs where started_at < now() - interval '90 days';
$$;

-- Aggregates used by seo-engine (keeps row counts small).
create or replace function public.seo_agg(p_from date, p_to date, p_dim text)
returns table(key text, clicks bigint, impressions bigint, avg_position double precision)
language sql stable as $$
  select case when p_dim = 'query' then query else page end as key,
         sum(clicks), sum(impressions),
         sum(position * impressions) / nullif(sum(impressions), 0)
  from public.seo_search_daily
  where date between p_from and p_to
  group by 1
$$;

create or replace function public.seo_page_queries(p_page text, p_from date, p_to date, p_limit int default 12)
returns table(query text, impressions bigint, clicks bigint)
language sql stable as $$
  select query, sum(impressions), sum(clicks) from public.seo_search_daily
  where page = p_page and date between p_from and p_to
  group by query order by 2 desc limit p_limit
$$;

revoke execute on function public.seo_agg(date, date, text) from anon, authenticated;
revoke execute on function public.seo_page_queries(text, date, date, int) from anon, authenticated;
revoke execute on function public.seo_prune() from anon, authenticated;
