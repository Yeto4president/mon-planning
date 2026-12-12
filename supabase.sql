-- À exécuter une fois dans Supabase : SQL Editor > New query > coller > Run
create table if not exists public.items (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.items enable row level security;
drop policy if exists "lecture perso" on public.items;
drop policy if exists "ajout perso" on public.items;
drop policy if exists "modif perso" on public.items;
drop policy if exists "suppression perso" on public.items;
create policy "lecture perso" on public.items for select using (auth.uid() = user_id);
create policy "ajout perso" on public.items for insert with check (auth.uid() = user_id);
create policy "modif perso" on public.items for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "suppression perso" on public.items for delete using (auth.uid() = user_id);
-- Synchro en direct entre PC et iPhone
alter publication supabase_realtime add table public.items;
