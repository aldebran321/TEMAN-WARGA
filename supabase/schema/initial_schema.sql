-- TEMAN WARGA initial schema draft.
-- Review and test in a separate development project before production.
create extension if not exists pgcrypto;

create type public.region_level as enum ('province','regency','district','village');
create type public.content_status as enum ('draft','pending_review','published','rejected','archived');
create type public.admin_role as enum ('central_admin','regional_admin');

create table public.regions (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid references public.regions(id),
  name text not null,
  level public.region_level not null,
  code text unique,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.admin_memberships (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.admin_role not null,
  region_id uuid references public.regions(id),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  constraint regional_admin_requires_region check (role <> 'regional_admin' or region_id is not null),
  unique(user_id, role, region_id)
);

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  is_active boolean not null default true
);

create table public.content_items (
  id uuid primary key default gen_random_uuid(),
  region_id uuid not null references public.regions(id),
  category_id uuid references public.categories(id),
  title text not null,
  body text not null,
  source_name text not null,
  source_url text,
  verified_at timestamptz,
  status public.content_status not null default 'draft',
  created_by uuid references auth.users(id),
  reviewed_by uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.announcements (
  id uuid primary key default gen_random_uuid(),
  region_id uuid not null references public.regions(id),
  title text not null,
  body text not null,
  source_name text not null,
  source_url text,
  verified_at timestamptz,
  published_at timestamptz,
  status public.content_status not null default 'draft',
  created_at timestamptz not null default now()
);

create table public.emergency_contacts (
  id uuid primary key default gen_random_uuid(),
  region_id uuid references public.regions(id),
  name text not null,
  phone text not null,
  description text,
  source_name text not null,
  verified_at timestamptz,
  is_active boolean not null default true
);

create table public.public_facilities (
  id uuid primary key default gen_random_uuid(),
  region_id uuid not null references public.regions(id),
  name text not null,
  facility_type text not null,
  address text,
  phone text,
  latitude double precision,
  longitude double precision,
  source_name text not null,
  verified_at timestamptz,
  is_active boolean not null default true
);

create table public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid references auth.users(id),
  action text not null,
  table_name text not null,
  record_id uuid,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create schema if not exists private;

create or replace function private.is_admin_for_region(target_region uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.admin_memberships m
    where m.user_id = (select auth.uid())
      and m.is_active
      and (
        m.role = 'central_admin'
        or (m.role = 'regional_admin' and m.region_id = target_region)
      )
  );
$$;

revoke all on function private.is_admin_for_region(uuid) from public;
grant execute on function private.is_admin_for_region(uuid) to authenticated;

alter table public.regions enable row level security;
alter table public.admin_memberships enable row level security;
alter table public.categories enable row level security;
alter table public.content_items enable row level security;
alter table public.announcements enable row level security;
alter table public.emergency_contacts enable row level security;
alter table public.public_facilities enable row level security;
alter table public.audit_logs enable row level security;

create policy "Public can read active regions" on public.regions
for select to anon, authenticated using (is_active);

create policy "Admins can read memberships" on public.admin_memberships
for select to authenticated using (user_id = (select auth.uid()) or private.is_admin_for_region(region_id));

create policy "Public can read active categories" on public.categories
for select to anon, authenticated using (is_active);

create policy "Public can read published content" on public.content_items
for select to anon, authenticated using (status = 'published');

create policy "Admins can manage regional content" on public.content_items
for all to authenticated
using (private.is_admin_for_region(region_id))
with check (private.is_admin_for_region(region_id));

create policy "Public can read published announcements" on public.announcements
for select to anon, authenticated using (status = 'published');

create policy "Admins can manage announcements" on public.announcements
for all to authenticated
using (private.is_admin_for_region(region_id))
with check (private.is_admin_for_region(region_id));

create policy "Public can read active emergency contacts" on public.emergency_contacts
for select to anon, authenticated using (is_active);

create policy "Admins can manage emergency contacts" on public.emergency_contacts
for all to authenticated
using (region_id is not null and private.is_admin_for_region(region_id))
with check (region_id is not null and private.is_admin_for_region(region_id));

create policy "Public can read active facilities" on public.public_facilities
for select to anon, authenticated using (is_active);

create policy "Admins can manage facilities" on public.public_facilities
for all to authenticated
using (private.is_admin_for_region(region_id))
with check (private.is_admin_for_region(region_id));

create policy "Admins can read audit logs" on public.audit_logs
for select to authenticated using (private.is_admin_for_region(null));

-- Intentionally no client-side INSERT/UPDATE/DELETE policy for admin_memberships.
-- Provision and revoke admin memberships only through a trusted server-side workflow.
-- Further hardening, grants, indexes, storage policies, and policy tests are required.
