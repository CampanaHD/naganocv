-- NAGANO HTML EDITION — schema Supabase
-- Execute este script uma única vez no SQL Editor do projeto Supabase.
-- Frontend estático usa somente a chave anon/publishable. Nunca coloque service_role no navegador.

create extension if not exists pgcrypto;

create table if not exists public.nagano_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  role text not null default 'OWNER' check (role in ('OWNER','ADMIN','SALES','DESIGN','PRODUCTION','FINANCE','STOCK','READONLY')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.nagano_records (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  record_type text not null check (record_type in (
    'quotation','customer','workorder','production_task','stock_item','supplier','purchase','payable','financial_record','receipt','material','service','finish'
  )),
  title text not null default '',
  payload jsonb not null default '{}'::jsonb check (jsonb_typeof(payload) = 'object'),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists nagano_records_owner_type_idx on public.nagano_records(owner_id, record_type);
create index if not exists nagano_records_owner_updated_idx on public.nagano_records(owner_id, updated_at desc);
create index if not exists nagano_records_payload_gin_idx on public.nagano_records using gin(payload);

create or replace function public.nagano_set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end;
$$;

drop trigger if exists nagano_records_updated_at on public.nagano_records;
create trigger nagano_records_updated_at before update on public.nagano_records
for each row execute function public.nagano_set_updated_at();
drop trigger if exists nagano_profiles_updated_at on public.nagano_profiles;
create trigger nagano_profiles_updated_at before update on public.nagano_profiles
for each row execute function public.nagano_set_updated_at();

create or replace function public.nagano_handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.nagano_profiles (id, full_name)
  values (new.id, coalesce(new.raw_user_meta_data->>'name', new.raw_user_meta_data->>'full_name', split_part(new.email,'@',1)))
  on conflict (id) do nothing;
  return new;
end;
$$;
drop trigger if exists nagano_auth_user_created on auth.users;
create trigger nagano_auth_user_created after insert on auth.users
for each row execute function public.nagano_handle_new_user();

alter table public.nagano_profiles enable row level security;
alter table public.nagano_records enable row level security;

drop policy if exists "Nagano profile select own" on public.nagano_profiles;
create policy "Nagano profile select own" on public.nagano_profiles for select to authenticated using (id = auth.uid());
drop policy if exists "Nagano profile insert own" on public.nagano_profiles;
create policy "Nagano profile insert own" on public.nagano_profiles for insert to authenticated with check (id = auth.uid());
drop policy if exists "Nagano profile update own" on public.nagano_profiles;
create policy "Nagano profile update own" on public.nagano_profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

drop policy if exists "Nagano records select own" on public.nagano_records;
create policy "Nagano records select own" on public.nagano_records for select to authenticated using (owner_id = auth.uid());
drop policy if exists "Nagano records insert own" on public.nagano_records;
create policy "Nagano records insert own" on public.nagano_records for insert to authenticated with check (owner_id = auth.uid());
drop policy if exists "Nagano records update own" on public.nagano_records;
create policy "Nagano records update own" on public.nagano_records for update to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());
drop policy if exists "Nagano records delete own" on public.nagano_records;
create policy "Nagano records delete own" on public.nagano_records for delete to authenticated using (owner_id = auth.uid());

-- Restrict table access to authenticated clients. RLS remains the ownership boundary.
revoke all on public.nagano_profiles from anon;
revoke all on public.nagano_records from anon;
grant select, insert, update on public.nagano_profiles to authenticated;
grant select, insert, update, delete on public.nagano_records to authenticated;
