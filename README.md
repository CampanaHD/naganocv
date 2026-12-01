# Nagano Comunicação Visual — edição HTML estática

Esta versão foi reconstruída em HTML, CSS e JavaScript puro para hospedagem de arquivos estáticos. Não usa Node, Vite, React, Express ou backend próprio. O Supabase é usado para autenticação e persistência de registros.


## Instalação
1. Crie/abra seu projeto no Supabase.
2. Abra **SQL Editor** e execute `supabase.sql`.
3. No Supabase, confirme Authentication → Providers → Email e configure a confirmação de e-mail de acordo com sua política. Em Authentication → URL Configuration, defina seu domínio real como Site URL e inclua URLs de redirecionamento.
4. Envie os arquivos desta pasta para a raiz (ou diretório público) do domínio. `index.html` precisa ficar na raiz pública.
5. A URL e a chave publicável já estão configuradas no `app.js`; o usuário final não precisa preencher nenhuma configuração.
6. Cadastre/convide os usuários pelo painel Supabase em Authentication → Users, conforme sua política, e eles acessam apenas com e-mail e senha na tela de login. Não existe botão de cadastro público nesta edição.


## Arquivos
- `index.html`: estrutura e login.
- `styles.css`: interface responsiva e temas claro/escuro.
- `app.js`: navegação, formulários CRUD, orçamento com cálculo base, criação de OS a partir de orçamento, dashboards, relatórios, backup JSON e importação.
- `supabase.sql`: tabelas, trigger de perfil, índices e políticas de segurança RLS.
- `assets/`: marca original Nagano.


## Módulos desta reconstrução
Dashboard; Orçamentos; Clientes; Ordens de serviço; Produção; Estoque; Fornecedores; Compras e entradas; Contas a pagar; Financeiro; Recebimentos; Materiais/precificação; Serviços; Acabamentos; Relatórios; Configurações.


## Segurança
- A aplicação usa a chave anon/publicable no navegador, não a `service_role`.
- O SQL ativa RLS e limita cada registro ao proprietário autenticado (`owner_id = auth.uid()`).
- Cada usuário autenticado tem seus registros separados. Esta entrega **não implementa a gestão de equipes/permissões compartilhadas** que existia no sistema original.
- Configure confirmação de e-mail, senha forte, MFA (se aplicável) e URLs de Auth no painel Supabase.
- O arquivo JSON exportado pode conter dados pessoais e comerciais; guarde-o com segurança.


## Importante sobre equivalência
Este pacote é uma reconstrução funcional estática inicial, não uma conversão 1:1 de todo o código/fluxo do sistema original. Funcionalidades que dependem de backend privado ou processos contínuos não podem ser executadas somente no browser e não foram migradas nesta edição, incluindo: integração automática com WhatsApp Web/extensão, integração Notion, APIs de importação FuturaIM, jobs agendados, backups automáticos/criptografados e ferramentas de manutenção, autenticação avançada/captcha server-side, papéis e permissões por equipe, cálculo gráfico/visual avançado e todos os fluxos detalhados de composição/otimização de bobinas. Orçamentos e registros básicos têm CRUD, e o cálculo base de orçamento está incluído, mas não substitui o motor de cálculo completo do original. O original deve ser mantido como backup até completar e validar uma migração de funcionalidades e dados.
