-- Shonna's Pinball Arcade: online leaderboard table.
-- Paste this whole file into Supabase > SQL Editor and press Run.

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null
    check (char_length(name) between 1 and 12)
    check (name ~ '^[A-Za-z0-9 ]+$')
    check (lower(replace(name, ' ', '')) !~ '(fuck|shit|bitch|cunt|nigg|faggot|whore|slut|pussy|nazi|hitler)'),
  score integer not null check (score between 1 and 5000000),
  table_key text not null check (table_key in ('space', 'cars', 'cows', 'agent', 'rock')),
  created_at timestamptz not null default now()
);

create index if not exists scores_table_score on public.scores (table_key, score desc);

-- Row level security: visitors may read scores and add new ones,
-- but nobody can change or delete scores from the website.
alter table public.scores enable row level security;

drop policy if exists "Anyone can read scores" on public.scores;
create policy "Anyone can read scores" on public.scores
  for select to anon using (true);

drop policy if exists "Anyone can add a score" on public.scores;
create policy "Anyone can add a score" on public.scores
  for insert to anon with check (true);

grant select, insert on public.scores to anon;
