-- Painel de demandas ShePass: rode tudo de uma vez no SQL Editor do Supabase.

-- 1. Tabela
create table if not exists public.tarefas (
  id    text primary key,
  t     text not null,
  dono  text not null check (dono in ('Ana','Matheus','Ambos')),
  prazo text,
  fase  int  not null check (fase between 1 and 5),
  st    text not null default 'todo' check (st in ('todo','doing','wait','done')),
  obs   text default '',
  ts    bigint default 0
);

-- 2. Só os e-mails da lista allowed_emails leem e editam
create table if not exists public.allowed_emails (email text primary key);
alter table public.allowed_emails enable row level security;

create or replace function public.is_allowed() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.allowed_emails where email = lower(auth.jwt() ->> 'email'));
$$;

alter table public.tarefas enable row level security;

drop policy if exists "equipe shepass" on public.tarefas;
create policy "equipe shepass" on public.tarefas
  for all to authenticated
  using      (public.is_allowed())
  with check (public.is_allowed());

-- Para liberar alguém: insert into public.allowed_emails values ('email@exemplo.com');

-- 3. Atualização em tempo real entre os dois
alter publication supabase_realtime add table public.tarefas;

-- 4. Demandas iniciais (linha do tempo de lançamento, março de 2027)
insert into public.tarefas (id, t, dono, prazo, fase, st, obs, ts) values
  ('t01', 'Abrir a conta Apple Developer e a Play Console no CNPJ e pedir o número D-U-N-S', 'Matheus', '2026-12-10', 1, 'todo', '', 0),
  ('t02', 'Confirmar se a assinatura pode ser cobrada fora das lojas ou se vai pagar comissão', 'Matheus', '2026-12-10', 1, 'todo', '', 0),
  ('t03', 'Aprovar a nova identidade visual', 'Ana', '2026-12-11', 1, 'todo', '', 0),
  ('t04', 'Fechar a regra de uso, o plano anual e o preço das fundadoras', 'Ambos', '2026-12-11', 1, 'todo', '', 0),
  ('t05', 'Apresentação comercial com a nova marca e o preço de R$ 59,90', 'Ana', '2026-12-18', 1, 'todo', '', 0),
  ('t06', 'Landing page da lista de espera no ar', 'Matheus', '2026-12-18', 1, 'todo', '', 0),
  ('t07', 'Lista comercial com 60 empresas priorizadas e 10 primeiros contatos feitos', 'Ana', '2026-12-23', 1, 'todo', '', 0),
  ('t08', 'Contrato de sociedade assinado e modelo de contrato de parceiro pronto', 'Ambos', '2026-12-23', 1, 'todo', '', 0),
  ('t09', 'Liberar o app em teste interno (TestFlight no iPhone e teste interno no Android)', 'Matheus', '2027-01-08', 2, 'todo', '', 0),
  ('t10', 'Recrutar 20 testadoras entre as fundadoras e 5 parceiros para o beta', 'Ana', '2027-01-08', 2, 'todo', '', 0),
  ('t11', 'Rodar o beta: cadastro, pagamento, cupom, QR no balcão e avaliação', 'Ambos', '2027-01-24', 2, 'todo', 'De 11 a 24/01', 0),
  ('t12', 'Registrar cada erro do beta em uma lista única, com prioridade', 'Matheus', '2027-01-24', 2, 'todo', 'Contínuo durante o beta', 0),
  ('t13', 'Reuniões de apresentação e fechamento: 20 parceiros assinados', 'Ana', '2027-01-31', 2, 'todo', '', 0),
  ('t14', 'Implementação física e online de cada parceiro fechado', 'Matheus', '2027-01-31', 2, 'todo', 'Até 7 dias após cada fechamento', 0),
  ('t15', 'Post collab de cada parceiro fechado', 'Ana', '2027-01-31', 2, 'todo', '', 0),
  ('t16', 'Evento de pré-lançamento para fundadoras e lista de espera, com coleta de depoimentos', 'Ana', '2027-01-23', 2, 'todo', '', 0),
  ('t17', 'Alinhar com o Little London a data, o local, o formato, a divisão de custos e os convites', 'Ana', '2027-01-30', 2, 'todo', '', 0),
  ('t18', 'Aplicar as correções do beta', 'Matheus', '2027-02-05', 3, 'todo', '', 0),
  ('t19', 'Preparar as fichas das lojas: descrição, prints, ícone e política de privacidade', 'Matheus', '2027-02-05', 3, 'todo', '', 0),
  ('t20', 'Enviar o app para revisão na App Store e na Play Store', 'Matheus', '2027-02-12', 3, 'todo', 'Marco crítico', 0),
  ('t21', 'Fechar o contrato e o presskit de 5 a 10 influenciadoras', 'Ana', '2027-02-12', 3, 'todo', '', 0),
  ('t22', 'Gravar o conteúdo de lançamento: tutorial, depoimentos do beta e parceiros', 'Ana', '2027-02-12', 3, 'todo', '', 0),
  ('t23', 'Pedir os passaportes físicos à gráfica', 'Ana', '2027-02-12', 3, 'todo', '', 0),
  ('t24', 'App aprovado nas duas lojas, respondendo às recusas se houver', 'Matheus', '2027-02-26', 4, 'todo', 'Marco crítico', 0),
  ('t25', '30 parceiros com oferta publicada no app', 'Ana', '2027-02-26', 4, 'todo', '', 0),
  ('t26', 'Enviar os presskits às influenciadoras', 'Ana', '2027-02-26', 4, 'todo', 'Entre 22 e 26/02', 0),
  ('t27', 'Contagem regressiva nos dois perfis', 'Ana', '2027-02-22', 4, 'todo', '', 0),
  ('t28', 'Divulgar o convite do evento com o Little London nos perfis das duas marcas', 'Ana', '2027-02-22', 4, 'todo', '', 0),
  ('t29', 'Confirmar os parceiros wellness do evento e as ativações de cada um', 'Ana', '2027-02-26', 4, 'todo', '', 0),
  ('t30', 'Testar as 7 automações e o painel de métricas com o app de produção', 'Matheus', '2027-03-03', 4, 'todo', '', 0),
  ('t31', 'Entregar o passaporte físico para quem está na lista de espera', 'Ana', '2027-03-05', 4, 'todo', '', 0),
  ('t32', 'Aviso para a lista de espera com a data e o cupom', 'Ana', '2027-03-05', 4, 'todo', '', 0),
  ('t33', 'Evento de lançamento em collab com o Little London Girls Club, celebrando 1 ano do clube', 'Ana', '2027-03-06', 5, 'todo', 'Data a confirmar: 06/03 ou 13/03', 0),
  ('t34', 'App aberto ao público, com posts dos parceiros e das influenciadoras no mesmo dia', 'Ambos', '2027-03-08', 5, 'todo', 'Dia Internacional da Mulher', 0),
  ('t35', 'Reunião semanal: assinantes, uso por parceiro, cancelamentos e economia gerada', 'Ambos', '2027-03-15', 5, 'todo', 'Toda segunda a partir do lançamento', 0),
  ('t36', 'Suporte diário nas duas primeiras semanas, com resposta em até 24 h', 'Matheus', '2027-03-22', 5, 'todo', '', 0),
  ('t37', 'Acompanhar a primeira renovação das assinaturas', 'Matheus', '2027-04-08', 5, 'todo', '', 0)
on conflict (id) do nothing;
