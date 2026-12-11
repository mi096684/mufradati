-- مفرداتي (Mufradati) — run once in Supabase → SQL Editor → New query → Run
create table if not exists public.word_progress (
  word_id     text primary key,          -- the word's key from index.html (normalised Arabic)
  status      text not null default 'new' check (status in ('new','learning','known')),
  difficult   boolean not null default false,
  seen        int  not null default 0,
  first_seen  date,                      -- first day the word was swiped
  known_on    date,                      -- day it was first swiped right ("learned"); drives the daily chart
  rev         text not null default 'new' check (rev in ('new','learning','known')),  -- English → Arabic direction
  rev_on      date,
  box         int not null default 0,   -- spaced-review step: 1 day, 3, 7, 21, 60
  due         date,                     -- next review day
  updated_at  timestamptz not null default now()
);
-- If the table already exists from an earlier version:
alter table public.word_progress add column if not exists rev text not null default 'new';
alter table public.word_progress add column if not exists rev_on date;
alter table public.word_progress add column if not exists box int not null default 0;
alter table public.word_progress add column if not exists due date;

alter table public.word_progress enable row level security;
-- Single-user app with no login: the publishable key may read and write this one table.
create policy "app read"   on public.word_progress for select to anon using (true);
create policy "app insert" on public.word_progress for insert to anon with check (true);
create policy "app update" on public.word_progress for update to anon using (true) with check (true);
