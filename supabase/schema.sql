-- Barnes Cricket Club Committee Task Hub
-- Run this once in your Supabase project's SQL Editor before first deploy.

create table if not exists tasks (
  id text primary key,
  title text not null,
  section text not null,
  status text not null default 'todo',
  owners text default '',
  date_added timestamptz not null default now(),
  due_date date,
  notes text default '',
  links jsonb not null default '[]'::jsonb,
  completed_date timestamptz,
  archived boolean not null default false,
  history jsonb not null default '[]'::jsonb,
  updated_at timestamptz default now()
);

-- Row Level Security must be enabled, then explicitly opened up, so this
-- works as a no-login shared board. The anon key is meant to be embedded
-- in a public site like this one - it is safe as long as these policies
-- only allow what you actually want the public to do (here: read, add,
-- and edit tasks, but never delete rows outright - the app archives
-- instead of deleting, matching the original brief's data-safety rule).
alter table tasks enable row level security;

create policy "public can read tasks"
  on tasks for select
  using (true);

create policy "public can insert tasks"
  on tasks for insert
  with check (true);

create policy "public can update tasks"
  on tasks for update
  using (true);

-- No delete policy is created on purpose. Tasks are archived (archived = true),
-- never deleted, so committee history is never lost from the database.
