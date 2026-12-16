# RAU7S — estado técnico e próximos passos

Atualizado em 16/12/2026.

## Projeto conectado

- Site: https://artuhrbraz-cmd.github.io/RAU7S/
- Painel: https://artuhrbraz-cmd.github.io/RAU7S/admin.html
- Página de compra (checkout ainda pausado): https://artuhrbraz-cmd.github.io/RAU7S/cadastro.html
- Repositório: https://github.com/artuhrbraz-cmd/RAU7S
- Supabase escolhido: projeto `xlazpgwsxilrjtvohyij`
- Dashboard: https://supabase.com/dashboard/project/xlazpgwsxilrjtvohyij
- API URL: `https://xlazpgwsxilrjtvohyij.supabase.co`

O frontend usa a chave pública publishable do projeto novo. Essa chave pode estar no navegador; ela não é uma senha. Nunca colocar uma chave secret/service-role no HTML, GitHub Pages ou qualquer arquivo público.

## O que foi feito

1. Criadas as tabelas `rau7s_categories` e `rau7s_products`.
2. Criadas as tabelas `rau7s_admin_users`, `rau7s_payment_settings` e `rau7s_orders`.
3. RLS está habilitado em todas essas tabelas.
4. O público só pode consultar categorias e produtos ativos.
5. Alterações de catálogo, configurações e pedidos exigem uma conta autenticada presente em `rau7s_admin_users`.
6. Não existe cadastro público de administradores.
7. Foram cadastradas quatro categorias e quatro produtos em rascunho, cada um com preço inicial de R$ 20,00.
8. O catálogo da página inicial agora consulta os produtos ativos do novo Supabase; quando não houver produtos publicados, mostra uma mensagem de preparação.
9. Foi criada a linha inicial das configurações de pagamento, com preço padrão de R$ 20,00 e Pix/contatos vazios.
10. O painel foi refeito para apontar para o novo projeto, com login, produtos, categorias, configurações e pedidos.
11. A página de checkout foi pausada para não aceitar pedidos inseguros nem exibir um Pix antigo. Nenhum pagamento deve ser feito pela página enquanto o checkout estiver pausado.

## Importante: nada antigo foi apagado

As tabelas antigas `profiles`, `wallets`, `game_history`, `m10_*` e seus dados permaneceram intactos. Não são usadas pelo novo RAU7S. Não mexer nelas.

## Como ativar o primeiro administrador

Esta etapa deve ser feita pelo responsável adulto que controla a conta Supabase:

1. Abrir o dashboard do projeto acima.
2. Entrar em **Authentication → Users** e criar o usuário administrativo com o e-mail escolhido pelo responsável.
3. Copiar o UUID desse usuário.
4. No **SQL Editor**, executar o comando abaixo substituindo o UUID pelo valor copiado:

```sql
insert into public.rau7s_admin_users (user_id)
values ('COLE-AQUI-O-UUID-DO-USUARIO')
on conflict (user_id) do nothing;
```

5. Abrir o painel RAU7S e entrar com o e-mail e a senha criados pelo responsável.

Não compartilhar senha, link de recuperação, código de e-mail, chave secreta ou token neste chat. Não criar a conta usando o formulário público — o painel não tem cadastro público.

## O que ainda falta antes de vender

- Revisar e finalizar o conteúdo real dos quatro materiais.
- O responsável cadastrar Pix e contatos no painel.
- Implementar e testar uma Edge Function segura para registrar pedidos de visitantes. A tabela de pedidos não aceita INSERT direto do navegador de propósito.
- Reativar o checkout somente depois de testar o fluxo completo.
- Testar compra de ponta a ponta com um pedido fictício; nunca marcar um pedido como pago sem conferir o crédito recebido na conta.
- Revisar os textos da loja para deixar claro o conteúdo entregue, preço, suporte, política de reembolso e prazo de entrega.

## Estado atual

- Banco novo: criado e verificado.
- Categorias: 4 cadastradas.
- Produtos: 4 cadastrados, todos em rascunho (`is_active = false`).
- Administradores: 0 cadastrados.
- Configurações: 1 linha, Pix vazio.
- Pedidos: 0.
- Edge Functions: nenhuma.
- Checkout: pausado intencionalmente.
- Site público: catálogo conectado ao banco e mostra somente produtos ativos; ainda não é uma loja pronta para receber pagamentos.

## Regra de segurança

Nunca colocar `service_role`, `sb_secret_*`, senha de banco ou credenciais administrativas em arquivos HTML/JS públicos. A tabela `rau7s_orders` não permite inserção pelo cliente público. O pedido deverá ser criado no servidor, com preço consultado no banco, e não confiar no valor enviado pelo navegador.
