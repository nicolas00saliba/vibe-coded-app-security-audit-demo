-- migração fictícia de um app gerado por IA
create table public.profiles (
  id uuid primary key references auth.users(id),
  nome text,
  telefone text
);

create table public.pedidos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id),
  total numeric
);
alter table public.pedidos enable row level security;

create policy "pedidos leitura" on public.pedidos
  for select using (true);

create policy "pedidos atualizar" on public.pedidos
  for update using ( auth.uid() = user_id );

create table public.mensagens (
  id bigint generated always as identity primary key,
  autor uuid,
  texto text
);
alter table public.mensagens enable row level security;

create policy "mensagens tudo" on public.mensagens
  for all to authenticated using (true) with check (true);

create table public.produtos (
  id bigint generated always as identity primary key,
  nome text,
  preco numeric
);
alter table public.produtos enable row level security;
create policy "produtos publicos" on public.produtos for select using (true);

create or replace function public.total_geral()
returns numeric
language sql
security definer
as $$ select sum(total) from public.pedidos $$;
