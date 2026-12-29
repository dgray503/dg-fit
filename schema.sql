-- Apply once in YOUR Supabase SQL editor. No service-role key in browser.
-- Policy: signed-in adult account owns exactly its own household backup.
-- Store no photos in this table. Use parent authorization before storing youth records.
create table if not exists public.household_backups (
  owner_id uuid primary key references auth.users(id) on delete cascade,
  revision text not null check (length(revision) between 8 and 100),
  payload jsonb not null check (jsonb_typeof(payload) = 'object' and octet_length(payload::text) < 3000000),
  updated_at timestamptz not null default now()
);
alter table public.household_backups enable row level security;
revoke all on public.household_backups from anon;
grant select, insert, update, delete on public.household_backups to authenticated;
drop policy if exists household_read on public.household_backups;
create policy household_read on public.household_backups for select to authenticated using ((select auth.uid()) = owner_id);
drop policy if exists household_insert on public.household_backups;
create policy household_insert on public.household_backups for insert to authenticated with check ((select auth.uid()) = owner_id);
drop policy if exists household_update on public.household_backups;
create policy household_update on public.household_backups for update to authenticated using ((select auth.uid()) = owner_id) with check ((select auth.uid()) = owner_id);
drop policy if exists household_delete on public.household_backups;
create policy household_delete on public.household_backups for delete to authenticated using ((select auth.uid()) = owner_id);
create or replace function public.dgfit_updated_at() returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at=now(); return new; end;
$$;
drop trigger if exists dgfit_updated_at on public.household_backups;
create trigger dgfit_updated_at before update on public.household_backups for each row execute function public.dgfit_updated_at();
