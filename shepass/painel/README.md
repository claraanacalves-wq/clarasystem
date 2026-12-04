# Painel de demandas ShePass

Quadro kanban com as demandas do lançamento do app (março de 2027), dividido entre Ana e Matheus.
O que um move, o outro vê na hora. Só entra quem recebe o link de acesso por e-mail e está na lista liberada.

## Arquivos

- `index.html` — o painel
- `config.js` — endereço e chave pública do projeto Supabase `shepass-painel` (organização ShePass)
- `supabase.sql` — tabela, regras de acesso e as 37 demandas iniciais (já aplicado no projeto)

## Acesso

Login sem senha: a pessoa digita o e-mail e entra pelo link que chega na caixa de entrada.

Para liberar alguém, rode no **SQL Editor** do Supabase:

```sql
insert into public.allowed_emails values ('email@exemplo.com');
```

A chave `sb_publishable_...` do `config.js` é pública por design; quem protege os dados são as regras (RLS) do banco.

## Publicar

- **GitHub Pages** (branch `main`, raiz): cada push publica sozinho. O painel fica em
  https://claraanacalves-wq.github.io/clarasystem/shepass/painel/
- Se o endereço mudar, atualize em Supabase → **Authentication → URL Configuration** (Site URL e Redirect URLs).
