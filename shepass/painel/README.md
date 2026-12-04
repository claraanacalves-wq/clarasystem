# Painel de demandas ShePass

Quadro kanban com as demandas do lançamento do app (março de 2027), dividido entre Ana e Matheus.
O que um move, o outro vê na hora. Só os e-mails liberados no banco entram.

## Arquivos

- `index.html` — o painel
- `config.js` — endereço e chave pública do Supabase
- `supabase.sql` — cria a tabela, as regras de acesso e as 37 demandas iniciais

## Como colocar no ar (uma vez só, cerca de 15 minutos)

1. **Criar o projeto no Supabase.** Em [supabase.com](https://supabase.com), crie um projeto gratuito.
2. **Criar a tabela.** Abra `supabase.sql`, troque `EMAIL_DA_ANA` e `EMAIL_DO_MATHEUS` pelos e-mails reais
   (nas duas linhas), cole tudo em **SQL Editor** e clique em **Run**.
3. **Preencher o `config.js`.** Em **Project Settings > API**, copie a *Project URL* e a chave *anon public*
   para `SUPABASE_URL` e `SUPABASE_ANON_KEY`. A chave anon pode ficar pública: quem protege os dados é a regra do passo 2.
4. **Publicar no GitHub Pages.** No repositório, **Settings > Pages**, escolha *Deploy from a branch*,
   branch `main`, pasta `/ (root)`. O painel fica em
   `https://claraanacalves-wq.github.io/clarasystem/shepass/painel/`.
5. **Liberar o login.** No Supabase, em **Authentication > URL Configuration**, coloque o endereço do passo 4
   em *Site URL* e em *Redirect URLs*.

Pronto: cada um abre o endereço, digita o e-mail e entra pelo link que chega na caixa de entrada.

## Para mudar quem tem acesso

Edite a lista de e-mails na regra `equipe shepass` (passo 2) e rode de novo só esse trecho.
