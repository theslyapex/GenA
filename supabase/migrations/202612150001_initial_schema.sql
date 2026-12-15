-- GenA initial schema. Apply only to the dedicated GenA Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.stores (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  slug text,
  logo_path text,
  brand_primary_color text,
  brand_secondary_color text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint stores_name_not_blank check (length(trim(name)) > 0)
);

create index if not exists stores_owner_id_idx on public.stores(owner_id);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  store_id uuid not null references public.stores(id) on delete cascade,
  title text not null,
  category text,
  description text,
  price numeric(14,2),
  compare_at_price numeric(14,2),
  currency text not null default 'IRR',
  sku text,
  attributes jsonb not null default '{}'::jsonb,
  status text not null default 'active' check (status in ('active','draft','archived')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint products_title_not_blank check (length(trim(title)) > 0),
  constraint products_price_nonnegative check (price is null or price >= 0),
  constraint products_compare_price_nonnegative check (compare_at_price is null or compare_at_price >= 0)
);

create index if not exists products_store_id_created_at_idx on public.products(store_id, created_at desc);
create index if not exists products_store_id_status_idx on public.products(store_id, status);

create table if not exists public.product_media (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  storage_path text not null,
  media_type text not null default 'image' check (media_type in ('image')),
  alt_text text,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  unique(product_id, storage_path)
);

create index if not exists product_media_product_sort_idx on public.product_media(product_id, sort_order);

-- The balance is derived from immutable ledger entries, not trusted client input.
create table if not exists public.credit_ledger (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  amount integer not null check (amount <> 0),
  entry_type text not null check (entry_type in ('grant','purchase','usage','refund','adjustment','expiry')),
  reference_type text,
  reference_id text,
  description text,
  created_at timestamptz not null default now()
);

create index if not exists credit_ledger_user_created_idx on public.credit_ledger(user_id, created_at desc);

alter table public.profiles enable row level security;
alter table public.stores enable row level security;
alter table public.products enable row level security;
alter table public.product_media enable row level security;
alter table public.credit_ledger enable row level security;

create policy "Profiles are readable by owner"
  on public.profiles for select to authenticated
  using (auth.uid() = id);
create policy "Profiles are insertable by owner"
  on public.profiles for insert to authenticated
  with check (auth.uid() = id);
create policy "Profiles are updatable by owner"
  on public.profiles for update to authenticated
  using (auth.uid() = id) with check (auth.uid() = id);

create policy "Store owners can manage stores"
  on public.stores for all to authenticated
  using (auth.uid() = owner_id)
  with check (auth.uid() = owner_id);

create policy "Store owners can manage products"
  on public.products for all to authenticated
  using (exists (select 1 from public.stores s where s.id = store_id and s.owner_id = auth.uid()))
  with check (exists (select 1 from public.stores s where s.id = store_id and s.owner_id = auth.uid()));

create policy "Store owners can manage product media"
  on public.product_media for all to authenticated
  using (exists (
    select 1 from public.products p
    join public.stores s on s.id = p.store_id
    where p.id = product_id and s.owner_id = auth.uid()
  ))
  with check (exists (
    select 1 from public.products p
    join public.stores s on s.id = p.store_id
    where p.id = product_id and s.owner_id = auth.uid()
  ));

create policy "Users can read their credit ledger"
  on public.credit_ledger for select to authenticated
  using (auth.uid() = user_id);

-- No client INSERT/UPDATE/DELETE policy is intentionally defined for credit_ledger.
-- Trusted server-side functions using the service role must create ledger entries.
