-- RAU7S | Schema adicional para configurações de pagamento
-- Este projeto já contém tabelas e dados anteriores. Este script NÃO apaga nem altera esses dados.
-- A tabela admin_users existente define quem pode alterar as configurações.
create table if not exists public.rau7s_payment_settings (
  id integer primary key check (id = 1),
  price_cents integer not null default 2000 check (price_cents = 2000),
  pix_code text not null default '',
  whatsapp text not null default '',
  support_email text not null default '',
  updated_at timestamptz not null default now()
);
insert into public.rau7s_payment_settings (id, price_cents)
values (1, 2000)
on conflict (id) do nothing;
alter table public.rau7s_payment_settings enable row level security;
drop policy if exists "Public can read RAU7S checkout settings" on public.rau7s_payment_settings;
create policy "Public can read RAU7S checkout settings"
on public.rau7s_payment_settings for select to anon, authenticated using (true);
drop policy if exists "RAU7S admins can insert settings" on public.rau7s_payment_settings;
create policy "RAU7S admins can insert settings"
on public.rau7s_payment_settings for insert to authenticated
with check (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
drop policy if exists "RAU7S admins can update settings" on public.rau7s_payment_settings;
create policy "RAU7S admins can update settings"
on public.rau7s_payment_settings for update to authenticated
using (exists (select 1 from public.admin_users where user_id = (select auth.uid())))
with check (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
revoke all privileges on table public.rau7s_payment_settings from anon, authenticated;
grant select on table public.rau7s_payment_settings to anon, authenticated;
grant insert, update on table public.rau7s_payment_settings to authenticated;
-- Não exponha service_role/secret keys no navegador.
-- O valor Pix é público por definição quando publicado na página de checkout.

-- Pedidos da RAU7S: o público só pode criar pedidos pendentes.
-- Dados pessoais não são legíveis publicamente; somente administradores podem consultar/atualizar.
create table if not exists public.rau7s_orders (
 id uuid primary key default gen_random_uuid(),
 customer_name text not null check (char_length(customer_name) between 2 and 120),
 customer_email text not null check (char_length(customer_email) between 5 and 254),
 product_name text not null check (char_length(product_name) between 1 and 120),
 amount_cents integer not null default 2000 check (amount_cents = 2000),
 status text not null default 'pending' check (status in ('pending','paid','delivered','cancelled')),
 created_at timestamptz not null default now()
);
alter table public.rau7s_orders enable row level security;
drop policy if exists "Customers can create pending RAU7S orders" on public.rau7s_orders;
create policy "Customers can create pending RAU7S orders"
on public.rau7s_orders for insert to anon, authenticated
with check (status = 'pending' and amount_cents = 2000);
drop policy if exists "RAU7S admins can read orders" on public.rau7s_orders;
create policy "RAU7S admins can read orders"
on public.rau7s_orders for select to authenticated
using (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
drop policy if exists "RAU7S admins can update orders" on public.rau7s_orders;
create policy "RAU7S admins can update orders"
on public.rau7s_orders for update to authenticated
using (exists (select 1 from public.admin_users where user_id = (select auth.uid())))
with check (exists (select 1 from public.admin_users where user_id = (select auth.uid())));
revoke all privileges on table public.rau7s_orders from anon, authenticated;
grant insert on table public.rau7s_orders to anon, authenticated;
grant select, update on table public.rau7s_orders to authenticated;
