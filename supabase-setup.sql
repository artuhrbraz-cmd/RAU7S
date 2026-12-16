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
