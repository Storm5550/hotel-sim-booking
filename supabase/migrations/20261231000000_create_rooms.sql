create table if not exists public.rooms (
  id uuid primary key default gen_random_uuid(),
  room_number text not null unique,
  tier text not null check (tier in ('standard', 'suite', 'penthouse')),
  nightly_rate integer not null check (nightly_rate > 0),
  status text not null default 'available'
    check (status in ('available', 'occupied', 'maintenance', 'cleaning')),
  created_at timestamptz not null default now()
);

alter table public.rooms enable row level security;

create policy "Public can view rooms"
  on public.rooms
  for select
  to anon, authenticated
  using (true);

insert into public.rooms (room_number, tier, nightly_rate, status)
values
  ('101', 'standard', 100, 'available'),
  ('201', 'suite', 220, 'available'),
  ('301', 'penthouse', 450, 'available')
on conflict (room_number) do nothing;