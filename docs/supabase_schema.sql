-- EatWise V2.1 Supabase schema.
-- Run this in the Supabase SQL editor before enabling cloud sync in the app.
-- Anonymous auth must be enabled in Supabase Auth for account-free cloud rooms.

create table if not exists restaurants (
  id text primary key,
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  category text not null,
  average_price integer,
  address text,
  latitude double precision,
  longitude double precision,
  tags_json text not null default '[]',
  supported_modes_json text not null default '[]',
  source text,
  source_poi_id text,
  source_updated_at timestamptz,
  external_rating double precision,
  opening_hours_json text,
  phone text,
  image_url text,
  raw_json text,
  meituan_shop_id text,
  meituan_deep_link text,
  meituan_web_url text,
  meituan_verified_at timestamptz,
  platform_status text not null default 'unknown',
  is_blocked boolean not null default false,
  is_low_priority boolean not null default false,
  synced_at timestamptz,
  deleted_at timestamptz,
  created_at timestamptz not null,
  updated_at timestamptz not null
);

create unique index if not exists restaurants_source_poi_unique
  on restaurants(source, source_poi_id)
  where source is not null and source_poi_id is not null;

create unique index if not exists restaurants_meituan_shop_unique
  on restaurants(meituan_shop_id)
  where meituan_shop_id is not null;

create table if not exists food_items (
  id text primary key,
  owner_id uuid not null references auth.users(id) on delete cascade,
  restaurant_id text references restaurants(id) on delete set null,
  name text not null,
  price integer not null,
  tags_json text not null default '[]',
  restriction_tags_json text not null default '[]',
  average_rating double precision not null default 3.5,
  is_blocked boolean not null default false,
  is_low_priority boolean not null default false,
  image_url text,
  synced_at timestamptz,
  deleted_at timestamptz,
  created_at timestamptz not null,
  updated_at timestamptz not null
);

create table if not exists meal_records (
  id text primary key,
  owner_id uuid not null references auth.users(id) on delete cascade,
  restaurant_id text references restaurants(id) on delete set null,
  food_item_id text references food_items(id) on delete set null,
  title text not null,
  meal_time timestamptz not null,
  meal_type text not null,
  actual_cost integer,
  rating double precision,
  mood text,
  weather text,
  note text,
  regret boolean not null default false,
  willing_again boolean not null default true,
  price_feeling text,
  taste_feeling text,
  synced_at timestamptz,
  deleted_at timestamptz,
  created_at timestamptz not null,
  updated_at timestamptz not null
);

create table if not exists vote_rooms (
  id uuid primary key default gen_random_uuid(),
  creator_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  status text not null default 'open',
  room_code text unique not null,
  budget integer,
  max_distance_km double precision,
  candidate_count integer,
  allow_new_candidates boolean not null default false,
  created_at timestamptz not null default now(),
  expires_at timestamptz,
  ended_at timestamptz
);

