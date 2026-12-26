-- Run once in Supabase → SQL Editor. Hall of Fame table; each (anonymous) user may write only their own row.
create table if not exists public.leaderboard (
  id text primary key,
  n  text not null check (char_length(n) between 1 and 14),
  ai int  not null default 0 check (ai between 0 and 6),
  ac int  not null default 0 check (ac between 0 and 7),
  e  int  not null check (e between 100 and 3500),
  l  int  not null default 1 check (l between 1 and 999),
  w  int  not null default 0 check (w >= 0),
  lo int  not null default 0 check (lo >= 0),
  d  int  not null default 0 check (d >= 0),
  t  timestamptz not null default now()
);
alter table public.leaderboard enable row level security;
create policy "leaderboard readable by everyone" on public.leaderboard for select using (true);
create policy "insert own row" on public.leaderboard for insert to authenticated with check (id = auth.uid()::text);
create policy "update own row" on public.leaderboard for update to authenticated using (id = auth.uid()::text) with check (id = auth.uid()::text);
create index if not exists leaderboard_e_idx on public.leaderboard (e desc);
