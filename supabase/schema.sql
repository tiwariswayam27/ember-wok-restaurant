create extension if not exists pgcrypto;
create table if not exists public.reservations (
 id uuid primary key default gen_random_uuid(),
 guest_name text not null,
 email text not null,
 phone text,
 reservation_date date not null,
 reservation_time text not null,
 party_size integer not null check (party_size between 1 and 20),
 notes text,
 status text not null default 'pending' check (status in ('pending','confirmed','cancelled','completed')),
 created_at timestamptz not null default now()
);
create table if not exists public.menu_categories (id uuid primary key default gen_random_uuid(),name text unique not null,sort_order integer not null default 0,active boolean not null default true);
create table if not exists public.menu_items (id uuid primary key default gen_random_uuid(),category_id uuid references public.menu_categories(id),name text not null,description text,price numeric(10,2) not null check(price>=0),image_url text,available boolean not null default true,created_at timestamptz not null default now());
alter table public.reservations enable row level security;
alter table public.menu_categories enable row level security;
alter table public.menu_items enable row level security;
create policy "Anyone can request a reservation" on public.reservations for insert to anon, authenticated with check (party_size between 1 and 20);
create policy "Public can view active categories" on public.menu_categories for select to anon, authenticated using (active=true);
create policy "Public can view available menu items" on public.menu_items for select to anon, authenticated using (available=true);
-- Do not add public read, update, or delete policies for reservations. Add authenticated admin policies only after implementing role checks.