-- Rutas por puesto: los cursos de capacitación son obligatorios para todos los puestos y subroles.
-- Idempotente: no duplica ni pisa una ruta que ya exista para ese curso y destino.
insert into public.ruta_cursos (curso_id, puesto_id, obligatorio)
select c.id, p.id, true from public.cursos c cross join public.puestos p
where c.id in (
  'e53c3af0-f81a-4a01-8604-c2525d27d326'::uuid,
  'f928a96f-8136-4848-84e6-283de543bf0b'::uuid,
  'b2496c9c-792e-4395-8fa5-cd575aa2d644'::uuid,
  '9fe6df40-deab-4faa-8040-e0ecc8236963'::uuid,
  '6b54eb6c-d227-47ed-8717-9d6b6a2dbe62'::uuid,
  '392c63fd-382d-4643-8e37-96656a8b45e4'::uuid,
  '72e9fb9b-76fd-4d7e-80c5-9da430f7ba59'::uuid
)
on conflict do nothing;

insert into public.ruta_cursos (curso_id, subrol_id, obligatorio)
select c.id, s.id, true from public.cursos c cross join public.subroles s
where c.id in (
  'e53c3af0-f81a-4a01-8604-c2525d27d326'::uuid,
  'f928a96f-8136-4848-84e6-283de543bf0b'::uuid,
  'b2496c9c-792e-4395-8fa5-cd575aa2d644'::uuid,
  '9fe6df40-deab-4faa-8040-e0ecc8236963'::uuid,
  '6b54eb6c-d227-47ed-8717-9d6b6a2dbe62'::uuid,
  '392c63fd-382d-4643-8e37-96656a8b45e4'::uuid,
  '72e9fb9b-76fd-4d7e-80c5-9da430f7ba59'::uuid
)
on conflict do nothing;
