-- AlarmEnemy Supabase Schema (Postgres + RLS)

-- 1. Users table (extends auth.users)
create table if not exists public.users (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  invite_code text unique not null,
  fcm_token text,
  is_pro boolean not null default false,
  wake_streak int not null default 0,
  snitch_count int not null default 0,
  created_at timestamptz not null default now()
);

alter table public.users enable row level security;

create policy "Users can read own and paired profiles"
  on public.users for select
  using (
    auth.uid() = id
    or exists (
      select 1 from public.friendships f
      where f.status = 'active'
        and ((f.user_a = auth.uid() and f.user_b = id)
          or (f.user_b = auth.uid() and f.user_a = id))
    )
  );

create policy "Users can update own profile"
  on public.users for update
  using (auth.uid() = id);

-- 2. Friendships (Enemies)
create table if not exists public.friendships (
  id uuid primary key default gen_random_uuid(),
  user_a uuid not null references public.users(id) on delete cascade,
  user_b uuid not null references public.users(id) on delete cascade,
  status text not null check (status in ('pending', 'active')) default 'active',
  created_at timestamptz not null default now(),
  constraint unique_enemy_pair unique (user_a, user_b),
  constraint no_self_enemy check (user_a <> user_b)
);

alter table public.friendships enable row level security;

create policy "Users can view own friendships"
  on public.friendships for select
  using (auth.uid() in (user_a, user_b));

create policy "Users can create friendships"
  on public.friendships for insert
  with check (auth.uid() in (user_a, user_b));

-- 3. Alarms
create table if not exists public.alarms (
  id uuid primary key default gen_random_uuid(),
  creator_id uuid not null references public.users(id) on delete cascade,
  target_id uuid not null references public.users(id) on delete cascade,
  trigger_at timestamptz not null,
  challenge_type text not null check (challenge_type in ('math', 'photo')) default 'math',
  photo_target text, -- e.g. 'toothbrush', 'sink', 'shoes'
  voice_taunt_path text,
  status text not null check (status in ('scheduled', 'ringing', 'dismissed', 'snitched')) default 'scheduled',
  dismissed_at timestamptz,
  created_at timestamptz not null default now()
);

create index if not exists idx_alarms_target_status_trigger
  on public.alarms (target_id, status, trigger_at);

alter table public.alarms enable row level security;

create policy "Users can view alarms they created or received"
  on public.alarms for select
  using (auth.uid() in (creator_id, target_id));

create policy "Creators can schedule alarms for active enemies"
  on public.alarms for insert
  with check (
    auth.uid() = creator_id
    and exists (
      select 1 from public.friendships f
      where f.status = 'active'
        and ((f.user_a = creator_id and f.user_b = target_id)
          or (f.user_b = creator_id and f.user_a = target_id))
    )
  );

create policy "Targets can update alarm status"
  on public.alarms for update
  using (auth.uid() = target_id);
