-- Fidely V0.15 — base de test partagée
-- À exécuter dans Supabase > SQL Editor > New query.
-- IMPORTANT : politiques volontairement ouvertes pour un prototype SANS vraies données clients.
create table if not exists public.fidely_state (
  id text primary key,
  merchant text not null default 'Café Mistral',
  threshold integer not null default 10,
  clients jsonb not null default '[]'::jsonb,
  history jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.fidely_state enable row level security;
drop policy if exists "fidely demo read" on public.fidely_state;
drop policy if exists "fidely demo insert" on public.fidely_state;
drop policy if exists "fidely demo update" on public.fidely_state;
create policy "fidely demo read" on public.fidely_state for select to anon using (true);
create policy "fidely demo insert" on public.fidely_state for insert to anon with check (true);
create policy "fidely demo update" on public.fidely_state for update to anon using (true) with check (true);
create or replace function public.fidely_touch_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end;
$$;
drop trigger if exists fidely_touch_updated_at on public.fidely_state;
create trigger fidely_touch_updated_at before update on public.fidely_state
for each row execute function public.fidely_touch_updated_at();
grant select, insert, update on public.fidely_state to anon;
