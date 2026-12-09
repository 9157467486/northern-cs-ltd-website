-- Northern CS Ltd cloud database. Run this in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'admin' check (role in ('admin')),
  created_at timestamptz not null default now()
);
create or replace function public.is_ncs_admin() returns boolean
language sql stable security definer set search_path = public
as $$ select exists(select 1 from public.user_roles where user_id = auth.uid() and role='admin'); $$;
revoke all on function public.is_ncs_admin() from public;
grant execute on function public.is_ncs_admin() to anon, authenticated;

create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(), name text not null, slug text unique not null,
  description text, image_url text, sort_order integer not null default 0,
  is_active boolean not null default true, created_at timestamptz not null default now()
);
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(), category_id uuid references public.categories(id) on delete set null,
  name text not null, description text, brand text, pack_size text, image_url text,
  is_published boolean not null default true, is_featured boolean not null default false,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.site_settings (
  id integer primary key default 1 check (id=1), company_name text default 'Northern CS Ltd',
  phone_primary text default '01924 456200', phone_secondary text default '07989 300996',
  contact_names text default E'Yasin\nYunus', address text default E'Unit 28 b, Wharf Street\nDewsbury, WF12 9AU',
  hero_title text default 'Everything your business needs.',
  hero_text text default 'Quality catering supplies, food essentials and packaging — brought together by a team that understands your business.',
  about_text text default 'Northern CS Ltd supplies catering businesses with a wide selection of food products and essential supplies.',
  hero_image_url text, about_image_url text, logo_url text, brand_primary text default '#0b0d11', brand_accent text default '#d7a83c', updated_at timestamptz not null default now()
);
create table if not exists public.faqs (
  id uuid primary key default gen_random_uuid(), question text not null, answer text not null,
  keywords text, sort_order integer not null default 0, is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.enquiries (
  id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
  email text, message text not null, status text not null default 'new' check(status in ('new','in progress','closed')),
  created_at timestamptz not null default now()
);

alter table public.user_roles enable row level security;
alter table public.categories enable row level security;
alter table public.products enable row level security;
alter table public.site_settings enable row level security;
alter table public.faqs enable row level security;
alter table public.enquiries enable row level security;

-- Public visitors can only read active categories and published products/FAQs.
drop policy if exists "Public read active categories" on public.categories;
create policy "Public read active categories" on public.categories for select to anon, authenticated using (is_active or public.is_ncs_admin());
drop policy if exists "Admins manage categories" on public.categories;
create policy "Admins manage categories" on public.categories for all to authenticated using (public.is_ncs_admin()) with check (public.is_ncs_admin());
drop policy if exists "Public read published products" on public.products;
create policy "Public read published products" on public.products for select to anon, authenticated using (is_published or public.is_ncs_admin());
drop policy if exists "Admins manage products" on public.products;
create policy "Admins manage products" on public.products for all to authenticated using (public.is_ncs_admin()) with check (public.is_ncs_admin());
drop policy if exists "Public read site settings" on public.site_settings;
create policy "Public read site settings" on public.site_settings for select to anon, authenticated using (true);
drop policy if exists "Admins update site settings" on public.site_settings;
create policy "Admins update site settings" on public.site_settings for all to authenticated using (public.is_ncs_admin()) with check (public.is_ncs_admin());
drop policy if exists "Public read active FAQs" on public.faqs;
create policy "Public read active FAQs" on public.faqs for select to anon, authenticated using (is_active or public.is_ncs_admin());
drop policy if exists "Admins manage FAQs" on public.faqs;
create policy "Admins manage FAQs" on public.faqs for all to authenticated using (public.is_ncs_admin()) with check (public.is_ncs_admin());
drop policy if exists "Public submit enquiries" on public.enquiries;
create policy "Public submit enquiries" on public.enquiries for insert to anon, authenticated with check (length(name) between 1 and 120 and length(phone) between 5 and 40 and length(message) between 2 and 3000);
drop policy if exists "Admins read and update enquiries" on public.enquiries;
create policy "Admins read and update enquiries" on public.enquiries for all to authenticated using (public.is_ncs_admin()) with check (public.is_ncs_admin());
drop policy if exists "Admins can read own role" on public.user_roles;
create policy "Admins can read own role" on public.user_roles for select to authenticated using (user_id=auth.uid() or public.is_ncs_admin());

-- Public product images; only authenticated admins can upload/change/delete.
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values('product-images','product-images',true,7340032,array['image/jpeg','image/png','image/webp'])
on conflict(id) do update set public=true,file_size_limit=7340032,allowed_mime_types=array['image/jpeg','image/png','image/webp'];
drop policy if exists "Public view product images" on storage.objects;
create policy "Public view product images" on storage.objects for select to anon, authenticated using (bucket_id='product-images');
drop policy if exists "Admins upload product images" on storage.objects;
create policy "Admins upload product images" on storage.objects for insert to authenticated with check (bucket_id='product-images' and public.is_ncs_admin());
drop policy if exists "Admins update product images" on storage.objects;
create policy "Admins update product images" on storage.objects for update to authenticated using (bucket_id='product-images' and public.is_ncs_admin()) with check (bucket_id='product-images' and public.is_ncs_admin());
drop policy if exists "Admins delete product images" on storage.objects;
create policy "Admins delete product images" on storage.objects for delete to authenticated using (bucket_id='product-images' and public.is_ncs_admin());

insert into public.site_settings(id) values(1) on conflict(id) do nothing;
insert into public.categories(name,slug,sort_order) values
('Flour','flour',1),('Bakery','bakery',2),('Drinks','drinks',3),('Potato & Chips','potato-chips',4),
('Pizza Boxes','pizza-boxes',5),('Packaging','packaging',6),('Oils','oils',7),('Sauces','sauces',8),
('Frozen Products','frozen-products',9),('Doner & Kebabs','doner-kebabs',10),('Burgers','burgers',11),
('Chilled Products','chilled-products',12),('Cheese & Yogurt','cheese-yogurt',13),('Samosa & Kebab','samosa-kebab',14),('Appetisers','appetisers',15)
on conflict(slug) do nothing;
insert into public.faqs(question,answer,keywords,sort_order) values
('How do I place an order?','We do not accept online orders or payments on this website. Please call our team on 01924 456200 or 07989 300996 to discuss your order.','order,buy,purchase,payment',1),
('Where are you located?','Northern CS Ltd is at Unit 28 b, Wharf Street, Dewsbury, WF12 9AU.','address,location,visit,where',2),
('How can I contact you?','Call 01924 456200 or 07989 300996 and ask for Yasin or Yunus.','phone,call,contact,number',3),
('Do you show prices online?','Product prices are not displayed on this website. Please call our team for product information and enquiries.','price,cost,pricing',4)
on conflict do nothing;
