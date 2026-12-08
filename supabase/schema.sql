-- SheetPilot starter schema for Supabase.
-- Review and test in a NEW project before applying. Never expose service_role keys in the browser.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  display_name text
);

create table if not exists public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  provider text not null,
  provider_customer_id text,
  provider_subscription_id text unique,
  status text not null default 'inactive'
    check (status in ('inactive','trialing','active','past_due','canceled','unpaid')),
  plan_key text not null default 'free'
    check (plan_key in ('free','pro','business')),
  current_period_end timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.usage_monthly (
  user_id uuid not null references auth.users(id) on delete cascade,
  month_start date not null,
  files_checked integer not null default 0 check (files_checked >= 0),
  updated_at timestamptz not null default now(),
  primary key (user_id, month_start)
);

alter table public.profiles enable row level security;
alter table public.subscriptions enable row level security;
alter table public.usage_monthly enable row level security;

create policy "Users can view own profile"
on public.profiles for select to authenticated
using (auth.uid() = id);

create policy "Users can update own profile"
on public.profiles for update to authenticated
using (auth.uid() = id) with check (auth.uid() = id);

create policy "Users can view own subscription"
on public.subscriptions for select to authenticated
using (auth.uid() = user_id);

create policy "Users can view own usage"
on public.usage_monthly for select to authenticated
using (auth.uid() = user_id);

-- No client insert/update policies are intentionally provided for subscriptions or usage.
-- These must be written by trusted server-side code after validating auth and payment webhooks.
-- Add an auth.users trigger to create profiles only after testing your chosen auth flow.
