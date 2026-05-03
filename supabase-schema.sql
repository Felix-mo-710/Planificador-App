-- ══════════════════════════════════════
-- TASKMIND — Schema para Supabase
-- Ejecuta esto en: Supabase → SQL Editor
-- ══════════════════════════════════════

-- TABLA: tasks
create table if not exists public.tasks (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  name text not null,
  cat text default 'trabajo',
  prio text default 'media',
  due_date date,
  duration text default '1 hora',
  notes text default '',
  done boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- TABLA: plans (bloques del plan diario)
create table if not exists public.plans (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  day_key text not null,        -- formato: "2026-3-26"
  time_range text default '—',  -- formato: "09:00–10:30"
  name text not null,
  cat text default 'trabajo',
  position integer default 0,
  created_at timestamptz default now()
);

-- ÍNDICES
create index if not exists tasks_user_id_idx on public.tasks(user_id);
create index if not exists plans_user_day_idx on public.plans(user_id, day_key);

-- ROW LEVEL SECURITY (cada usuario solo ve sus datos)
alter table public.tasks enable row level security;
alter table public.plans enable row level security;

-- POLÍTICAS tasks
create policy "Users can view own tasks"
  on public.tasks for select
  using (auth.uid() = user_id);

create policy "Users can insert own tasks"
  on public.tasks for insert
  with check (auth.uid() = user_id);

create policy "Users can update own tasks"
  on public.tasks for update
  using (auth.uid() = user_id);

create policy "Users can delete own tasks"
  on public.tasks for delete
  using (auth.uid() = user_id);

-- POLÍTICAS plans
create policy "Users can view own plans"
  on public.plans for select
  using (auth.uid() = user_id);

create policy "Users can insert own plans"
  on public.plans for insert
  with check (auth.uid() = user_id);

create policy "Users can update own plans"
  on public.plans for update
  using (auth.uid() = user_id);

create policy "Users can delete own plans"
  on public.plans for delete
  using (auth.uid() = user_id);

-- AUTO-UPDATE updated_at en tasks
create or replace function public.handle_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger tasks_updated_at
  before update on public.tasks
  for each row execute function public.handle_updated_at();
