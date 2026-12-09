-- Longlendar: una fila por usuario con todos sus datos.
create table if not exists public.vida (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  rev bigint not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.vida enable row level security;
drop policy if exists "solo el dueño" on public.vida;
create policy "solo el dueño" on public.vida for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.vida to authenticated;
