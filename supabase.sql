-- Ejecuta este script una vez en Supabase > SQL Editor.
-- La tabla mantiene el estado de la tienda en un único documento JSONB.
create table if not exists public.store_state (
  id integer primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.store_state enable row level security;
-- Sin políticas para anon/authenticated: solo el backend accede con service_role.
