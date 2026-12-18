create table if not exists public.collectible_usernames (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id) on delete cascade,
  username text not null unique,
  price numeric(12,2) not null check (price >= 0),
  purchased_at timestamptz not null,
  created_at timestamptz not null default now(),
  constraint collectible_usernames_format check (username ~ '^[a-z][a-z0-9_]{2,31}$')
);

create index if not exists collectible_usernames_owner_idx
  on public.collectible_usernames(owner_id, purchased_at desc);

alter table public.collectible_usernames enable row level security;

drop policy if exists collectible_usernames_authenticated_read on public.collectible_usernames;
create policy collectible_usernames_authenticated_read on public.collectible_usernames
  for select to authenticated using (true);

grant select on public.collectible_usernames to authenticated;
