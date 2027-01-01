-- Records the country of each visit (from Cloudflare's cf-ipcountry header) so the dashboard can show
-- Uganda separately from foreign traffic, much of which is bots in data centres.
-- Only the two-letter country is kept, never the IP address. Earlier visits stay null ("not recorded").
alter table public.mwalimu_analytics_events add column if not exists country text;

create or replace function public.mwalimu_set_event_country()
returns trigger language plpgsql set search_path = public, pg_temp as $$
begin
  -- Always taken from the header, so a visitor cannot send their own value.
  new.country := nullif(upper(left(nullif(current_setting('request.headers', true), '')::json ->> 'cf-ipcountry', 2)), 'XX');
  return new;
exception when others then
  new.country := null;   -- never lose a visit over this
  return new;
end $$;

drop trigger if exists mwalimu_analytics_country_before_insert on public.mwalimu_analytics_events;
create trigger mwalimu_analytics_country_before_insert before insert on public.mwalimu_analytics_events
  for each row execute function public.mwalimu_set_event_country();

create or replace function public.mwalimu_admin_countries(p_days integer default 30)
returns jsonb language plpgsql stable security definer set search_path = public, pg_temp as $$
declare
  tz constant text := 'Africa/Kampala';
  v_today date := (now() at time zone tz)::date;
  v_start timestamptz := ((v_today - (least(greatest(coalesce(p_days, 30), 1), 365) - 1))::timestamp) at time zone tz;
  v_tstart timestamptz := (v_today::timestamp) at time zone tz;
  result jsonb;
begin
  if coalesce(auth.jwt() -> 'app_metadata' ->> 'role', '') <> 'admin' then
    raise exception 'Admin access required' using errcode = '42501';
  end if;
  with v as (
    select visitor_id, page_path, created_at, country from mwalimu_analytics_events
    where event_type = 'page_view' and created_at >= v_start and country is not null
      and coalesce(page_path, '') not like '/mwalimu-admin%' and coalesce(page_path, '') not like '/admin%'
  )
  select jsonb_build_object(
    'since', (select min(created_at) from mwalimu_analytics_events where country is not null),
    'uganda', (select jsonb_build_object(
        'visitors', count(distinct visitor_id), 'visits', count(*),
        'visitors_today', count(distinct visitor_id) filter (where created_at >= v_tstart)) from v where country = 'UG'),
    'other', (select jsonb_build_object('visitors', count(distinct visitor_id), 'visits', count(*)) from v where country <> 'UG'),
    'countries', (select coalesce(jsonb_agg(jsonb_build_object('country', country, 'visitors', n, 'visits', c) order by n desc, country), '[]'::jsonb)
      from (select country, count(distinct visitor_id) n, count(*) c from v group by 1 order by 2 desc limit 8) x),
    'uganda_pages', (select coalesce(jsonb_agg(jsonb_build_object('path', page_path, 'visitors', n, 'visits', c) order by n desc, page_path), '[]'::jsonb)
      from (select coalesce(nullif(page_path, ''), '/') page_path, count(distinct visitor_id) n, count(*) c from v where country = 'UG' group by 1 order by 2 desc limit 8) y)
  ) into result;
  return result;
end $$;
revoke all on function public.mwalimu_admin_countries(integer) from public, anon;
grant execute on function public.mwalimu_admin_countries(integer) to authenticated;
revoke all on function public.mwalimu_set_event_country() from public, anon, authenticated;
