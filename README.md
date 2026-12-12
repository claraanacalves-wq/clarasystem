# clarasystem

Ferramentas internas de Ana Clara.

- [`shepass/painel`](shepass/painel) — painel kanban das demandas de lançamento do app ShePass

## Site e lista de espera ShePass

- Site: https://claraanacalves-wq.github.io/clarasystem/shepass/ (arquivo `shepass/index.html`).
- O formulário grava na tabela `lista_espera` do Supabase e leva para `shepass/obrigada.html`, que tem o botão do grupo do WhatsApp.
- Antes do primeiro uso, rode `shepass/lista-espera.sql` no SQL Editor do Supabase.
- A equipe vê as inscrições e baixa o CSV para o Meta em `shepass/painel/lista.html`, com o mesmo login do painel.
