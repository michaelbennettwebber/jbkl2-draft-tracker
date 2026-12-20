-- JB Keeper League 2 draft tracker: shared league data.
-- Run once in Supabase > SQL Editor. Anyone can read; only the listed login can save.
create table if not exists public.league_data (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table public.league_data enable row level security;
create policy "anyone can read league data" on public.league_data
  for select using (true);
create policy "commissioner can save league data" on public.league_data
  for all to authenticated
  using ((auth.jwt() ->> 'email') = 'mwebber@drsctracker.com')
  with check ((auth.jwt() ->> 'email') = 'mwebber@drsctracker.com');
grant select on public.league_data to anon;
grant select, insert, update on public.league_data to authenticated;

-- Trade requests: any coach can propose a pick trade without logging in; only the commissioner can remove them.
create table if not exists public.trade_requests (
  id bigint generated always as identity primary key,
  year text not null,
  data jsonb not null,
  created_at timestamptz default now()
);
alter table public.trade_requests enable row level security;
create policy "anyone can read trade requests" on public.trade_requests
  for select using (true);
create policy "anyone can propose a trade" on public.trade_requests
  for insert to anon, authenticated with check (year in ('2027','2028') and pg_column_size(data) < 4000);
create policy "commissioner can remove trade requests" on public.trade_requests
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'mwebber@drsctracker.com');
grant select, insert on public.trade_requests to anon;
grant select, insert, delete on public.trade_requests to authenticated;
