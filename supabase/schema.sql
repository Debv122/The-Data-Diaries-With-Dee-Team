-- DataDiarieswithDee / Emberlern Learning Hub — Supabase Schema & Google OAuth Setup
-- Run this SQL in your Supabase Dashboard -> SQL Editor.
--
-- ============================================================================
-- 1. GOOGLE OAUTH SETUP (Supabase Dashboard -> Authentication -> Providers -> Google)
-- ============================================================================
-- 1) In Google Cloud Console (https://console.cloud.google.com/apis/credentials):
--    - Create an OAuth 2.0 Client ID (Web application).
--    - Add Authorized JavaScript origins:
--        https://datadiarieswithdee.vercel.app
--        https://www.thedatadiarieswithdee.com
--        http://localhost:8000
--    - Add Authorized redirect URI:
--        https://<YOUR-SUPABASE-PROJECT-REF>.supabase.co/auth/v1/callback
--        (e.g. https://agudnmzrbvrqtpsxcugl.supabase.co/auth/v1/callback)
-- 2) Copy the Client ID and Client Secret into Supabase Dashboard:
--    Authentication -> Providers -> Google -> Enable -> Paste Client ID & Secret.
-- 3) In Supabase Dashboard -> Authentication -> URL Configuration:
--    - Site URL: https://datadiarieswithdee.vercel.app (or https://www.thedatadiarieswithdee.com)
--    - Redirect URLs:
--        https://datadiarieswithdee.vercel.app/**
--        https://www.thedatadiarieswithdee.com/**
--        http://localhost:8000/**
--
-- ============================================================================
-- 2. LEARNER PROGRESS TABLE
-- ============================================================================
create table if not exists public.progress (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  course text not null,
  unit text not null,
  completed_at timestamptz not null default now(),
  unique (user_id, course, unit)
);

alter table public.progress enable row level security;

drop policy if exists "Users can view own progress" on public.progress;
create policy "Users can view own progress"
  on public.progress for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own progress" on public.progress;
create policy "Users can insert own progress"
  on public.progress for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own progress" on public.progress;
create policy "Users can update own progress"
  on public.progress for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete own progress" on public.progress;
create policy "Users can delete own progress"
  on public.progress for delete
  using (auth.uid() = user_id);

-- ============================================================================
-- 3. DRILL & CAPSTONE SUBMISSIONS TABLE
-- ============================================================================
create table if not exists public.submissions (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  course text not null,
  unit text not null,
  content text not null,
  updated_at timestamptz not null default now(),
  unique (user_id, course, unit)
);

alter table public.submissions enable row level security;

drop policy if exists "Users can view own submissions" on public.submissions;
create policy "Users can view own submissions"
  on public.submissions for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own submissions" on public.submissions;
create policy "Users can insert own submissions"
  on public.submissions for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own submissions" on public.submissions;
create policy "Users can update own submissions"
  on public.submissions for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete own submissions" on public.submissions;
create policy "Users can delete own submissions"
  on public.submissions for delete
  using (auth.uid() = user_id);
