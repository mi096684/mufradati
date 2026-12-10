-- مفرداتي (Mufradati) — run once in Supabase → SQL Editor → New query → Run
create table if not exists public.word_progress (
  word_id     text primary key,          -- the word's key from index.html (normalised Arabic)
  status      text not null default 'new' check (status in ('new','learning','known')),
  difficult   boolean not null default false,
  seen        int  not null default 0,
  first_seen  date,                      -- first day the word was swiped
  known_on    date,                      -- day it was first swiped right ("learned"); drives the daily chart
  updated_at  timestamptz not null default now()
);
alter table public.word_progress enable row level security;
-- Single-user app with no login: the publishable key may read and write this one table.
create policy "app read"   on public.word_progress for select to anon using (true);
create policy "app insert" on public.word_progress for insert to anon with check (true);
create policy "app update" on public.word_progress for update to anon using (true) with check (true);
