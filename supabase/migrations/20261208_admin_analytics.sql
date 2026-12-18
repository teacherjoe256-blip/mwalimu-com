-- Admin analytics for the dashboard (mwalimu-admin-analytics.js).
-- One read-only function returns everything the Analytics view draws, computed from
-- the raw events in mwalimu_analytics_events, resource_downloads and auth.users.
-- Days are counted in Kampala time. Only signed-in admins may call it.
--
-- Note: page_view events are de-duplicated per visitor every 30 minutes (see
-- mwalimu_dedupe_analytics_event), so a "visit" is a browsing session, not every page.

create index if not exists resource_downloads_downloaded_at_idx
  on public.resource_downloads (downloaded_at desc);

create or replace function public.mwalimu_admin_analytics(p_days integer default 30)
returns jsonb
language plpgsql
stable
security definer
set search_path = public, pg_temp
as $$
declare
  tz        constant text := 'Africa/Kampala';
  v_days    integer := least(greatest(coalesce(p_days, 30), 1), 365);
  v_today   date := (now() at time zone tz)::date;
  v_from    date := v_today - (v_days - 1);
  v_prev    date := v_from - v_days;
  v_start   timestamptz := (v_from::timestamp) at time zone tz;
  v_pstart  timestamptz := (v_prev::timestamp) at time zone tz;
  v_tstart  timestamptz := (v_today::timestamp) at time zone tz;
  result    jsonb;
