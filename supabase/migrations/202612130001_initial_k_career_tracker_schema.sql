create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text,
 target_role text not null default 'Artist Relations / Concert Operations',
 target_country text not null default 'South Korea',
 target_year integer,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.tracker_items (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 section text not null check (section in ('opportunity','application','skill','portfolio','scholarship','news','milestone')),
 title text not null,
 organization text,
 status text,
 due_date date,
 url text,
 notes text,
 data jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index if not exists tracker_items_user_section_idx on public.tracker_items(user_id,section);
create index if not exists tracker_items_user_due_date_idx on public.tracker_items(user_id,due_date);
alter table public.profiles enable row level security;
alter table public.tracker_items enable row level security;
create policy "Users manage own profile" on public.profiles for all to authenticated using ((select auth.uid())=id) with check ((select auth.uid())=id);
create policy "Users manage own tracker items" on public.tracker_items for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
grant select,insert,update,delete on public.profiles to authenticated;
grant select,insert,update,delete on public.tracker_items to authenticated;
