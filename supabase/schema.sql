-- Foundation for secure, per-user planner storage.
create table if not exists public.planner_entries (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 entry_type text not null,
 entry_date date,
 title text,
 content jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.planner_entries enable row level security;
create policy "Read own entries" on public.planner_entries for select using (auth.uid() = user_id);
create policy "Insert own entries" on public.planner_entries for insert with check (auth.uid() = user_id);
create policy "Update own entries" on public.planner_entries for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Delete own entries" on public.planner_entries for delete using (auth.uid() = user_id);