begin
  if coalesce(auth.jwt() -> 'app_metadata' ->> 'role', '') <> 'admin' then
    raise exception 'Admin access required' using errcode = '42501';
  end if;

  with visits as (
    select e.visitor_id, e.page_path, e.created_at,
           (e.created_at at time zone tz) as local_ts
    from mwalimu_analytics_events e
    where e.event_type = 'page_view'
      and e.created_at >= v_pstart
      and coalesce(e.page_path, '') not like '/mwalimu-admin%'
      and coalesce(e.page_path, '') not like '/admin%'
  ),
  cur as (select * from visits where created_at >= v_start),
  prev as (select * from visits where created_at < v_start),
  dls as (
    select d.resource_id, d.user_id, d.downloaded_at
    from resource_downloads d where d.downloaded_at >= v_pstart
  ),
  cur_dl as (select * from dls where downloaded_at >= v_start),
  prev_dl as (select * from dls where downloaded_at < v_start),
  sign as (
    select u.created_at from auth.users u where u.created_at >= v_pstart
  ),
  days as (
    select g::date as day from generate_series(v_from, v_today, interval '1 day') g
  ),
  first_seen as (
    select visitor_id, min(created_at) as first_at
    from mwalimu_analytics_events
    where event_type = 'page_view' and visitor_id in (select visitor_id from cur)
    group by visitor_id
  )
  select jsonb_build_object(
    'range', jsonb_build_object('days', v_days, 'from', v_from, 'to', v_today, 'timezone', tz),
    'daily', (
      select coalesce(jsonb_agg(jsonb_build_object(
        'day', d.day,
        'visitors', (select count(distinct visitor_id) from cur where local_ts::date = d.day),
        'visits', (select count(*) from cur where local_ts::date = d.day),
        'downloads', (select count(*) from cur_dl where (downloaded_at at time zone tz)::date = d.day),
        'signups', (select count(*) from sign where created_at >= v_start and (created_at at time zone tz)::date = d.day)
      ) order by d.day), '[]'::jsonb) from days d
    ),
    'totals', jsonb_build_object(
      'visitors', (select count(distinct visitor_id) from cur),
      'visits', (select count(*) from cur),
      'downloads', (select count(*) from cur_dl),
      'downloaders', (select count(distinct user_id) from cur_dl),
      'signups', (select count(*) from sign where created_at >= v_start),
      'new_visitors', (select count(*) from first_seen where first_at >= v_start),
      'update_views', (select count(*) from mwalimu_analytics_events where event_type = 'update_view' and created_at >= v_start),
      'job_views', (select count(*) from mwalimu_analytics_events where event_type = 'job_view' and created_at >= v_start)
    ),
    'previous', jsonb_build_object(
      'visitors', (select count(distinct visitor_id) from prev),
      'visits', (select count(*) from prev),
      'downloads', (select count(*) from prev_dl),
      'signups', (select count(*) from sign where created_at < v_start)
    ),
    'today', jsonb_build_object(
      'visitors', (select count(distinct visitor_id) from cur where created_at >= v_tstart),
      'visits', (select count(*) from cur where created_at >= v_tstart),
      'downloads', (select count(*) from cur_dl where downloaded_at >= v_tstart)
    ),
    'all_time', jsonb_build_object(
      'visitors', (select count(distinct visitor_id) from mwalimu_analytics_events where event_type = 'page_view'),
      'downloads', (select count(*) from resource_downloads),
      'members', (select count(*) from auth.users),
      'tracking_since', (select min(created_at) from mwalimu_analytics_events)
    ),
    'sections', (
      select coalesce(jsonb_agg(jsonb_build_object('section', section, 'visits', n, 'visitors', v) order by n desc), '[]'::jsonb)
      from (
        select case
                 when page_path in ('/', '/index', '/index.html') then 'Home'
                 when page_path like '/resources%' then 'Resources'
                 when page_path like '/updates%' then 'Updates'
                 when page_path like '/jobs%' then 'Jobs'
                 when page_path like '/ai%' then 'AI tools'
                 when page_path like '/academy%' then 'Academy'
                 when page_path like '/community%' then 'Community'
                 else 'Other pages'
               end as section,
               count(*) as n, count(distinct visitor_id) as v
        from cur group by 1
      ) s
    ),
    'top_pages', (
      select coalesce(jsonb_agg(jsonb_build_object('path', page_path, 'visits', n, 'visitors', v) order by n desc), '[]'::jsonb)
      from (
        select coalesce(nullif(page_path, ''), '/') as page_path, count(*) as n, count(distinct visitor_id) as v
        from cur group by 1 order by 2 desc, 1 limit 10
      ) p
    ),
    'top_resources', (
      select coalesce(jsonb_agg(jsonb_build_object(
               'id', t.resource_id, 'title', coalesce(r.title, 'Deleted resource'),
               'subject', r.subject, 'class_level', r.class_level,
               'downloads', t.n, 'downloaders', t.u) order by t.n desc, r.title), '[]'::jsonb)
      from (
        select resource_id, count(*) as n, count(distinct user_id) as u
        from cur_dl group by 1 order by 2 desc limit 10
      ) t left join resources r on r.id = t.resource_id
    ),
    'top_content', (
      select coalesce(jsonb_agg(jsonb_build_object(
               'id', t.content_id, 'kind', t.kind, 'title', coalesce(c.title, 'Deleted item'), 'views', t.n)
             order by t.n desc, c.title), '[]'::jsonb)
      from (
        select content_id, case when event_type = 'job_view' then 'Job' else 'Update' end as kind, count(*) as n
        from mwalimu_analytics_events
        where event_type in ('update_view', 'job_view') and created_at >= v_start
        group by 1, 2 order by 3 desc limit 8
      ) t left join mwalimu_site_content c on c.id = t.content_id
    ),
    'recent_downloads', (
      select coalesce(jsonb_agg(jsonb_build_object(
               'title', coalesce(r.title, 'Deleted resource'), 'at', d.downloaded_at) order by d.downloaded_at desc), '[]'::jsonb)
      from (select * from resource_downloads order by downloaded_at desc limit 8) d
      left join resources r on r.id = d.resource_id
    ),
    'heatmap', (
      select coalesce(jsonb_agg(jsonb_build_object('dow', dow, 'hour', hr, 'visits', n)), '[]'::jsonb)
      from (
        select extract(isodow from local_ts)::int as dow, extract(hour from local_ts)::int as hr, count(*) as n
        from cur group by 1, 2
      ) h
    )
  ) into result;

  return result;
end;
$$;

revoke all on function public.mwalimu_admin_analytics(integer) from public, anon;
grant execute on function public.mwalimu_admin_analytics(integer) to authenticated;
