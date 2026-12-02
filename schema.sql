-- anima. Run once in the SAME Supabase project as wish: Supabase > SQL Editor.
-- Everything here uses its own anima_ tables, so it never mixes with wish's garden_ tables.

-- Songs: Spotify links with an optional little note. They show up right away.
create table if not exists public.anima_songs(
  id uuid primary key default gen_random_uuid(),
  url text not null check (char_length(url) <= 300 and url ~ '^https://open\.spotify\.com/'),
  note text check (char_length(note) <= 200),
  name text check (char_length(name) <= 40),
  created_at timestamptz not null default now());
alter table public.anima_songs enable row level security;
drop policy if exists "Anyone can read anima songs" on public.anima_songs;
create policy "Anyone can read anima songs" on public.anima_songs for select to anon using (true);
drop policy if exists "Anyone can add anima songs" on public.anima_songs;
create policy "Anyone can add anima songs" on public.anima_songs for insert to anon with check (true);
drop policy if exists "Admins manage anima songs" on public.anima_songs;
create policy "Admins manage anima songs" on public.anima_songs for all to authenticated using (true) with check (true);
grant select, insert on public.anima_songs to anon;
grant all on public.anima_songs to authenticated;

-- Notifications for "thinking of you". No policies on purpose: only the anima-ping function (service role) touches these.
create table if not exists public.anima_push(endpoint text primary key, sub jsonb not null, created_at timestamptz not null default now());
create table if not exists public.anima_pings(id uuid primary key default gen_random_uuid(), name text, created_at timestamptz not null default now());
alter table public.anima_push enable row level security;
alter table public.anima_pings enable row level security;
