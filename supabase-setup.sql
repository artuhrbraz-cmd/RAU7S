-- RAU7S: execute este SQL no SQL Editor do Supabase.
-- Antes de executar, substitua admin@exemplo.com pelo e-mail da conta administrativa autorizada.
create table if not exists public.payment_settings (
  id integer primary key check (id = 1),
  pix_code text not null default '',
  whatsapp text not null default '',
  support_email text not null default '',
  updated_at timestamptz not null default now()
);

insert into public.payment_settings (id)
values (1)
on conflict (id) do nothing;

alter table public.payment_settings enable row level security;

drop policy if exists "Public can read checkout settings" on public.payment_settings;
create policy "Public can read checkout settings"
on public.payment_settings for select
to anon, authenticated
using (true);

drop policy if exists "Only RAU7S admin can insert settings" on public.payment_settings;
create policy "Only RAU7S admin can insert settings"
on public.payment_settings for insert
to authenticated
with check ((auth.jwt() ->> 'email') = 'admin@exemplo.com');

drop policy if exists "Only RAU7S admin can update settings" on public.payment_settings;
create policy "Only RAU7S admin can update settings"
on public.payment_settings for update
to authenticated
using ((auth.jwt() ->> 'email') = 'admin@exemplo.com')
with check ((auth.jwt() ->> 'email') = 'admin@exemplo.com');

-- Segurança recomendada:
-- 1) Crie a conta administrativa no Supabase Auth com o e-mail autorizado acima.
-- 2) Desative o cadastro público de usuários (Signups) nas configurações de Auth.
-- 3) Nunca use a chave service_role no navegador ou no GitHub.
-- 4) O código Pix é intencionalmente legível para compradores na etapa de checkout.
