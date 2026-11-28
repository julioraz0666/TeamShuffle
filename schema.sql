-- Exécuter dans SQL Editor. Puis ajouter l'UID administrateur (voir README).
create table if not exists public.admins (id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.draws (id uuid primary key, created_at timestamptz not null default now(), payload jsonb not null);
create table if not exists public.published (id uuid primary key references public.draws(id), payload jsonb not null);
alter table public.admins enable row level security;
alter table public.draws enable row level security;
alter table public.published enable row level security;
revoke all on public.admins, public.draws, public.published from anon, authenticated;
grant select on public.admins to authenticated;
grant select, insert on public.draws to authenticated;
create policy admin_self on public.admins for select to authenticated using (id = auth.uid());
create policy admin_read on public.draws for select to authenticated using (exists(select 1 from public.admins where id=auth.uid()));
create policy admin_insert on public.draws for insert to authenticated with check (exists(select 1 from public.admins where id=auth.uid()) and payload->>'id'=id::text);
create or replace function public.publish_draw(draw_id uuid) returns void language plpgsql security definer set search_path='' as $$
begin
 if not exists(select 1 from public.admins where id=auth.uid()) then raise exception 'Accès refusé'; end if;
 insert into public.published(id,payload) select id,payload from public.draws where id=draw_id on conflict(id) do nothing;
end; $$;
create or replace function public.read_published_draw(draw_id uuid) returns jsonb language sql stable security definer set search_path='' as $$ select payload from public.published where id=draw_id; $$;
revoke all on function public.publish_draw(uuid) from public, anon, authenticated;
grant execute on function public.publish_draw(uuid) to authenticated;
revoke all on function public.read_published_draw(uuid) from public, anon, authenticated;
grant execute on function public.read_published_draw(uuid) to anon, authenticated;
