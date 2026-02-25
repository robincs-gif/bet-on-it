-- ============================================================
-- Bet On It — Supabase Database Schema
-- Run this in the Supabase SQL Editor after creating your project
-- ============================================================

-- 1. PROFILES
create table if not exists profiles (
  id uuid references auth.users on delete cascade primary key,
  username text unique not null,
  display_name text not null,
  nickname text,
  phone_number text,
  avatar_url text,
  wins int default 0,
  losses int default 0,
  created_at timestamptz default now()
);

alter table profiles enable row level security;

create policy "Public profiles are viewable by everyone"
  on profiles for select using (true);

create policy "Users can insert their own profile"
  on profiles for insert with check (auth.uid() = id);

create policy "Users can update their own profile"
  on profiles for update using (auth.uid() = id);

-- 2. FRIENDSHIPS
create table if not exists friendships (
  id uuid default gen_random_uuid() primary key,
  requester_id uuid references profiles(id) on delete cascade not null,
  recipient_id uuid references profiles(id) on delete cascade not null,
  status text default 'pending' check (status in ('pending', 'accepted', 'declined')),
  created_at timestamptz default now(),
  unique (requester_id, recipient_id)
);

alter table friendships enable row level security;

create policy "Users can view their own friendships"
  on friendships for select
  using (auth.uid() = requester_id or auth.uid() = recipient_id);

create policy "Users can create friend requests"
  on friendships for insert
  with check (auth.uid() = requester_id);

create policy "Recipients can update friendship status"
  on friendships for update
  using (auth.uid() = recipient_id);

-- 3. BETS
create table if not exists bets (
  id uuid default gen_random_uuid() primary key,
  creator_id uuid references profiles(id) on delete cascade not null,
  challenger_id uuid references profiles(id) on delete cascade not null,
  verifier_id uuid references profiles(id) on delete cascade not null,
  description text not null,
  amount_cents int not null check (amount_cents >= 500 and amount_cents <= 20000),
  deadline timestamptz not null,
  status text default 'pending_acceptance' check (status in (
    'pending_acceptance', 'active', 'proof_submitted', 'won', 'lost', 'cancelled', 'expired'
  )),
  created_at timestamptz default now(),
  accepted_at timestamptz,
  completed_at timestamptz
);

alter table bets enable row level security;

create policy "Users can view bets they are part of"
  on bets for select
  using (auth.uid() in (creator_id, challenger_id, verifier_id));

create policy "Users can create bets"
  on bets for insert
  with check (auth.uid() = creator_id);

create policy "Participants can update bets"
  on bets for update
  using (auth.uid() in (creator_id, challenger_id, verifier_id));

-- 4. PROOFS
create table if not exists proofs (
  id uuid default gen_random_uuid() primary key,
  bet_id uuid references bets(id) on delete cascade not null,
  submitter_id uuid references profiles(id) on delete cascade not null,
  media_url text not null,
  media_type text not null check (media_type in ('photo', 'video')),
  caption text,
  latitude double precision,
  longitude double precision,
  submitted_at timestamptz default now()
);

alter table proofs enable row level security;

create policy "Bet participants can view proofs"
  on proofs for select
  using (
    exists (
      select 1 from bets
      where bets.id = proofs.bet_id
      and auth.uid() in (bets.creator_id, bets.challenger_id, bets.verifier_id)
    )
  );

create policy "Bet participants can submit proofs"
  on proofs for insert
  with check (auth.uid() = submitter_id);

-- 5. SETTLEMENTS
create table if not exists settlements (
  id uuid default gen_random_uuid() primary key,
  bet_id uuid references bets(id) on delete cascade not null,
  payer_id uuid references profiles(id) on delete cascade not null,
  payee_id uuid references profiles(id) on delete cascade not null,
  amount_cents int not null,
  payment_method text check (payment_method in ('venmo', 'zelle', 'cashapp', 'other')),
  payer_confirmed boolean default false,
  payee_confirmed boolean default false,
  settled_at timestamptz
);

alter table settlements enable row level security;

create policy "Settlement participants can view"
  on settlements for select
  using (auth.uid() in (payer_id, payee_id));

create policy "Settlement participants can insert"
  on settlements for insert
  with check (auth.uid() in (payer_id, payee_id));

create policy "Settlement participants can update"
  on settlements for update
  using (auth.uid() in (payer_id, payee_id));

-- 6. TRIGGERS — auto-update profile wins/losses
create or replace function update_profile_stats()
returns trigger as $$
begin
  if NEW.status = 'won' and (OLD.status is null or OLD.status != 'won') then
    update profiles set wins = wins + 1 where id = NEW.challenger_id;
    update profiles set losses = losses + 1 where id = NEW.creator_id;
  end if;
  if NEW.status = 'lost' and (OLD.status is null or OLD.status != 'lost') then
    update profiles set losses = losses + 1 where id = NEW.challenger_id;
    update profiles set wins = wins + 1 where id = NEW.creator_id;
  end if;
  return NEW;
end;
$$ language plpgsql security definer;

create trigger on_bet_status_change
  after update of status on bets
  for each row
  execute function update_profile_stats();

-- 7. STORAGE BUCKETS (run these separately if needed)
-- In Supabase dashboard: Storage > New Bucket
-- Bucket: proof-media (public)
-- Bucket: avatars (public)

-- Storage policies for proof-media
-- Allow authenticated users to upload
-- Allow public read

-- Storage policies for avatars
-- Allow authenticated users to upload their own avatar
-- Allow public read
