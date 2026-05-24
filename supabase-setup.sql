create extension if not exists "pgcrypto";

create table if not exists public.experiment_records (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  group_name text,
  date text,
  oha_conc text,
  gelma_conc text,
  oha_vol text,
  gelma_vol text,
  photo_initiator text,
  uv_time text,
  gel boolean default false,
  invert boolean default false,
  no_free boolean default false,
  uniform boolean default false,
  elastic boolean default false,
  free_liquid boolean default false,
  edge boolean default false,
  note text,
  photo_url text,
  photo_name text
);

alter table public.experiment_records enable row level security;

drop policy if exists "shared read experiment records" on public.experiment_records;
drop policy if exists "shared insert experiment records" on public.experiment_records;
drop policy if exists "shared delete experiment records" on public.experiment_records;

create policy "shared read experiment records"
on public.experiment_records
for select
to anon
using (true);

create policy "shared insert experiment records"
on public.experiment_records
for insert
to anon
with check (true);

create policy "shared delete experiment records"
on public.experiment_records
for delete
to anon
using (true);

insert into storage.buckets (id, name, public)
values ('gel-photos', 'gel-photos', true)
on conflict (id) do update set public = true;

drop policy if exists "shared read gel photos" on storage.objects;
drop policy if exists "shared upload gel photos" on storage.objects;

create policy "shared read gel photos"
on storage.objects
for select
to anon
using (bucket_id = 'gel-photos');

create policy "shared upload gel photos"
on storage.objects
for insert
to anon
with check (bucket_id = 'gel-photos');
