-- ─────────────────────────────────────────────────────────────
--  Run this once in Supabase → SQL Editor → New query → Run.
--  It creates the two tables the site uses and lets anyone with
--  the site's anon key read and write them (no login needed),
--  like a shared sign-up sheet.
-- ─────────────────────────────────────────────────────────────

create table if not exists public.visits (
  id         text primary key,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz default now()
);

create table if not exists public.bookings (
  id         bigint generated always as identity primary key,
  slot       text not null,              -- speaker id + "__" + block id
  name       text,
  topic      text,
  web        text,
  students   boolean default false,
  owner      text,                       -- random per-browser id, for self-cancel
  created_at timestamptz default now()
);

create index if not exists bookings_slot_idx on public.bookings (slot);

alter table public.visits   enable row level security;
alter table public.bookings enable row level security;

-- Open read + write (no accounts). Anyone with the anon key can edit,
-- so treat it like a shared Google Sheet. The site's "Host mode" passcode
-- is a convenience gate in the page, not a security boundary.
drop policy if exists "visits read"    on public.visits;
drop policy if exists "visits write"   on public.visits;
drop policy if exists "bookings read"  on public.bookings;
drop policy if exists "bookings write" on public.bookings;
create policy "visits read"    on public.visits   for select using (true);
create policy "visits write"   on public.visits   for all    using (true) with check (true);
create policy "bookings read"  on public.bookings for select using (true);
create policy "bookings write" on public.bookings for all    using (true) with check (true);
