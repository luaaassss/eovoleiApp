-- Locais de jogo marcados no mapa (E o vôlei?)
create table if not exists public.locais (
  id uuid primary key default gen_random_uuid(),
  nome text not null check (char_length(nome) between 1 and 40),
  tipo text not null check (tipo in ('quadra','areia')),
  lat double precision not null check (lat between -90 and 90),
  lng double precision not null check (lng between -180 and 180),
  user_id uuid references auth.users(id) on delete set null default auth.uid(),
  criado_em timestamptz not null default now()
);

create index if not exists locais_geo_idx on public.locais (lat, lng);

alter table public.locais enable row level security;

-- Qualquer pessoa pode ver os locais.
create policy "locais_select_publico" on public.locais
  for select using (true);

-- Só usuários autenticados criam, e apenas em seu nome.
create policy "locais_insert_autenticado" on public.locais
  for insert to authenticated with check (user_id = auth.uid());

-- Só o dono remove ou edita.
create policy "locais_update_dono" on public.locais
  for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "locais_delete_dono" on public.locais
  for delete to authenticated using (user_id = auth.uid());
