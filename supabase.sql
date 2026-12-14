-- Pega TODO esto en Supabase → SQL Editor → Run.
-- Si ya habías ejecutado la versión anterior, vuelve a ejecutarlo completo: no borra nada.

-- Módulos (texto de la ficha, usado por el tutor)
create table if not exists public.modules (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.modules enable row level security;
drop policy if exists "todos pueden ver y editar" on public.modules;
create policy "todos pueden ver y editar" on public.modules for all using (true) with check (true);
grant select, insert, update, delete on public.modules to anon;

-- Documentos originales (PDF / Word) que se ven en pantalla
create table if not exists public.files (
  id text primary key,
  name text not null,
  mime text not null,
  data text not null,
  created_at timestamptz not null default now()
);
alter table public.files enable row level security;
drop policy if exists "todos pueden ver y editar archivos" on public.files;
create policy "todos pueden ver y editar archivos" on public.files for all using (true) with check (true);
grant select, insert, update, delete on public.files to anon;
