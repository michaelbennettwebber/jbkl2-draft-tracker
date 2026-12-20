-- JBKL2: give the "jb" login commissioner rights on JBKL2 only (not the planner).
-- Run once in Supabase > SQL Editor, after creating the user jb@drsctracker.com.
create policy "jb can save jbkl2 league data" on public.league_data
  for all to authenticated
  using (id = 'jbkl2' and (auth.jwt() ->> 'email') = 'jb@drsctracker.com')
  with check (id = 'jbkl2' and (auth.jwt() ->> 'email') = 'jb@drsctracker.com');
create policy "jb can remove jbkl2 trade requests" on public.trade_requests
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'jb@drsctracker.com');
