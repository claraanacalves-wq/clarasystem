-- Lista de espera ShePass: rode tudo de uma vez no SQL Editor do Supabase (projeto shepass-painel).
-- Usa a função is_allowed() criada no painel/supabase.sql.

-- 1. Tabela
create table if not exists public.lista_espera (
  id          bigint generated always as identity primary key,
  criado_em   timestamptz not null default now(),
  nome        text not null check (char_length(nome) between 2 and 120),
  whatsapp    text not null check (whatsapp ~ '^55[0-9]{10,11}$'),
  email       text not null check (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$' and char_length(email) <= 160),
  idade       text not null check (idade in ('até 24','25 a 34','35 a 44','45+')),
  regiao      text not null check (char_length(regiao) <= 60),
  interesses  text[] not null default '{}' check (cardinality(interesses) <= 12),
  origem      text not null check (char_length(origem) <= 60),
  embaixadora text check (char_length(embaixadora) <= 80),
  consentimento boolean not null check (consentimento)
);

-- 2. Qualquer pessoa pode se inscrever, mas ninguém de fora consegue ler a lista
alter table public.lista_espera enable row level security;

drop policy if exists "inscricao publica" on public.lista_espera;
create policy "inscricao publica" on public.lista_espera
  for insert to anon, authenticated
  with check (consentimento);

drop policy if exists "equipe le a lista" on public.lista_espera;
create policy "equipe le a lista" on public.lista_espera
  for select to authenticated
  using (public.is_allowed());

drop policy if exists "equipe apaga da lista" on public.lista_espera;
create policy "equipe apaga da lista" on public.lista_espera
  for delete to authenticated
  using (public.is_allowed());

grant insert on public.lista_espera to anon;
grant select, insert, delete on public.lista_espera to authenticated;
