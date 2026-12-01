# Matriz inicial de migração — Nagano

Esta reconstrução toma o pacote Nagano de 16/10/2026 como referência. Ela NÃO declara paridade total com o original; é a base estática funcional para evoluir e validar a migração.

## Implementado nesta versão
- Frontend sem React/Vite/Node/Express, servível como arquivos estáticos.
- Login, criação de conta e logout via Supabase Auth.
- Armazenamento de URL/chave publicável Supabase localmente no navegador.
- Separação de registros por usuário via `owner_id` e RLS.
- Dashboard/indicadores básicos.
- CRUD básico para Orçamentos, Clientes, Ordens de Serviço, Produção, Estoque, Fornecedores, Compras, Contas a pagar, Financeiro, Recebimentos, Materiais/precificação, Serviços e Acabamentos.
- Pesquisa de registros, edição, exclusão, conversão de orçamento para OS.
- Cálculo base de orçamento por área × preço × quantidade + custos extras − desconto.
- Relatórios básicos e alerta de estoque mínimo.
- Exportação JSON de backup, importação de JSON e exportação CSV dos indicadores.
- Tema claro/escuro e layout adaptado para celular.

## Aguardam migração e validação detalhada
- Motor avançado de cálculo e precificação de comunicação visual/gráfica (bobinas, otimização, largura útil, orientação, desperdício, faixas, descontos por área, fórmula customizada, mínimos, comparativos).
- Composições/fichas técnicas e consumo real de materiais por fórmula, reserva/baixa automática e custo médio.
- Gestão de rolos físicos, lotes, contagens/inventários e histórico de custo/movimentações.
- Fluxo completo de OS, revisões de orçamento, estados e histórico, Kanban, preparação, arte, aprovação, acabamento, retirada/entrega, impressão de OS e recibos.
- Financeiro completo: parcelas, baixas, vínculo de compras, contas e recebimentos, indicadores detalhados.
- Perfis de equipe, compartilhamento de dados da empresa, permissões por módulo e auditoria.
- FuturaIM/XML, Notion, integração WhatsApp e extensão, filas de integração e serviços externos.
- Backup agendado, criptografado, manutenção, captcha e validações que dependiam do backend original.

## Atenção à migração dos dados
O banco do sistema original e o novo schema são diferentes. Não há importador automático de SQLite/backup original neste pacote. Faça um backup e mantenha o original ativo até desenvolver e validar importação, conferência de totais, cadastros e permissões.
