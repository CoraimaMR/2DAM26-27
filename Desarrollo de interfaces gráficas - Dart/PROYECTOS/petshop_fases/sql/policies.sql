alter table public.mascotas enable row level security;
alter table public.clientes enable row level security;
alter table public.pedidos enable row level security;

create policy "Lectura pública mascotas"
on public.mascotas for select
to anon, authenticated
using (true);

create policy "Lectura pública clientes"
on public.clientes for select
to anon, authenticated
using (true);

create policy "Lectura pública pedidos"
on public.pedidos for select
to anon, authenticated
using (true);
