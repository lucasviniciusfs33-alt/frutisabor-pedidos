-- Frutisabor Pedidos: tabela única com itens em JSON
create table if not exists public.pedidos (
  id uuid primary key default gen_random_uuid(),
  numero text unique,
  cliente text,
  recebe text,
  entrega text,
  cabecalho text,
  itens jsonb not null default '[]'::jsonb,
  avisos jsonb not null default '[]'::jsonb,
  totais text,
  mensagem_original text,
  status text not null default 'aberto' check (status in ('aberto','concluido')),
  concluido_em timestamptz,
  criado_em timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);

alter table public.pedidos enable row level security;

drop policy if exists "app acesso total" on public.pedidos;
create policy "app acesso total" on public.pedidos
  for all to anon, authenticated using (true) with check (true);

grant select, insert, update, delete on public.pedidos to anon, authenticated;

-- atualizações em tempo real para os celulares
do $$ begin
  alter publication supabase_realtime add table public.pedidos;
exception when duplicate_object then null; end $$;
