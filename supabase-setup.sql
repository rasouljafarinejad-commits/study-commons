-- The Study Commons: class leaderboards + answers sent to the teacher
-- Paste this whole file into Supabase > SQL Editor > New query, then press Run.

create table if not exists scores (
  id bigint generated always as identity primary key,
  game text not null check (char_length(game) <= 20),
  score int not null check (score between 0 and 100000),
  name text not null check (char_length(name) between 1 and 16),
  class text not null check (class in ('11E','11F','12E','12F','Other')),
  created_at timestamptz not null default now()
);
create table if not exists answers (
  id bigint generated always as identity primary key,
  chat text, task text,
  text text not null check (char_length(text) <= 2000),
  name text not null check (char_length(name) between 1 and 16),
  class text not null check (class in ('11E','11F','12E','12F','Other')),
  created_at timestamptz not null default now()
);
alter table scores enable row level security;
alter table answers enable row level security;
-- Anyone using the app may add a score and read the leaderboards
create policy "add score" on scores for insert to anon with check (true);
create policy "read scores" on scores for select to anon using (true);
-- Students may SEND answers, but nobody can read them through the app.
-- You read them in Supabase > Table Editor > answers.
create policy "send answer" on answers for insert to anon with check (true);
-- Table permissions for the app's public key (the rules above still apply)
grant usage on schema public to anon;
grant select, insert on public.scores to anon;
grant insert on public.answers to anon;