create table if not exists vote_room_members (
  room_id uuid not null references vote_rooms(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  display_name text not null default '匿名成员',
  joined_at timestamptz not null default now(),
  primary key (room_id, user_id)
);

create table if not exists vote_options (
  id uuid primary key default gen_random_uuid(),
  room_id uuid not null references vote_rooms(id) on delete cascade,
  target_type text not null,
  target_id text not null,
  title text not null,
  price integer,
  distance_km double precision
);

create table if not exists vote_records (
  id uuid primary key default gen_random_uuid(),
  room_id uuid not null references vote_rooms(id) on delete cascade,
  option_id uuid not null references vote_options(id) on delete cascade,
  voter_user_id uuid references auth.users(id) on delete set null,
  voter_name text not null,
  score double precision not null,
  is_rejected boolean not null default false,
  created_at timestamptz not null default now()
);

create or replace function join_vote_room_by_code(p_room_code text, p_display_name text default '匿名成员')
returns table(room_id uuid)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_room_id uuid;
begin
  select id into v_room_id
  from vote_rooms
  where room_code = upper(trim(p_room_code))
    and status = 'open'
    and ended_at is null
    and (expires_at is null or expires_at > now());

  if v_room_id is null then
    return;
  end if;

  insert into vote_room_members(room_id, user_id, display_name)
  values (v_room_id, auth.uid(), coalesce(nullif(trim(p_display_name), ''), '匿名成员'))
  on conflict (room_id, user_id) do update
    set display_name = excluded.display_name;

  return query select v_room_id;
end;
$$;

alter table restaurants enable row level security;
alter table food_items enable row level security;
alter table meal_records enable row level security;
alter table vote_rooms enable row level security;
alter table vote_room_members enable row level security;
alter table vote_options enable row level security;
alter table vote_records enable row level security;

drop policy if exists restaurants_owner_all on restaurants;
create policy restaurants_owner_all on restaurants
  for all using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

drop policy if exists food_items_owner_all on food_items;
create policy food_items_owner_all on food_items
  for all using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

drop policy if exists meal_records_owner_all on meal_records;
create policy meal_records_owner_all on meal_records
  for all using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

drop policy if exists vote_rooms_member_read on vote_rooms;
create policy vote_rooms_member_read on vote_rooms
  for select using (
    creator_id = auth.uid()
    or exists (
      select 1 from vote_room_members m
      where m.room_id = vote_rooms.id and m.user_id = auth.uid()
    )
  );

drop policy if exists vote_rooms_creator_insert on vote_rooms;
create policy vote_rooms_creator_insert on vote_rooms
  for insert with check (creator_id = auth.uid());

drop policy if exists vote_rooms_creator_update on vote_rooms;
create policy vote_rooms_creator_update on vote_rooms
  for update using (creator_id = auth.uid())
  with check (creator_id = auth.uid());

create or replace function end_vote_room(p_room_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  update vote_rooms
  set status = 'closed', ended_at = now()
  where id = p_room_id and creator_id = auth.uid();
end;
$$;

drop policy if exists vote_members_self_read on vote_room_members;
create policy vote_members_self_read on vote_room_members
  for select using (
    user_id = auth.uid()
    or exists (
      select 1 from vote_room_members m
      where m.room_id = vote_room_members.room_id and m.user_id = auth.uid()
    )
  );

drop policy if exists vote_members_self_insert on vote_room_members;
create policy vote_members_self_insert on vote_room_members
  for insert with check (user_id = auth.uid());

drop policy if exists vote_options_member_all on vote_options;
create policy vote_options_member_all on vote_options
  for all using (
    exists (
      select 1 from vote_room_members m
      where m.room_id = vote_options.room_id and m.user_id = auth.uid()
    )
  )
  with check (
    exists (
      select 1 from vote_room_members m
      where m.room_id = vote_options.room_id and m.user_id = auth.uid()
    )
    and exists (
      select 1 from vote_rooms r
      where r.id = vote_options.room_id
        and (r.creator_id = auth.uid() or r.allow_new_candidates = true)
        and r.status = 'open'
        and r.ended_at is null
        and (r.expires_at is null or r.expires_at > now())
    )
  );

drop policy if exists vote_records_member_all on vote_records;
create policy vote_records_member_all on vote_records
  for all using (
    exists (
      select 1 from vote_room_members m
      where m.room_id = vote_records.room_id and m.user_id = auth.uid()
    )
  )
  with check (
    exists (
      select 1 from vote_room_members m
      where m.room_id = vote_records.room_id and m.user_id = auth.uid()
    )
    and exists (
      select 1 from vote_rooms r
      where r.id = vote_records.room_id
        and r.status = 'open'
        and r.ended_at is null
        and (r.expires_at is null or r.expires_at > now())
    )
  );

do $$
begin
  alter publication supabase_realtime add table vote_rooms;
exception when duplicate_object then null;
end $$;

do $$
begin
  alter publication supabase_realtime add table vote_options;
exception when duplicate_object then null;
end $$;

do $$
begin
  alter publication supabase_realtime add table vote_records;
exception when duplicate_object then null;
end $$;
