create table public.profiles (
  id uuid primary key references auth.users(id),
  nome text
);
alter table public.profiles enable row level security;
create policy "perfil proprio" on public.profiles for select using ( (select auth.uid()) = id );

create table public.pedidos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id),
  total numeric
);
alter table public.pedidos enable row level security;
create policy "pedidos leitura" on public.pedidos for select using ( (select auth.uid()) = user_id );
create policy "pedidos atualizar" on public.pedidos for update using ( (select auth.uid()) = user_id ) with check ( (select auth.uid()) = user_id );

create table public.produtos (
  id bigint generated always as identity primary key,
  nome text,
  preco numeric
);
alter table public.produtos enable row level security;
create policy "produtos publicos" on public.produtos for select using (true);

create or replace function public.total_do_usuario()
returns numeric
language sql
security definer
set search_path = ''
as $$ select sum(total) from public.pedidos where user_id = (select auth.uid()) $$;
revoke execute on function public.total_do_usuario() from public, anon;
