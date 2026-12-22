-- AS Fit : vélos, mesures de position et réglages (une ligne par compte). Les vidéos ne sont jamais envoyées. L'XP des séances passe par as_events (app « ride »).
create table if not exists public.as_fit_profils (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.as_fit_profils enable row level security;
drop policy if exists "mon profil fit" on public.as_fit_profils;
create policy "mon profil fit" on public.as_fit_profils for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.as_fit_profils to authenticated;
