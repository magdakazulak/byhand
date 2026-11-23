-- Just My Type: accounts, saved handwriting photos and saved fonts.
-- Run once in the Supabase dashboard: SQL Editor → New query → paste → Run.
-- Every row and file belongs to one user, and Row Level Security lets each user see only their own.

-- Saved photos of handwriting
create table if not exists public.photos (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  name        text not null default 'Handwriting',
  path        text not null,           -- full-size JPEG in the "handwriting" bucket
  thumb_path  text not null,           -- small JPEG for the library grid
  width       int,
  height      int,
  created_at  timestamptz not null default now()
);

-- Saved fonts
create table if not exists public.fonts (
  id           uuid primary key default gen_random_uuid(),
  user_id      uuid not null default auth.uid() references auth.users (id) on delete cascade,
  family       text not null,
  path         text not null,          -- .ttf in the "handwriting" bucket
  glyph_count  int,
  created_at   timestamptz not null default now()
);

create index if not exists photos_user_created on public.photos (user_id, created_at desc);
create index if not exists fonts_user_created  on public.fonts  (user_id, created_at desc);

-- Signed-in users may use the tables (the policies below still limit them to their own rows).
-- Newer Supabase projects don't grant this automatically. Signed-out visitors get nothing.
grant select, insert, delete on public.photos to authenticated;
grant select, insert, delete on public.fonts  to authenticated;

alter table public.photos enable row level security;
alter table public.fonts  enable row level security;

drop policy if exists "own photos" on public.photos;
create policy "own photos" on public.photos
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own fonts" on public.fonts;
create policy "own fonts" on public.fonts
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Private file bucket. Files live under <user id>/photos/… and <user id>/fonts/…
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('handwriting', 'handwriting', false, 15728640, array['image/jpeg', 'font/ttf'])
on conflict (id) do update set public = false, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "own files: read"   on storage.objects;
drop policy if exists "own files: add"    on storage.objects;
drop policy if exists "own files: delete" on storage.objects;

create policy "own files: read" on storage.objects
  for select to authenticated
  using (bucket_id = 'handwriting' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "own files: add" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'handwriting' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "own files: delete" on storage.objects
  for delete to authenticated
  using (bucket_id = 'handwriting' and (storage.foldername(name))[1] = auth.uid()::text);
