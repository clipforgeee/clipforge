create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text,
 plan text not null default 'starter' check (plan in ('starter','pro','premium')),
 videos_used integer not null default 0,
 stripe_customer_id text,
 stripe_subscription_id text,
 subscription_status text not null default 'inactive',
 created_at timestamptz not null default now()
);
create table if not exists public.video_jobs (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 file_name text not null,
 storage_path text not null,
 status text not null default 'uploaded',
 render_id text,
 output_url text,
 created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.video_jobs enable row level security;
create policy "Users can view own profile" on public.profiles for select using (auth.uid()=id);
create policy "Users can update own profile" on public.profiles for update using (auth.uid()=id) with check (auth.uid()=id);
create policy "Users can view own video jobs" on public.video_jobs for select using (auth.uid()=user_id);
create policy "Users can create own video jobs" on public.video_jobs for insert with check (auth.uid()=user_id);
create or replace function public.create_profile_for_new_user() returns trigger language plpgsql security definer set search_path='' as $$ begin insert into public.profiles(id,full_name) values(new.id,new.raw_user_meta_data->>'full_name'); return new; end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.create_profile_for_new_user();
-- In Supabase Storage create a PRIVATE bucket called barber-videos.
-- Add SELECT and INSERT policies restricting each object to the folder named with auth.uid().
