-- Generado por scripts/importar-examenes.mts a partir de contenido/examenes. No editar a mano.

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('1cf1aea3-4069-410b-84ac-766195e7a2c9'::uuid, $pea0$Examen final: Aranceles, becas y pagos$pea0$, 'integrador', '6b54eb6c-d227-47ed-8717-9d6b6a2dbe62'::uuid, 10, 80, 3,
        24, 20, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('4c3506a2-835f-4417-8d99-5e73da5aac23'::uuid, '1cf1aea3-4069-410b-84ac-766195e7a2c9'::uuid, '6b54eb6c-d227-47ed-8717-9d6b6a2dbe62'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid, 'opcion_multiple', $pea0$Un estudiante de grado en EDH va a cursar 5 materias en el semestre. ¿Qué paga?$pea0$, $pea0$En grado a distancia, de 4 a 6 materias se paga el semestre completo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid and not public.pregunta_en_uso('ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dd273e24-826e-4bfe-82e1-ed29eb7e231b'::uuid, $pea0$Un ticket del paquete de hasta 3.$pea0$, false, 1, $pea0$Ese paquete es de 1 a 3 materias.$pea0$, null::int, null),
  ('8834a4a5-ce43-4c0f-8c17-89bbb10aed24'::uuid, $pea0$La matrícula y el semestre completo: Ticket A más Ticket B.$pea0$, true, 2, $pea0$De 4 a 6 materias.$pea0$, null::int, null),
  ('6c236e91-1ea3-48ef-82a5-16cb0573bc6e'::uuid, $pea0$Solo la matrícula.$pea0$, false, 3, $pea0$También paga el cursado.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('33406d3d-9a82-40c6-8470-6245741f6f15'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene deuda de un período anterior y quiere pagar la matrícula actual. ¿Qué pasa con su pago?$pea0$, $pea0$Todo pago va primero a la deuda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '33406d3d-9a82-40c6-8470-6245741f6f15'::uuid and not public.pregunta_en_uso('33406d3d-9a82-40c6-8470-6245741f6f15'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '33406d3d-9a82-40c6-8470-6245741f6f15'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('60a10d42-bf26-4060-88f1-ec6760beac14'::uuid, $pea0$Se aplica a la matrícula actual.$pea0$, false, 1, $pea0$Con deuda no se paga lo actual.$pea0$, null::int, null),
  ('581b352c-5a1c-4da7-83ad-de0c92bf1caf'::uuid, $pea0$Se imputa primero a la deuda.$pea0$, true, 2, $pea0$Tiene que regularizar antes.$pea0$, null::int, null),
  ('8dca6943-9c59-4ef5-82cb-589bf3f1f61f'::uuid, $pea0$Se devuelve.$pea0$, false, 3, $pea0$Se imputa a la deuda.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('33406d3d-9a82-40c6-8470-6245741f6f15'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid, 'opcion_multiple', $pea0$Un estudiante pagó ayer y el ticket sigue pendiente. ¿Qué le decís?$pea0$, $pea0$El pago puede tardar 72 horas hábiles; el reclamo se hace pasado ese plazo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid and not public.pregunta_en_uso('57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('25feff47-ff1b-47e2-8a5c-27fdeba0a154'::uuid, $pea0$Que derivás como pago no imputado.$pea0$, false, 1, $pea0$Todavía no pasaron 72 horas hábiles.$pea0$, null::int, null),
  ('9ff07506-fe8d-4ac0-8bac-07caa5f6a896'::uuid, $pea0$Que puede tardar hasta 72 horas hábiles en acreditarse.$pea0$, true, 2, $pea0$Después, si sigue, se reclama con el comprobante.$pea0$, null::int, null),
  ('cf00d667-f983-45cb-8460-b8e4ea6c5019'::uuid, $pea0$Que pague de nuevo.$pea0$, false, 3, $pea0$Podría pagar dos veces.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid, 'opcion_multiple', $pea0$Un estudiante pide que le devuelvan la matrícula porque cambió de opinión. ¿Qué le decís?$pea0$, $pea0$No hay reintegro habitual y la matrícula no se devuelve.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid and not public.pregunta_en_uso('8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6706481d-579a-4472-8e83-0751fa8485cc'::uuid, $pea0$Que se la devolvés si pide la baja.$pea0$, false, 1, $pea0$La matrícula no se reintegra.$pea0$, null::int, null),
  ('ac4bbb10-e226-4f15-8aa1-5b4d0d8e51d8'::uuid, $pea0$Que la matrícula no es reintegrable y escuchás su situación.$pea0$, true, 2, $pea0$Cambiar de opinión no justifica un reintegro.$pea0$, null::int, null),
  ('bf1f6c2d-7931-44c8-88e8-b28b7c6b3d08'::uuid, $pea0$Que la anulás desde la botonera.$pea0$, false, 3, $pea0$No se ofrecen anulaciones como solución.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c8ae3798-6378-481f-82b3-b4c18989358f'::uuid, 'opcion_multiple', $pea0$Una ingresante pagó matrícula y Ticket A, no aprobó materias y no se pudo adaptar. ¿Qué le ofrecés?$pea0$, $pea0$La Garantía de Adaptación es para ingresantes sin materias aprobadas, hasta 2 años del ingreso.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c8ae3798-6378-481f-82b3-b4c18989358f'::uuid and not public.pregunta_en_uso('c8ae3798-6378-481f-82b3-b4c18989358f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c8ae3798-6378-481f-82b3-b4c18989358f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2fd12e02-3817-4b7a-80b6-99215c85051f'::uuid, $pea0$Un reintegro.$pea0$, false, 1, $pea0$No es la gestión que corresponde.$pea0$, null::int, null),
  ('08b5193f-16e9-4bc1-8317-3dd899d09b4b'::uuid, $pea0$La Garantía de Adaptación, que pide ella desde el Portal.$pea0$, true, 2, $pea0$Reinicia la carrera con lo pagado a favor, una sola vez.$pea0$, null::int, null),
  ('1df2164c-7c28-4ebf-8dc0-ced8bcb3959b'::uuid, $pea0$Nada: pierde lo pagado.$pea0$, false, 3, $pea0$La garantía existe para estos casos.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c8ae3798-6378-481f-82b3-b4c18989358f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid, 'verdadero_falso', $pea0$El asesor puede pedir la Garantía de Adaptación impersonando al estudiante.$pea0$, $pea0$La autogestión es exclusiva del estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid and not public.pregunta_en_uso('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2751e5bf-fd51-4c92-8c86-bc201b1c22fe'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('7e358e08-83ea-4450-8dc8-752396b8e985'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere darse de baja. ¿Qué es lo primero?$pea0$, $pea0$En una baja: escuchar, ofrecer alternativas y derivar a Grupo de Riesgo sin prometer.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid and not public.pregunta_en_uso('4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a7dee2c0-f24d-468a-8fa7-a4163e51ee19'::uuid, $pea0$Escuchar el motivo y ofrecer alternativas, sin insistir.$pea0$, true, 1, $pea0$Después se deriva a Grupo de Riesgo si sigue.$pea0$, null::int, null),
  ('92b608bf-4850-4f2f-8fe4-84619bde48e1'::uuid, $pea0$Prometerle un reintegro para que se quede.$pea0$, false, 2, $pea0$No se prometen reintegros.$pea0$, null::int, null),
  ('49107f13-bdf3-4727-831c-e7eec0fae4d3'::uuid, $pea0$Cerrar el legajo.$pea0$, false, 3, $pea0$No es lo que corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('552b5625-a6ba-4c9d-80af-25ffc60d9afa'::uuid, 'formulario', $pea0$Un estudiante pagó hace dos días hábiles y el ticket sigue pendiente en Pago Electrónico. Completá cómo lo gestionás.$pea0$, $pea0$El pago no imputado se reclama pasadas 72 horas hábiles y va a SOPER según el medio de pago; tarda 3 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Desde cuándo se puede reclamar (horas hábiles desde la fecha real de pago)"},{"id":"c2","tipo":"select","etiqueta":"Área a la que se deriva el pago no imputado","opciones":["SOPER","Cobranzas","Tesorería","Grupo de Riesgo"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo de respuesta (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["72","72 horas","72 horas hábiles"],"c2":["SOPER"],"c3":["3","tres"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '552b5625-a6ba-4c9d-80af-25ffc60d9afa'::uuid and not public.pregunta_en_uso('552b5625-a6ba-4c9d-80af-25ffc60d9afa'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c41a7acb-ca7c-48a5-8cd9-e339e6060786'::uuid, 'ordenar', $pea0$Un ingresante quiere la Garantía de Adaptación y además pasarse a otra carrera. Ordená la gestión manual.$pea0$, $pea0$Con pase o con varios legajos la gestión es manual: primero se valida, se carga a N2 y se aplica la garantía antes del pase, nunca al revés.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c41a7acb-ca7c-48a5-8cd9-e339e6060786'::uuid and not public.pregunta_en_uso('c41a7acb-ca7c-48a5-8cd9-e339e6060786'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c41a7acb-ca7c-48a5-8cd9-e339e6060786'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1ec420d9-61b7-41c3-81f8-addd49b4258c'::uuid, $pea0$Validar que no tenga deuda ni saldo a favor de más de $10, que el CAU esté activo y que no tenga tickets del período$pea0$, false, 1, null, 1::int, null),
  ('a2860828-f9f2-4c4e-8c0f-09f17c442b0a'::uuid, $pea0$Cargar el ticket a N2$pea0$, false, 2, null, 2::int, null),
  ('1cc383f2-b4b4-47f7-8bfe-89f9c4619364'::uuid, $pea0$Aplicar la Garantía de Adaptación$pea0$, false, 3, null, 3::int, null),
  ('33ae391d-0f5c-405c-8cdf-9d4b532376b7'::uuid, $pea0$Gestionar el pase de carrera$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c41a7acb-ca7c-48a5-8cd9-e339e6060786'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('4f39ad5b-f269-4aed-8de1-554c51163fa4'::uuid, 'clasificar', $pea0$¿A qué área derivás cada caso?$pea0$, $pea0$Traspaso por pago imputado por error: SOPER. Ticket que no se genera: Cobranzas. Libre deuda con error: Tesorería. Reintegro asociado a una baja: Grupo de Riesgo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["SOPER","Cobranzas","Tesorería","Grupo de Riesgo"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4f39ad5b-f269-4aed-8de1-554c51163fa4'::uuid and not public.pregunta_en_uso('4f39ad5b-f269-4aed-8de1-554c51163fa4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4f39ad5b-f269-4aed-8de1-554c51163fa4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('eb5f9491-144a-4116-84db-8fcd70750a56'::uuid, $pea0$Pago acreditado que quedó en un legajo viejo$pea0$, false, 1, null, null::int, $pea0$SOPER$pea0$),
  ('9798a20f-2fbe-4166-8de0-7d591183b879'::uuid, $pea0$El Portal no genera el ticket de una materia extra$pea0$, false, 2, null, null::int, $pea0$Cobranzas$pea0$),
  ('b91c492c-60ec-46ed-8c17-17d87fc6a182'::uuid, $pea0$El botón de libre deuda informa deuda, pero no hay deuda$pea0$, false, 3, null, null::int, $pea0$Tesorería$pea0$),
  ('f16512c9-83d3-4d8b-87b9-8f0a812eb83e'::uuid, $pea0$Pide la baja y un reintegro por motivos personales$pea0$, false, 4, null, null::int, $pea0$Grupo de Riesgo$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4f39ad5b-f269-4aed-8de1-554c51163fa4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d9313963-d10e-4549-8762-3b54ddba89c9'::uuid, 'opcion_multiple', $pea0$Una estudiante pide anular un pago que hizo con Mobbex en una cuota hace tres horas. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Salvo en el pago duplicado, anular un pago genera deuda y Cobranzas da de baja administrativa el legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd9313963-d10e-4549-8762-3b54ddba89c9'::uuid and not public.pregunta_en_uso('d9313963-d10e-4549-8762-3b54ddba89c9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd9313963-d10e-4549-8762-3b54ddba89c9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('25e92507-eb4f-411f-8441-b224058164a6'::uuid, $pea0$Antes de las 18 h del mismo día, el pago se anula y no aparece en el resumen.$pea0$, true, 1, null, null::int, null),
  ('d2d5a495-5b45-4503-88c4-f2c273d2dec4'::uuid, $pea0$Anularlo genera deuda, porque el arancel ya está facturado.$pea0$, true, 2, null, null::int, null),
  ('5f0e3f54-7ee9-4c36-8210-ec64afe442d3'::uuid, $pea0$Pierde el descuento por medio de pago.$pea0$, true, 3, null, null::int, null),
  ('95ed1bc7-b6b2-43c3-8a55-354723ad15c3'::uuid, $pea0$Pasadas las 48 horas también se anula, con una nota de crédito.$pea0$, false, 4, $pea0$Pasadas las 48 horas no es anulación: corresponde un Riesgo de Baja.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d9313963-d10e-4549-8762-3b54ddba89c9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d58471e1-73bf-4078-8962-c21182d210cd'::uuid, 'formulario', $pea0$Un estudiante de grado en ED pagó Ticket A y Ticket B y no cursó ninguna materia. Terminó el semestre. Completá.$pea0$, $pea0$En ED y EDH se reconocen los aranceles de cursado, nunca la matrícula. Solo se deriva si una falla impide hacerlo desde el botón.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Cuánto del cursado se le puede reconocer","opciones":["hasta el 40 % del Ticket B","hasta el 50 %","hasta el 100 % del cursado"]},{"id":"c2","tipo":"select","etiqueta":"¿Se reconoce la matrícula?","opciones":["Sí","No"]},{"id":"c3","tipo":"select","etiqueta":"Desde dónde lo pide","opciones":["El botón de nota de crédito por período no cursado","Un ticket a SOPER","Un correo a Cobranzas"]}]}$pea0$::jsonb, $pea0${"c1":["hasta el 100 % del cursado"],"c2":["No"],"c3":["El botón de nota de crédito por período no cursado"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd58471e1-73bf-4078-8962-c21182d210cd'::uuid and not public.pregunta_en_uso('d58471e1-73bf-4078-8962-c21182d210cd'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid, 'opcion_multiple', $pea0$Una estudiante tiene el beneficio familiar y le otorgan una beca. ¿Qué pasa?$pea0$, $pea0$Una beca y un beneficio no se acumulan: se aplica el que más conviene.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid and not public.pregunta_en_uso('ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ffddc50e-d07a-4442-8397-19ff9a247ca3'::uuid, $pea0$Se suman los dos descuentos.$pea0$, false, 1, $pea0$Becas y beneficios no se suman.$pea0$, null::int, null),
  ('4aeefdb8-48e1-4e71-82f0-b3812eaa47cc'::uuid, $pea0$Se aplica el que más le conviene.$pea0$, true, 2, $pea0$Becas confirma cuál queda.$pea0$, null::int, null),
  ('570bc8ed-9ffe-4dee-8f1f-a1dbd92dc70a'::uuid, $pea0$Pierde los dos.$pea0$, false, 3, $pea0$Se aplica uno.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid, 'opcion_multiple', $pea0$Una postulación a beca llegó completa. ¿Qué hacés?$pea0$, $pea0$Completa, se deriva a Becas sin tocar el formulario; incompleta, se cierra y la pide de nuevo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid and not public.pregunta_en_uso('94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('bf584ad2-7f81-4676-8da6-173df1ee320a'::uuid, $pea0$La corregís antes de derivarla.$pea0$, false, 1, $pea0$No se toca el formulario.$pea0$, null::int, null),
  ('4381263e-45e4-4db9-8f0c-f9d3e80f1c69'::uuid, $pea0$La derivás a Becas sin tocar el formulario.$pea0$, true, 2, $pea0$El ticket se crea solo.$pea0$, null::int, null),
  ('440c1a68-9433-44da-830b-b23c98226d52'::uuid, $pea0$Le pedís que la vuelva a mandar.$pea0$, false, 3, $pea0$Eso es si está incompleta.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid, 'verdadero_falso', $pea0$Las becas son retroactivas al inicio del semestre.$pea0$, $pea0$Becas y beneficios duran un semestre y no son retroactivos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid and not public.pregunta_en_uso('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8bd075f1-d096-41b6-8f8e-baeaff84f98b'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('0d13a145-9f6f-4c0a-8eb7-5a63676f5265'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid, 'opcion_multiple', $pea0$Un estudiante con promedio 9 tiene una sola materia para recibirse. ¿Qué beneficio le corresponde?$pea0$, $pea0$Persistencia: 30 % del arancel, promedio 8 y 1 o 2 materias por cursar, una vez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid and not public.pregunta_en_uso('2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9c253261-78e3-4d4e-8ebd-00cfcaadc584'::uuid, $pea0$Beca de mejor promedio.$pea0$, false, 1, $pea0$No es el caso.$pea0$, null::int, null),
  ('db3df435-6742-46ec-8453-0d6cc822e75a'::uuid, $pea0$Persistencia a la graduación: 30 % del arancel, una sola vez.$pea0$, true, 2, $pea0$Lo pide en el Portal.$pea0$, null::int, null),
  ('03e1fccf-9403-4889-8ca6-1a7afc8dbdb4'::uuid, $pea0$Ninguno.$pea0$, false, 3, $pea0$Cumple los requisitos de persistencia.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3093d264-e25d-4002-8470-c22705b0086c'::uuid, 'opcion_multiple', $pea0$¿Qué piden las becas de ayuda económica?$pea0$, $pea0$Ayuda económica: promedio 8, 2 aprobadas y vulnerabilidad comprobable.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3093d264-e25d-4002-8470-c22705b0086c'::uuid and not public.pregunta_en_uso('3093d264-e25d-4002-8470-c22705b0086c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3093d264-e25d-4002-8470-c22705b0086c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fecb367c-8bc8-4943-8ca2-416d39ac7f74'::uuid, $pea0$Promedio 8, 2 materias aprobadas y vulnerabilidad comprobable.$pea0$, true, 1, $pea0$Son del 50 % o del 70 %.$pea0$, null::int, null),
  ('cb46fb9b-b966-48a3-80f9-d80e3ffb0be5'::uuid, $pea0$Solo un certificado de ingresos.$pea0$, false, 2, $pea0$Piden también rendimiento académico.$pea0$, null::int, null),
  ('894d5544-55c9-4e59-8292-8b7bf32db27d'::uuid, $pea0$Ser ingresante.$pea0$, false, 3, $pea0$Piden 2 materias aprobadas.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3093d264-e25d-4002-8470-c22705b0086c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('139c9f1d-c27e-44b6-848d-feaaefc43dee'::uuid, 'clasificar', $pea0$¿Qué es cada caso: beca o beneficio?$pea0$, $pea0$La beca se otorga por mérito; el beneficio, por una situación o cualidad del estudiante, sin mirar lo académico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Beca","Beneficio"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '139c9f1d-c27e-44b6-848d-feaaefc43dee'::uuid and not public.pregunta_en_uso('139c9f1d-c27e-44b6-848d-feaaefc43dee'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '139c9f1d-c27e-44b6-848d-feaaefc43dee'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('96e36f63-a587-4a02-8ef4-eb8bc285ce8e'::uuid, $pea0$Talentos en situación vulnerable$pea0$, false, 1, null, null::int, $pea0$Beca$pea0$),
  ('fee90dad-5bd5-411c-882e-62284f316e47'::uuid, $pea0$Alto rendimiento$pea0$, false, 2, null, null::int, $pea0$Beca$pea0$),
  ('6ff11b8b-536b-4e19-8cea-feb743223128'::uuid, $pea0$Familiar directo cursando a la vez$pea0$, false, 3, null, null::int, $pea0$Beneficio$pea0$),
  ('cef6f344-5147-44a8-8b52-932b5a837aaf'::uuid, $pea0$Segunda carrera$pea0$, false, 4, null, null::int, $pea0$Beneficio$pea0$),
  ('a4a22729-fb8a-471d-85aa-2642efd63f4e'::uuid, $pea0$Persistencia a la graduación$pea0$, false, 5, null, null::int, $pea0$Beneficio$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('139c9f1d-c27e-44b6-848d-feaaefc43dee'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('01b9b241-6f57-4941-8f44-a6a908f7bf83'::uuid, 'formulario', $pea0$Un estudiante con promedio 8,5 y dos materias por cursar pregunta por el beneficio de persistencia sobre los aranceles. Completá.$pea0$, $pea0$Es un 30 % sobre el arancel, lo pide el propio estudiante en el Portal y se aplica una sola vez en toda la carrera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Porcentaje sobre el arancel"},{"id":"c2","tipo":"select","etiqueta":"Quién lo pide","opciones":["El estudiante desde su Portal","El asesor con el botón de imitar","Becas por HubSpot"]},{"id":"c3","tipo":"select","etiqueta":"Cuántas veces en la carrera","opciones":["Una sola vez","Una por semestre","Sin límite"]}]}$pea0$::jsonb, $pea0${"c1":["30","30 %","30%"],"c2":["El estudiante desde su Portal"],"c3":["Una sola vez"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '01b9b241-6f57-4941-8f44-a6a908f7bf83'::uuid and not public.pregunta_en_uso('01b9b241-6f57-4941-8f44-a6a908f7bf83'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('0fbb6ecb-068c-460a-8dd4-73e9d7c20027'::uuid, 'ordenar', $pea0$Llega un ticket de "Solicitud de beca" desde el formulario de La Nube. Ordená lo que hacés.$pea0$, $pea0$Si ya está aplicada, se resuelve en el momento. Si falta documentación, se cierra con un comentario público que indica qué corregir.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0fbb6ecb-068c-460a-8dd4-73e9d7c20027'::uuid and not public.pregunta_en_uso('0fbb6ecb-068c-460a-8dd4-73e9d7c20027'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0fbb6ecb-068c-460a-8dd4-73e9d7c20027'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('18337438-f24c-4a3d-810f-2836b8a0ee5b'::uuid, $pea0$Mirar en el listado de becas de SGU si ya está aplicada$pea0$, false, 1, null, 1::int, null),
  ('a0e3d419-e5a4-4f50-8527-ca51dcbbd60e'::uuid, $pea0$Revisar la documentación y los requisitos académicos$pea0$, false, 2, null, 2::int, null),
  ('b8136818-0f69-43b3-8da8-83df640e65b9'::uuid, $pea0$Si está todo bien, derivar a Becas completando solo la nota interna$pea0$, false, 3, null, 3::int, null),
  ('7b5e906a-adaf-4eff-810a-02dabbe04106'::uuid, $pea0$Becas da la respuesta final$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0fbb6ecb-068c-460a-8dd4-73e9d7c20027'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e19ffd07-cf58-40bb-8486-1a9012ba29e1'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de todas las becas? Marcá todas las correctas.$pea0$, $pea0$Primero se aplica la beca y después la promoción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e19ffd07-cf58-40bb-8486-1a9012ba29e1'::uuid and not public.pregunta_en_uso('e19ffd07-cf58-40bb-8486-1a9012ba29e1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e19ffd07-cf58-40bb-8486-1a9012ba29e1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6fae8cf7-5eb8-4d0c-8953-73d6dbd314f0'::uuid, $pea0$Valen por un semestre y se renuevan a pedido del estudiante.$pea0$, true, 1, null, null::int, null),
  ('5f50b7e7-c748-4819-8abe-dce509a6d7ab'::uuid, $pea0$No son retroactivas.$pea0$, true, 2, null, null::int, null),
  ('fe38520b-6675-4d1b-8d65-548e028bd092'::uuid, $pea0$Se pueden sumar con una promoción.$pea0$, true, 3, null, null::int, null),
  ('f3710dee-6947-4f81-8c19-2669dbd4ee5a'::uuid, $pea0$Se suman con un beneficio.$pea0$, false, 4, $pea0$No se suman: se aplica el que más conviene.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e19ffd07-cf58-40bb-8486-1a9012ba29e1'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, $pea0$Examen final: Cursado y modalidades$pea0$, 'integrador', 'f928a96f-8136-4848-84e6-283de543bf0b'::uuid, 10, 80, 3,
        24, 20, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('8938ff3e-818d-489f-815d-24c136ba9772'::uuid, '6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, 'f928a96f-8136-4848-84e6-283de543bf0b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid, 'opcion_multiple', $pea0$Una ingresante quiere rendir su primer parcial virtual desde el celular porque no tiene computadora. ¿Qué le decís?$pea0$, $pea0$Para rendir virtual hace falta una notebook que cumpla los requisitos; tablet y celular no sirven.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid and not public.pregunta_en_uso('216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7b9a25e2-3f2f-46c1-8a0a-a5f3bf209933'::uuid, $pea0$Que puede rendir desde el celular si tiene buena conexión.$pea0$, false, 1, $pea0$El celular no cumple los requisitos para rendir virtual.$pea0$, null::int, null),
  ('b94e7426-7155-43f0-81f7-314b03557a1b'::uuid, $pea0$Que para rendir virtual necesita una notebook con cámara, micrófono y el sistema mínimo.$pea0$, true, 2, $pea0$Tablet y celular no sirven.$pea0$, null::int, null),
  ('de4c2499-b4e9-4c2c-8486-6cdfad770892'::uuid, $pea0$Que pida una excepción a la Universidad.$pea0$, false, 3, $pea0$No hay excepción: es un requisito del equipo.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3d619862-2725-46d7-841e-fcf9f33f0527'::uuid, 'opcion_multiple', $pea0$Un estudiante cargó su documentación en Digital Admin hace dos días hábiles y no la ve en Documentos Digitales. ¿Qué hacés?$pea0$, $pea0$Lo cargado en Digital Admin puede tardar hasta 7 días hábiles en verse en Documentos Digitales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3d619862-2725-46d7-841e-fcf9f33f0527'::uuid and not public.pregunta_en_uso('3d619862-2725-46d7-841e-fcf9f33f0527'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3d619862-2725-46d7-841e-fcf9f33f0527'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4878959e-81be-4eea-88fb-53df4eff5516'::uuid, $pea0$Derivás el caso porque la carga falló.$pea0$, false, 1, $pea0$Todavía está dentro del plazo.$pea0$, null::int, null),
  ('471873f9-92f4-4ca8-89c9-92c7ed8940ab'::uuid, $pea0$Le pedís que la mande por mail.$pea0$, false, 2, $pea0$Se carga en Digital Admin, no por mail.$pea0$, null::int, null),
  ('73f6c845-fff7-4198-86cb-5c2b2100baf3'::uuid, $pea0$Le explicás que puede tardar hasta 7 días hábiles en verse.$pea0$, true, 3, $pea0$Pasado ese plazo, recién se revisa.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3d619862-2725-46d7-841e-fcf9f33f0527'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid, 'opcion_multiple', $pea0$Una aspirante de 35 años sin el secundario terminado aprobó hasta segundo año. ¿Puede ingresar por el régimen de mayores de 25?$pea0$, $pea0$El régimen de mayores de 25 exige el ciclo básico del secundario aprobado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid and not public.pregunta_en_uso('671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c633fae4-1063-415f-8edb-4626b61a9347'::uuid, $pea0$Sí, porque tiene más de 25 años.$pea0$, false, 1, $pea0$La edad sola no alcanza.$pea0$, null::int, null),
  ('2cd1f876-d8d5-4f72-8183-a1ab4aac625d'::uuid, $pea0$No, porque necesita el ciclo básico aprobado: los tres primeros años.$pea0$, true, 2, $pea0$Es un requisito indispensable.$pea0$, null::int, null),
  ('26d9ab92-b86c-4ae7-8c64-db7c6da8b880'::uuid, $pea0$Sí, si presenta un CV con experiencia.$pea0$, false, 3, $pea0$El CV no reemplaza el ciclo básico.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid, 'verdadero_falso', $pea0$Con cinco o más materias aprobadas en el legajo, el estudiante queda eximido de Universitarios 21.$pea0$, $pea0$Con 5 o más aprobadas en el legajo queda eximido de las dos materias.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid and not public.pregunta_en_uso('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dbefdfce-0dc8-4f1a-8daa-384bb9840c59'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('b3194b5d-c001-466d-8d7d-23bf48cbcc2d'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid, 'opcion_multiple', $pea0$Un estudiante perdió el DNI y tiene que completar el legajo. ¿Qué puede presentar mientras tanto?$pea0$, $pea0$Con el DNI perdido o robado, presenta el comprobante del trámite y después el DNI definitivo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid and not public.pregunta_en_uso('47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a142c112-7df5-4423-8107-544ae5c0e22a'::uuid, $pea0$El comprobante del trámite del nuevo DNI, y después el definitivo.$pea0$, true, 1, $pea0$Sirve de forma provisoria.$pea0$, null::int, null),
  ('246d2eb5-1b5d-4ad1-852a-b0d702544ab6'::uuid, $pea0$La foto del DNI de Mi Argentina.$pea0$, false, 2, $pea0$No trae el lugar de nacimiento.$pea0$, null::int, null),
  ('3c28fc7f-2401-4c1b-8e3f-e484980cd0f3'::uuid, $pea0$Nada: tiene que esperar el DNI nuevo.$pea0$, false, 3, $pea0$Puede presentar el comprobante del trámite.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d66569c7-6c72-46e6-89e2-96233999afba'::uuid, 'formulario', $pea0$Un ingresante de grado todavía no tiene el analítico del secundario. Completá lo que le explicás.$pea0$, $pea0$En grado hay un año y medio para completar el legajo; si no, no se reinscribe al 4.º período. En pregrado, 1 año y el 3.º período.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué presenta mientras tanto","opciones":["Una constancia de título en trámite que diga que no adeuda materias","Una declaración jurada","Nada, alcanza con el DNI"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo para completar el legajo en grado (años)"},{"id":"c3","tipo":"texto","etiqueta":"Si no lo completa, no se reinscribe al período número"}]}$pea0$::jsonb, $pea0${"c1":["Una constancia de título en trámite que diga que no adeuda materias"],"c2":["1,5","1.5","un año y medio","1 año y medio"],"c3":["4","4.º","cuarto"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd66569c7-6c72-46e6-89e2-96233999afba'::uuid and not public.pregunta_en_uso('d66569c7-6c72-46e6-89e2-96233999afba'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('0a3aecf5-3533-497f-8711-c2a6d4c1e159'::uuid, 'opcion_multiple', $pea0$Una estudiante carga su documentación en Digital Admin. ¿Qué le van a rechazar? Marcá todas las que se rechazan.$pea0$, $pea0$Desde que la carga, puede tardar hasta 7 días hábiles en verse en Documentos Digitales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0a3aecf5-3533-497f-8711-c2a6d4c1e159'::uuid and not public.pregunta_en_uso('0a3aecf5-3533-497f-8711-c2a6d4c1e159'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0a3aecf5-3533-497f-8711-c2a6d4c1e159'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ad4c35a8-2c7a-428f-8530-449c3c814c8a'::uuid, $pea0$El DNI descargado de Mi Argentina.$pea0$, true, 1, $pea0$No tiene el lugar de nacimiento.$pea0$, null::int, null),
  ('d63da437-541c-4af1-8f26-5e51854ff8e5'::uuid, $pea0$Un certificado de buena salud en lugar de la ficha médica.$pea0$, true, 2, $pea0$Solo vale el modelo oficial, firmado por un profesional matriculado.$pea0$, null::int, null),
  ('00a99ea3-300d-448b-82a2-f1f6b5f625da'::uuid, $pea0$Un título secundario sin legalizar.$pea0$, true, 3, $pea0$Va legalizado por el ministerio, la institución y la Universidad.$pea0$, null::int, null),
  ('fc6cafa4-6de4-46a5-81b5-820a03732c64'::uuid, $pea0$Una foto color, de frente y con fondo liso.$pea0$, false, 4, $pea0$Es la foto que se pide.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0a3aecf5-3533-497f-8711-c2a6d4c1e159'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3de4e45e-877c-4a6c-8601-aaf0ca3f0579'::uuid, 'clasificar', $pea0$¿Quién puede certificar las copias de la documentación?$pea0$, $pea0$Certifican el CAU o la sede, un juez de paz, el registro civil o un escribano público. La secretaría del juzgado no sirve.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí puede","No puede"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3de4e45e-877c-4a6c-8601-aaf0ca3f0579'::uuid and not public.pregunta_en_uso('3de4e45e-877c-4a6c-8601-aaf0ca3f0579'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3de4e45e-877c-4a6c-8601-aaf0ca3f0579'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('425e0999-f573-4452-8ac2-3c7338be92b3'::uuid, $pea0$Personal autorizado del CAU$pea0$, false, 1, null, null::int, $pea0$Sí puede$pea0$),
  ('3af5ab52-bbe4-405d-84b4-f9d68637e47e'::uuid, $pea0$Un juez de paz$pea0$, false, 2, null, null::int, $pea0$Sí puede$pea0$),
  ('02ac6339-395d-48e9-8622-865a59d520a5'::uuid, $pea0$Un escribano público$pea0$, false, 3, null, null::int, $pea0$Sí puede$pea0$),
  ('51817cec-c5e6-4297-8039-80c41ab64813'::uuid, $pea0$La secretaría de un juzgado$pea0$, false, 4, null, null::int, $pea0$No puede$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3de4e45e-877c-4a6c-8601-aaf0ca3f0579'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ce42833d-3cf1-438d-8fef-c916932dde59'::uuid, 'opcion_multiple', $pea0$Una estudiante de PD pregunta si tiene que inscribirse a los parciales. ¿Qué le decís?$pea0$, $pea0$En PD los parciales son automáticos; en ED y EDH requieren inscripción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ce42833d-3cf1-438d-8fef-c916932dde59'::uuid and not public.pregunta_en_uso('ce42833d-3cf1-438d-8fef-c916932dde59'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ce42833d-3cf1-438d-8fef-c916932dde59'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fc0326de-74b5-485c-8741-fe541465e0c3'::uuid, $pea0$Sí, en la primera semana de cursado.$pea0$, false, 1, $pea0$Eso es para ED y EDH.$pea0$, null::int, null),
  ('3e59b8ab-45fb-4835-8a69-4c2d70661330'::uuid, $pea0$No: en PD los parciales son automáticos.$pea0$, true, 2, $pea0$Sí se inscribe a recuperatorios, integradores y finales.$pea0$, null::int, null),
  ('9574f6b3-eb81-4293-87b3-729a20301cfc'::uuid, $pea0$Sí, hasta 24 horas antes.$pea0$, false, 3, $pea0$En PD no se inscribe a los parciales.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ce42833d-3cf1-438d-8fef-c916932dde59'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid, 'opcion_multiple', $pea0$¿En qué modalidad se rinde el EFIP?$pea0$, $pea0$El EFIP es para carreras de grado en ED y EDH; en PD sigue la Defensa Oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid and not public.pregunta_en_uso('1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a190ff2b-7358-454a-8a45-f3b27263b319'::uuid, $pea0$Solo en PD.$pea0$, false, 1, $pea0$En PD sigue la Defensa Oral.$pea0$, null::int, null),
  ('41b048d1-7313-4b0d-8da8-d470ed031c3e'::uuid, $pea0$En ED y EDH, en carreras de grado.$pea0$, true, 2, $pea0$En PD no hay EFIP.$pea0$, null::int, null),
  ('c9282d08-f211-41b2-8667-6cc9b124c957'::uuid, $pea0$En todas las modalidades.$pea0$, false, 3, $pea0$Solo en grado a distancia.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid, 'opcion_multiple', $pea0$Un estudiante pide cambiar de CAU pero tiene un final anotado para la semana que viene. ¿Qué hacés?$pea0$, $pea0$Para cambiar de CAU no puede tener deuda ni un final anotado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid and not public.pregunta_en_uso('2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e155e1e1-8d09-4675-89ea-ee88cb3bf816'::uuid, $pea0$Cargás el ticket igual.$pea0$, false, 1, $pea0$Con un final anotado no se puede.$pea0$, null::int, null),
  ('08916685-ccdb-4358-8c1b-ee3565c1061b'::uuid, $pea0$Le explicás que primero rinde o se baja de la mesa, y después pide el cambio.$pea0$, true, 2, $pea0$Es un requisito del cambio de CAU.$pea0$, null::int, null),
  ('959bce65-49ff-46a9-84c2-202529df3d88'::uuid, $pea0$Le decís que el cambio no le afecta el final.$pea0$, false, 3, $pea0$No se pide con un final anotado.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid, 'verdadero_falso', $pea0$En EDH se exige el 75 % de asistencia.$pea0$, $pea0$EDH es todo en la plataforma y no tiene asistencia; ED y PD sí exigen 75 %.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid and not public.pregunta_en_uso('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('01410fcb-fad6-4061-8086-36505beb9a4e'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('01b8d52e-93de-403a-8306-fcbbafa25acf'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('805d5c7f-5402-4cae-8012-14b37802df19'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene un dato mal en su legajo. ¿Cómo se corrige?$pea0$, $pea0$Los datos se corrigen con la copia del DNI físico, a Gestiones N2.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '805d5c7f-5402-4cae-8012-14b37802df19'::uuid and not public.pregunta_en_uso('805d5c7f-5402-4cae-8012-14b37802df19'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '805d5c7f-5402-4cae-8012-14b37802df19'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('aaa93979-1368-4422-8e34-3dde996862c5'::uuid, $pea0$Lo cambia él desde el Portal.$pea0$, false, 1, $pea0$Se corrige con documentación.$pea0$, null::int, null),
  ('409deb32-08eb-4d4d-82d4-6060b1020c98'::uuid, $pea0$Con la copia del DNI físico, a Gestiones N2.$pea0$, true, 2, $pea0$Se corrige todo el registro de una vez.$pea0$, null::int, null),
  ('31352bff-0721-46cc-8216-0d9a13305ca6'::uuid, $pea0$Con una captura del DNI de Mi Argentina.$pea0$, false, 3, $pea0$Se pide la copia del DNI físico.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('805d5c7f-5402-4cae-8012-14b37802df19'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('499d23e4-8f84-44e0-820d-63fbddc279b5'::uuid, 'clasificar', $pea0$¿A qué modalidad corresponde cada característica?$pea0$, $pea0$ED combina Canvas con encuentros en el CAU; EDH es todo virtual; PD es presencial y su final suma una instancia oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["EDH","ED","PD"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '499d23e4-8f84-44e0-820d-63fbddc279b5'::uuid and not public.pregunta_en_uso('499d23e4-8f84-44e0-820d-63fbddc279b5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '499d23e4-8f84-44e0-820d-63fbddc279b5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b29aacee-06ff-4ba5-874b-def390f418ac'::uuid, $pea0$Todo el cursado en la plataforma, sin asistencia$pea0$, false, 1, null, null::int, $pea0$EDH$pea0$),
  ('89a37990-90c8-459a-849c-fb5b132ce793'::uuid, $pea0$4 encuentros obligatorios en el CAU por materia$pea0$, false, 2, null, null::int, $pea0$ED$pea0$),
  ('a57c5390-870b-47c3-8642-de1122aa20cf'::uuid, $pea0$Telepresencia con tutores dinamizadores en el CAU$pea0$, false, 3, null, null::int, $pea0$PD$pea0$),
  ('50bb43a3-035a-400d-83ce-d31cfc6218fa'::uuid, $pea0$Final escrito online más instancia oral$pea0$, false, 4, null, null::int, $pea0$PD$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('499d23e4-8f84-44e0-820d-63fbddc279b5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('2f432dd3-2a96-4711-8080-7912d843b48c'::uuid, 'formulario', $pea0$Un estudiante quiere cambiar de CAU. Completá la gestión.$pea0$, $pea0$Antes, revisá que no tenga deuda ni un final pedido y que su carrera se dicte en el CAU de destino. No se puede pasar a un CAU Social.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área a la que va el ticket","opciones":["Gestiones N2","Trámites","Operativo SOA","SOPER"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Cambio de CAU","Cambio de carrera","Cambio de modalidad"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Gestiones N2"],"c2":["Cambio de CAU"],"c3":["3","tres"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2f432dd3-2a96-4711-8080-7912d843b48c'::uuid and not public.pregunta_en_uso('2f432dd3-2a96-4711-8080-7912d843b48c'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c40bb50d-20d0-4531-8f2f-01685c5fd069'::uuid, 'ordenar', $pea0$Un estudiante pide corregir su apellido en el legajo. Ordená la gestión.$pea0$, $pea0$El DNI de Mi Argentina no sirve. Si a un campo no le corresponde cambio, va "S/D".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c40bb50d-20d0-4531-8f2f-01685c5fd069'::uuid and not public.pregunta_en_uso('c40bb50d-20d0-4531-8f2f-01685c5fd069'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c40bb50d-20d0-4531-8f2f-01685c5fd069'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6f590d05-f127-412c-81c3-56affa1ec6f8'::uuid, $pea0$Verificar si ya mandó la copia del DNI físico, frente y dorso$pea0$, false, 1, null, 1::int, null),
  ('dbda1686-3079-4429-8c58-cfda43e33111'::uuid, $pea0$Si no la mandó, pedírsela$pea0$, false, 2, null, 2::int, null),
  ('95d5ab24-1680-4519-86b6-be76d9bf7290'::uuid, $pea0$Cargar el ticket a Gestiones N2 como "Modificación de datos en el legajo"$pea0$, false, 3, null, 3::int, null),
  ('c25b8a87-a670-4c8e-8e9b-56d88644ab32'::uuid, $pea0$Se corrigen todos los datos que figuran en el DNI, no solo el que pidió$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c40bb50d-20d0-4531-8f2f-01685c5fd069'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid, 'opcion_multiple', $pea0$Un estudiante promocionó una materia pero tiene pendiente la correlativa anterior. ¿Qué pasa?$pea0$, $pea0$Con una correlativa pendiente, tiene 60 días para aprobarla; si no, la materia queda Regular.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid and not public.pregunta_en_uso('4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0d619108-7760-45ea-893a-b5b2bc5548d3'::uuid, $pea0$La promoción queda firme igual.$pea0$, false, 1, $pea0$Para promocionar, la correlativa tiene que estar aprobada.$pea0$, null::int, null),
  ('d0e7a777-5b35-4b2d-8b99-ba30c4dbd266'::uuid, $pea0$Tiene 60 días para aprobar la correlativa; si no, la materia queda Regular.$pea0$, true, 2, $pea0$Y tendría que rendir el final.$pea0$, null::int, null),
  ('d18f692a-ed22-4f64-8f9b-8ea6a13e1fc2'::uuid, $pea0$Pierde la materia y la recursa.$pea0$, false, 3, $pea0$No la pierde: queda Regular.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere renunciar a la regularidad de una materia. ¿Qué es lo más importante que le decís?$pea0$, $pea0$La renuncia a la regularidad es autogestiva e irreversible.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid and not public.pregunta_en_uso('ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2d3770e8-35e9-4abb-89ec-7ac7e464b493'::uuid, $pea0$Que lo gestionás vos.$pea0$, false, 1, $pea0$Es autogestiva.$pea0$, null::int, null),
  ('51b4ec96-a846-448f-89d8-f211d1bb6ae8'::uuid, $pea0$Que es irreversible: que lo piense antes de confirmar.$pea0$, true, 2, $pea0$No tiene vuelta atrás.$pea0$, null::int, null),
  ('49ef48a2-9907-4b86-8d4b-f412c743cba7'::uuid, $pea0$Que la puede recuperar en 30 días.$pea0$, false, 3, $pea0$No se recupera.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid, 'opcion_multiple', $pea0$Un ingresante de grado a distancia quiere sumar una materia extra. ¿Qué le decís?$pea0$, $pea0$Los ingresantes no cursan materias extras.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid and not public.pregunta_en_uso('fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('344cec79-4b88-4dd4-8553-879165c6a77f'::uuid, $pea0$Que puede sumar hasta dos.$pea0$, false, 1, $pea0$Los ingresantes no suman extras.$pea0$, null::int, null),
  ('9a912c38-1bb4-441e-82e8-72cd434bd552'::uuid, $pea0$Que los ingresantes no pueden cursar materias extras.$pea0$, true, 2, $pea0$Recién después de su segunda matrícula.$pea0$, null::int, null),
  ('3ff1ccbe-120b-45cb-81b2-afb0f3379d64'::uuid, $pea0$Que puede sumar una sin costo.$pea0$, false, 3, $pea0$No corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid, 'verdadero_falso', $pea0$El Placement Test de Inglés se puede repetir si el estudiante no está conforme con el nivel.$pea0$, $pea0$Se hace una sola vez por licencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid and not public.pregunta_en_uso('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f31e8be8-6ac2-4eea-8e54-02d7bb4f8e5c'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('00a89880-b391-45b1-8c5f-2d2dabad5d3e'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid, 'opcion_multiple', $pea0$Un estudiante le escribió al docente por la mensajería del aula hace tres días y no tuvo respuesta. ¿Qué hacés?$pea0$, $pea0$Pasadas 48 horas sin respuesta por la mensajería del aula, se deriva a SGEA con la captura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid and not public.pregunta_en_uso('914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fadfad5e-278a-48b4-8dc7-1af7f3f2222b'::uuid, $pea0$Le pedís la captura y derivás a SGEA.$pea0$, true, 1, $pea0$Pasaron más de 48 horas y usó el canal correcto.$pea0$, null::int, null),
  ('b43a3e14-1b4b-4f4f-8c5c-2f3f37f85a66'::uuid, $pea0$Le decís que espere una semana más.$pea0$, false, 2, $pea0$Ya pasó el plazo.$pea0$, null::int, null),
  ('cdf1180c-6fb2-4c41-8029-66a2b7173ec7'::uuid, $pea0$Le das el mail personal del docente.$pea0$, false, 3, $pea0$El canal es la mensajería del aula.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('a838845f-0ef2-472f-8a59-7a6577bf4645'::uuid, 'ordenar', $pea0$Una estudiante quiere renunciar a la regularidad de una materia. Ordená los pasos en el Portal.$pea0$, $pea0$Es 100 % autogestiva e irreversible: antes, contale que pierde la regularidad para siempre. Solo registrás la tipificación "Renuncia de Regularidad de Materia".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a838845f-0ef2-472f-8a59-7a6577bf4645'::uuid and not public.pregunta_en_uso('a838845f-0ef2-472f-8a59-7a6577bf4645'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a838845f-0ef2-472f-8a59-7a6577bf4645'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a9c1ec31-7998-4f59-8f80-5e610b002063'::uuid, $pea0$Entrar a Materias, Inscripción a Materias$pea0$, false, 1, null, 1::int, null),
  ('137c717a-160a-44e7-8e19-c79dc803283e'::uuid, $pea0$En la pestaña Habilitadas, elegir la materia Regular$pea0$, false, 2, null, 2::int, null),
  ('6c239873-00b9-4912-832e-ccfd8a90dda8'::uuid, $pea0$Tocar "Inscribirme" e ingresar el código de conformidad$pea0$, false, 3, null, 3::int, null),
  ('601bc57a-2062-4bc3-8078-518cf8ac1a1a'::uuid, $pea0$Tocar "Dar de baja"$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a838845f-0ef2-472f-8a59-7a6577bf4645'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('b45922cb-6364-41c2-8f3b-a992861775fc'::uuid, 'formulario', $pea0$Terminó el cursado y la condición de una materia no cambió. Completá cómo lo gestionás.$pea0$, $pea0$La condición se reprocesa sola a las 72 horas del fin del cursado: no se pide antes. El reproceso de Idioma va a SGEA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Horas que hay que esperar el reproceso automático"},{"id":"c2","tipo":"select","etiqueta":"Área a la que se deriva después","opciones":["Operativo SOA","SGEA","Gestiones N2","Trámites"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["72","72 horas"],"c2":["Operativo SOA"],"c3":["3","tres"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b45922cb-6364-41c2-8f3b-a992861775fc'::uuid and not public.pregunta_en_uso('b45922cb-6364-41c2-8f3b-a992861775fc'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('f342e5b3-fd12-4816-8792-52fa5ef69496'::uuid, 'clasificar', $pea0$¿A qué área derivás cada reclamo?$pea0$, $pea0$Los reclamos al docente y las materias sin tutor van a SGEA; la inscripción por excepción a distancia, a Gestiones N2; la extensión de regularidad, a Operativo SOA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["SGEA","Gestiones N2","Operativo SOA"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f342e5b3-fd12-4816-8792-52fa5ef69496'::uuid and not public.pregunta_en_uso('f342e5b3-fd12-4816-8792-52fa5ef69496'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f342e5b3-fd12-4816-8792-52fa5ef69496'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('85e15e71-4827-46bd-8e35-5deaf5e644ea'::uuid, $pea0$El profesor no responde por la mensajería del Aula después de 48 horas hábiles$pea0$, false, 1, null, null::int, $pea0$SGEA$pea0$),
  ('4e9c48f9-eef5-4dd4-8348-449639d6e734'::uuid, $pea0$La columna "Profesor" dice "SIN TUTORÍA", con las inscripciones cerradas$pea0$, false, 2, null, null::int, $pea0$SGEA$pea0$),
  ('35a8f7e1-6b7d-463f-864a-bf0ce0c1abf4'::uuid, $pea0$Inscripción por excepción a una materia en ED$pea0$, false, 3, null, null::int, $pea0$Gestiones N2$pea0$),
  ('97cd910f-4853-4f21-8eaf-1f67d52d39ce'::uuid, $pea0$Extensión de regularidad por enfermedad crónica$pea0$, false, 4, null, null::int, $pea0$Operativo SOA$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f342e5b3-fd12-4816-8792-52fa5ef69496'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('27370c29-e2b9-4a6e-8460-f0414018838c'::uuid, 'opcion_multiple', $pea0$Un estudiante de grado en EDH quiere inscribirse a una materia de cuarto cuatrimestre. ¿Qué necesita? Marcá todas las correctas.$pea0$, $pea0$Además, el legajo completo y hacerlo dentro del período del Calendario Académico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '27370c29-e2b9-4a6e-8460-f0414018838c'::uuid and not public.pregunta_en_uso('27370c29-e2b9-4a6e-8460-f0414018838c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '27370c29-e2b9-4a6e-8460-f0414018838c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('11e96216-2c8e-4008-888d-87fae1932b6c'::uuid, $pea0$Aranceles al día y estar matriculado.$pea0$, true, 1, null, null::int, null),
  ('41d40e37-263b-4847-8e56-818da8bee606'::uuid, $pea0$Las correlativas regulares.$pea0$, true, 2, null, null::int, null),
  ('76852673-9dc4-424b-843d-ed108d078679'::uuid, $pea0$Universitarios 21 aprobado.$pea0$, true, 3, null, null::int, null),
  ('19c15a87-181b-4585-8387-6b13a9837437'::uuid, $pea0$Las correlativas aprobadas.$pea0$, false, 4, $pea0$Para inscribirse alcanza con que estén regulares; aprobadas, para aprobar la materia.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('27370c29-e2b9-4a6e-8460-f0414018838c'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('ea83e8fe-d00b-4001-8a2b-ab6a953e820f'::uuid, $pea0$Examen final: Egreso$pea0$, 'integrador', '392c63fd-382d-4643-8e37-96656a8b45e4'::uuid, 8, 80, 3,
        24, 15, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('df9cbbd1-8cf7-45dd-8992-81a2ab259807'::uuid, 'ea83e8fe-d00b-4001-8a2b-ab6a953e820f'::uuid, '392c63fd-382d-4643-8e37-96656a8b45e4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid, 'opcion_multiple', $pea0$Un estudiante de Seminario Final quiere cambiar la temática después de la entrega 2. ¿Qué le decís?$pea0$, $pea0$La Línea Temática del TFG no se puede modificar una vez elegida.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid and not public.pregunta_en_uso('c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('76f0a0ec-6724-4f74-822a-74a9c185fcab'::uuid, $pea0$Que lo pida al docente.$pea0$, false, 1, $pea0$La temática no se cambia.$pea0$, null::int, null),
  ('796c385b-56b2-46f9-863b-d98d4f7a53f5'::uuid, $pea0$Que una vez elegida, la temática no se puede cambiar.$pea0$, true, 2, $pea0$Puede seguir y regularizar con las entregas.$pea0$, null::int, null),
  ('ea69d91c-93f5-4d5d-883d-8dda92bf7d9f'::uuid, $pea0$Que la cambie en Canvas.$pea0$, false, 3, $pea0$No hay opción para cambiarla.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid, 'opcion_multiple', $pea0$¿Cuánto tiempo tiene la CAE para evaluar el TFG?$pea0$, $pea0$La CAE tiene hasta 60 días corridos; la primera devolución, en los primeros 15.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid and not public.pregunta_en_uso('051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('db7aa4e2-1b01-4ce1-82c9-49048971c8ad'::uuid, $pea0$10 días hábiles.$pea0$, false, 1, $pea0$Es más.$pea0$, null::int, null),
  ('fe449475-b4d3-4ca2-8955-f14545b47757'::uuid, $pea0$Hasta 60 días corridos, con una primera devolución en 15.$pea0$, true, 2, $pea0$Si pide ajustes, manda un acta rúbrica.$pea0$, null::int, null),
  ('f32c6199-0b43-4de0-8452-94fb85da7359'::uuid, $pea0$No tiene plazo.$pea0$, false, 3, $pea0$Tiene un plazo.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid, 'opcion_multiple', $pea0$Una estudiante con la CAE aprobada vive en otra provincia y pide la Defensa Oral por Zoom. ¿Qué le decís?$pea0$, $pea0$La Defensa Oral es presencial, salvo residencia en el exterior o privación de la libertad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid and not public.pregunta_en_uso('2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8886ab5e-81a6-4f79-86e9-e2cdee602060'::uuid, $pea0$Que sí, por la distancia.$pea0$, false, 1, $pea0$Vivir lejos no habilita la virtual.$pea0$, null::int, null),
  ('7c3cd9bd-5272-4741-8687-a2c34b72a69f'::uuid, $pea0$Que es presencial en el Campus; la virtual es solo para exterior o privación de la libertad.$pea0$, true, 2, $pea0$Que pida la mesa dentro de los 30 días.$pea0$, null::int, null),
  ('81447a23-8935-4be8-861d-e38e09a287c4'::uuid, $pea0$Que la defensa no es obligatoria.$pea0$, false, 3, $pea0$Sí lo es.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid, 'verdadero_falso', $pea0$Se puede extender la regularidad del Seminario Final para rendir el EFIP II.$pea0$, $pea0$La extensión necesita aprobación del Director y nunca es para el EFIP II.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e056f31b-2649-4a16-888a-e9e306595a6b'::uuid and not public.pregunta_en_uso('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e056f31b-2649-4a16-888a-e9e306595a6b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0a7fe758-c4a3-4a5c-80c3-830d43602600'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('c4a555f5-b2db-4794-813a-3bb41644026e'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('480af981-8bf2-432b-87e6-307c14a883e3'::uuid, 'opcion_multiple', $pea0$¿Cómo se compone la nota final del TFG?$pea0$, $pea0$La nota final pondera 60 % Seminario + CAE y 40 % Defensa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '480af981-8bf2-432b-87e6-307c14a883e3'::uuid and not public.pregunta_en_uso('480af981-8bf2-432b-87e6-307c14a883e3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '480af981-8bf2-432b-87e6-307c14a883e3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d04afe8a-23e6-4a8e-8615-ad32149097f9'::uuid, $pea0$60 % Seminario Final y CAE, 40 % Defensa Oral.$pea0$, true, 1, $pea0$Las dos instancias deben estar aprobadas.$pea0$, null::int, null),
  ('5b519e84-996f-4f82-800a-db2bc4f7eaa6'::uuid, $pea0$100 % la Defensa Oral.$pea0$, false, 2, $pea0$Combina las dos instancias.$pea0$, null::int, null),
  ('29ff47fc-063e-48ba-86ac-8c6954ab0f79'::uuid, $pea0$50 % y 50 %.$pea0$, false, 3, $pea0$La ponderación es 60/40.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('480af981-8bf2-432b-87e6-307c14a883e3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e8b92718-1f12-4262-80ea-aa48f39a9559'::uuid, 'ordenar', $pea0$Ordená las etapas del Trabajo Final de Graduación.$pea0$, $pea0$El TFG tiene 3 etapas. La CAE empieza cuando Seminario Final queda Regular, y la defensa se habilita cuando la CAE aprueba el trabajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e8b92718-1f12-4262-80ea-aa48f39a9559'::uuid and not public.pregunta_en_uso('e8b92718-1f12-4262-80ea-aa48f39a9559'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e8b92718-1f12-4262-80ea-aa48f39a9559'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2bac6b07-7a74-48e1-8a9d-704b00b6554f'::uuid, $pea0$Seminario Final$pea0$, false, 1, null, 1::int, null),
  ('791c8538-e324-43dd-8911-b01b80791003'::uuid, $pea0$Comisión Académica Evaluadora (CAE)$pea0$, false, 2, null, 2::int, null),
  ('d1aa1f3d-9e51-4669-8f46-cf04e6269be7'::uuid, $pea0$Defensa Oral$pea0$, false, 3, null, 3::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e8b92718-1f12-4262-80ea-aa48f39a9559'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d72b9472-815e-4087-8ec4-3c618285c953'::uuid, 'formulario', $pea0$La CAE habilitó la defensa de un estudiante de EDH. Completá.$pea0$, $pea0$Además necesita el visado académico del analítico. La defensa es virtual solo para privados de la libertad o residentes en el exterior, con documentación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días corridos que tiene para pedir la mesa"},{"id":"c2","tipo":"select","etiqueta":"Qué examen necesita aprobado antes, salvo en Licenciatura en Educación","opciones":["EFIP II","EFIP I","Universitarios 21"]},{"id":"c3","tipo":"select","etiqueta":"Dónde se rinde","opciones":["Presencial en el Campus","Virtual desde su casa","En su CAU"]}]}$pea0$::jsonb, $pea0${"c1":["30","treinta"],"c2":["EFIP II"],"c3":["Presencial en el Campus"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd72b9472-815e-4087-8ec4-3c618285c953'::uuid and not public.pregunta_en_uso('d72b9472-815e-4087-8ec4-3c618285c953'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('b136f5ec-d66a-44c3-88e4-a7433c9d4d9f'::uuid, 'formulario', $pea0$Completá cómo se calcula la nota final del TFG.$pea0$, $pea0$Las dos instancias deben estar aprobadas, en una escala de 4 a 10.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Peso de Seminario Final + CAE (%)"},{"id":"c2","tipo":"texto","etiqueta":"Peso de la Defensa Oral (%)"},{"id":"c3","tipo":"select","etiqueta":"Si la nota final es menor a 4","opciones":["Recursa Seminario Final con un nuevo TFG","Repite solo la defensa","Rinde un recuperatorio"]}]}$pea0$::jsonb, $pea0${"c1":["60","60 %"],"c2":["40","40 %"],"c3":["Recursa Seminario Final con un nuevo TFG"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b136f5ec-d66a-44c3-88e4-a7433c9d4d9f'::uuid and not public.pregunta_en_uso('b136f5ec-d66a-44c3-88e4-a7433c9d4d9f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ca2f4ede-eb2d-4b85-8906-d044bce3464a'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de la defensa oral? Marcá todas las correctas.$pea0$, $pea0$La Tasa de Graduación incluye también el diploma, el analítico con legalización y la opción de envío del título al CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ca2f4ede-eb2d-4b85-8906-d044bce3464a'::uuid and not public.pregunta_en_uso('ca2f4ede-eb2d-4b85-8906-d044bce3464a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ca2f4ede-eb2d-4b85-8906-d044bce3464a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b136e5ac-3386-4bdf-8524-5e5411651641'::uuid, $pea0$Una vez pedida la fecha, no se puede anular.$pea0$, true, 1, null, null::int, null),
  ('3e3eba9d-1d60-403d-8eb1-044076a1ab26'::uuid, $pea0$La matrícula del semestre tiene que estar paga al iniciar el visado y al rendir.$pea0$, true, 2, null, null::int, null),
  ('5acbda7d-f820-49ae-8bff-8c1fb5c86ecb'::uuid, $pea0$La Tasa de Graduación incluye la invitación a la colación.$pea0$, true, 3, null, null::int, null),
  ('4ede0353-a5cc-429c-8c6c-8ab0bf6db822'::uuid, $pea0$La fecha se puede reprogramar desde el Portal.$pea0$, false, 4, $pea0$La fecha no se reprograma.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ca2f4ede-eb2d-4b85-8906-d044bce3464a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid, 'opcion_multiple', $pea0$Un egresado pregunta cuándo le llega el título. ¿Qué le decís?$pea0$, $pea0$El título está "en proceso": tarda unos 120 días; no se comprometen plazos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid and not public.pregunta_en_uso('63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('afcdf9c4-b596-4d46-8b21-33a441546794'::uuid, $pea0$Que en 15 días.$pea0$, false, 1, $pea0$El trámite arranca a los 15 días hábiles, pero tarda más.$pea0$, null::int, null),
  ('15151834-4843-44db-8858-5c66f8b0148f'::uuid, $pea0$Que está en proceso y tarda unos 120 días, sin comprometer una fecha.$pea0$, true, 2, $pea0$El detalle, solo después de mirar SIDCer.$pea0$, null::int, null),
  ('25f9efde-0748-4872-8255-975574ae02d9'::uuid, $pea0$Que no sabés.$pea0$, false, 3, $pea0$Podés explicar el proceso.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid, 'opcion_multiple', $pea0$Un certificado con firma digital le figura Finalizado al estudiante, pero dice que no le llegó. ¿Qué hacés?$pea0$, $pea0$Los trámites finalizados o no recibidos se reenvían desde la plataforma, sin derivar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid and not public.pregunta_en_uso('fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1c2dcc16-dc66-440c-81a9-052a80fe4f0f'::uuid, $pea0$Derivás a SOA.$pea0$, false, 1, $pea0$Ya no se deriva por esto.$pea0$, null::int, null),
  ('d980e6a0-fa8d-43fb-8d90-67d4138672fb'::uuid, $pea0$Lo buscás en la plataforma de trámites digitales y se lo reenviás.$pea0$, true, 2, $pea0$Se resuelve en el momento.$pea0$, null::int, null),
  ('96b07d4c-718e-410f-8e00-9240ee790b73'::uuid, $pea0$Le pedís que inicie el trámite de nuevo.$pea0$, false, 3, $pea0$El documento ya existe.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e99988e3-067f-4ea8-8040-a5651279a878'::uuid, 'verdadero_falso', $pea0$Un documento con firma digital impreso conserva su validez como original.$pea0$, $pea0$Vale como original solo en formato digital.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e99988e3-067f-4ea8-8040-a5651279a878'::uuid and not public.pregunta_en_uso('e99988e3-067f-4ea8-8040-a5651279a878'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e99988e3-067f-4ea8-8040-a5651279a878'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('97ff0f45-bb90-4cc4-8c8b-b043e1e11eae'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d43b4a16-06aa-4724-80a2-090dc50aa8d1'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e99988e3-067f-4ea8-8040-a5651279a878'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid, 'opcion_multiple', $pea0$El check de visado no aparece en el legajo de un estudiante. ¿Qué hacés?$pea0$, $pea0$Si el visado no aparece, se esperan 72 horas y después se deriva a Operación Títulos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid and not public.pregunta_en_uso('efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dd5b790f-5134-4b02-8649-47ded5cb99fa'::uuid, $pea0$Esperás 72 horas y, si sigue sin aparecer, cargás el ticket a Operación Títulos.$pea0$, true, 1, $pea0$El check es por legajo.$pea0$, null::int, null),
  ('887d6704-3150-454f-8d01-4f24eb36bbf9'::uuid, $pea0$Derivás en el momento.$pea0$, false, 2, $pea0$Primero se esperan 72 horas.$pea0$, null::int, null),
  ('eb1da161-3bf2-4c29-82a5-aa5d4bb13538'::uuid, $pea0$Le decís que no hace falta.$pea0$, false, 3, $pea0$El visado es necesario.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid, 'opcion_multiple', $pea0$Para enviar un título al CAU, ¿qué tiene que figurar?$pea0$, $pea0$Para el envío: SIDCer finalizado y SGU "Disponible para Retirar/Enviar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid and not public.pregunta_en_uso('71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f949b834-0166-43e1-80f8-fb31cc74aaf6'::uuid, $pea0$Solo el estado Egresado.$pea0$, false, 1, $pea0$Hace falta más.$pea0$, null::int, null),
  ('579cafc4-8eee-4313-8d57-de2a5791627e'::uuid, $pea0$SIDCer finalizado y SGU "Disponible para Retirar/Enviar".$pea0$, true, 2, $pea0$Después, el ticket a Correo.$pea0$, null::int, null),
  ('d7695bdb-3196-420d-855a-c8e51ea33adc'::uuid, $pea0$La colación realizada.$pea0$, false, 3, $pea0$No es requisito para el envío.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('328d4f82-4f8d-4d92-8d36-5108a2cbb046'::uuid, 'ordenar', $pea0$Ordená las etapas del título que muestra el Portal.$pea0$, $pea0$Validación tarda unos 75 días, legalización unos 40 y despacho unos 5. Desde la legalización lo sigue en SIDCer; si no coincide con el Portal, vale SIDCer.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '328d4f82-4f8d-4d92-8d36-5108a2cbb046'::uuid and not public.pregunta_en_uso('328d4f82-4f8d-4d92-8d36-5108a2cbb046'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '328d4f82-4f8d-4d92-8d36-5108a2cbb046'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('785391ba-7397-4486-8fc1-5ebb266bf4af'::uuid, $pea0$Validación: "Tu trámite de titulación está en curso"$pea0$, false, 1, null, 1::int, null),
  ('cda4ee25-1a7c-4056-8ec8-907a8d8d891b'::uuid, $pea0$Legalización: "Tu título está en proceso de legalización"$pea0$, false, 2, null, 2::int, null),
  ('72b35b38-74c5-47a0-8526-ba9309f8176e'::uuid, $pea0$Despacho: "Título disponible para enviar/retirar"$pea0$, false, 3, null, 3::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('328d4f82-4f8d-4d92-8d36-5108a2cbb046'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('1cc05a3e-7be9-461e-8760-062e46e68889'::uuid, 'clasificar', $pea0$¿Con qué visado se relaciona cada requisito?$pea0$, $pea0$A Operación Títulos ("Visado Analítico") solo van los reclamos del visado documental; los otros, a su área.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Documental","Administrativo","Biblioteca","Proceso CAE"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1cc05a3e-7be9-461e-8760-062e46e68889'::uuid and not public.pregunta_en_uso('1cc05a3e-7be9-461e-8760-062e46e68889'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1cc05a3e-7be9-461e-8760-062e46e68889'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8efd9204-1c29-40cf-88e6-1954873e079a'::uuid, $pea0$Datos personales y documentación$pea0$, false, 1, null, null::int, $pea0$Documental$pea0$),
  ('28176655-c0ab-4d3f-8b1f-d638dc8b363d'::uuid, $pea0$Tasa de graduación pagada y Libre Deuda Administrativo$pea0$, false, 2, null, null::int, $pea0$Administrativo$pea0$),
  ('e543c566-069b-4fbc-8607-c907004dc91f'::uuid, $pea0$Sin material pendiente$pea0$, false, 3, null, null::int, $pea0$Biblioteca$pea0$),
  ('3f7545bf-6558-4918-87a5-c6be526e3297'::uuid, $pea0$Trabajo final aprobado$pea0$, false, 4, null, null::int, $pea0$Proceso CAE$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1cc05a3e-7be9-461e-8760-062e46e68889'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('13fb7ed7-533d-4f48-8e31-fbef17898a45'::uuid, 'formulario', $pea0$Un egresado pregunta por qué no arrancó su trámite de titulación. Completá.$pea0$, $pea0$No se pide por ticket: empieza automáticamente. El título y el analítico definitivo tardan unos 120 días.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días hábiles desde el egreso en que empieza solo"},{"id":"c2","tipo":"select","etiqueta":"Si pasó ese plazo y no se ve el inicio, área a la que derivás","opciones":["Operación Títulos","Correo","SGEA","Trámites"]},{"id":"c3","tipo":"select","etiqueta":"Tipificación","opciones":["Inicio de trámite de titulación","Estado de Títulos","Envío de Título"]}]}$pea0$::jsonb, $pea0${"c1":["15","quince"],"c2":["Operación Títulos"],"c3":["Inicio de trámite de titulación"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '13fb7ed7-533d-4f48-8e31-fbef17898a45'::uuid and not public.pregunta_en_uso('13fb7ed7-533d-4f48-8e31-fbef17898a45'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('eac4b632-6ff3-44ff-858a-5eaab2a4e4fb'::uuid, 'opcion_multiple', $pea0$Un estudiante pide el título intermedio. ¿Qué necesita? Marcá todas las correctas.$pea0$, $pea0$Además, la carrera tiene que tener título intermedio. Va a Operación Títulos como "Título Intermedio".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'eac4b632-6ff3-44ff-858a-5eaab2a4e4fb'::uuid and not public.pregunta_en_uso('eac4b632-6ff3-44ff-858a-5eaab2a4e4fb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'eac4b632-6ff3-44ff-858a-5eaab2a4e4fb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fbb7cd8e-9809-468c-87e7-4a2e1924fa7b'::uuid, $pea0$Las materias del 1.° al 6.° semestre aprobadas, incluido Inglés.$pea0$, true, 1, null, null::int, null),
  ('759f4a1e-cc03-4b24-806a-0d964ceb1e78'::uuid, $pea0$El EFIP I aprobado, si cursa a distancia.$pea0$, true, 2, null, null::int, null),
  ('6b87d463-0eeb-4481-888c-80346b43277a'::uuid, $pea0$La tasa de Titulación Intermedia pagada y el legajo completo.$pea0$, true, 3, null, null::int, null),
  ('781770cc-2535-496b-83ce-7f52c75654a3'::uuid, $pea0$La Práctica Solidaria aprobada.$pea0$, false, 4, $pea0$La Práctica Solidaria no es requisito.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('eac4b632-6ff3-44ff-858a-5eaab2a4e4fb'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, $pea0$Examen final: Evaluación (EVA 21)$pea0$, 'integrador', 'b2496c9c-792e-4395-8fa5-cd575aa2d644'::uuid, 10, 80, 3,
        24, 20, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('a7009137-5a65-4c61-8a5a-699f2b6c6919'::uuid, 'a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, 'b2496c9c-792e-4395-8fa5-cd575aa2d644'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid, 'opcion_multiple', $pea0$Una estudiante sacó 7 en el primer parcial y 4 en el segundo. ¿Qué puede recuperar?$pea0$, $pea0$Se recupera con menos de 5, ausente, o para llegar a 7; un 7 nunca se recupera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid and not public.pregunta_en_uso('6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0a3bc39d-3f04-4365-8b97-bd9e7e0d2a94'::uuid, $pea0$El primero, para subir la nota.$pea0$, false, 1, $pea0$Un 7 no se recupera.$pea0$, null::int, null),
  ('ded54f6e-dd64-4f30-8074-a9dab6b16908'::uuid, $pea0$El segundo, porque tiene menos de 5.$pea0$, true, 2, $pea0$Si llega a 7, tiene los dos con 7.$pea0$, null::int, null),
  ('a1af2d2b-2fd2-48ec-8e22-8bf879c20202'::uuid, $pea0$Los dos.$pea0$, false, 3, $pea0$El 7 no se recupera.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid, 'opcion_multiple', $pea0$Un estudiante entregó tarde un TP de una materia MEC. ¿Qué pasa con la nota?$pea0$, $pea0$En MEC y MAP, la entrega tarde descuenta 5 puntos por día, sin bajar de 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid and not public.pregunta_en_uso('6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('faff2e0c-72ab-418d-8f07-853c20c902e9'::uuid, $pea0$Queda en 0.$pea0$, false, 1, $pea0$En MEC se puede entregar tarde.$pea0$, null::int, null),
  ('f9b9ae04-fef8-437b-809e-019a0153aefe'::uuid, $pea0$Se descuentan 5 puntos por día, sin bajar de 5.$pea0$, true, 2, $pea0$Mientras esté dentro del período.$pea0$, null::int, null),
  ('d8bdff65-93a1-44fa-8d8f-7c1eaf047cf9'::uuid, $pea0$No pasa nada.$pea0$, false, 3, $pea0$Hay descuento por atraso.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere anular la inscripción a un final que es en 5 días. ¿Puede?$pea0$, $pea0$El final se pide con 4 días corridos y se anula hasta 8 días antes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid and not public.pregunta_en_uso('ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('78afdf3f-4c1d-48b1-8320-1b1669905a85'::uuid, $pea0$Sí, hasta 24 horas antes.$pea0$, false, 1, $pea0$Ese plazo es de recuperatorios e integradores.$pea0$, null::int, null),
  ('739ef942-00c5-4424-824d-ffd9f1cc46c2'::uuid, $pea0$No: el final se anula hasta 8 días antes.$pea0$, true, 2, $pea0$Ya pasó el plazo.$pea0$, null::int, null),
  ('e59267f8-5c68-4f08-87ad-e7805dbf42f8'::uuid, $pea0$Sí, en cualquier momento.$pea0$, false, 3, $pea0$Hay un plazo.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid, 'opcion_multiple', $pea0$Un estudiante empezó el final, Klarway se cerró y le quedó un 2. ¿Qué corresponde?$pea0$, $pea0$Si empezó y Klarway lo cortó, se pide la anulación; si no pudo entrar, se reprograma.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid and not public.pregunta_en_uso('faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e0331d0c-f7fc-4f37-8e57-7102a9e46390'::uuid, $pea0$Reprogramar el examen.$pea0$, false, 1, $pea0$La reprogramación es si no pudo entrar.$pea0$, null::int, null),
  ('1b797fae-3302-4598-889f-497e9de8ee5b'::uuid, $pea0$Pedir la anulación, con la captura de fecha y hora.$pea0$, true, 2, $pea0$Empezó y Klarway lo cortó.$pea0$, null::int, null),
  ('a3e961a1-815f-4183-8380-3482c2a14885'::uuid, $pea0$Nada: la nota queda.$pea0$, false, 3, $pea0$Corresponde la anulación.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid, 'verdadero_falso', $pea0$En PD los finales se pueden reprogramar por formulario.$pea0$, $pea0$En PD los finales no se reprograman; el resto, por formulario del supervisor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid and not public.pregunta_en_uso('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e322a5da-42d6-46b4-826a-1e3f122cbc81'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('affc4c51-58ef-475e-8fbc-1e866c011fd7'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('06cc1906-9e12-41b1-8340-d7cd21fe4bfa'::uuid, 'clasificar', $pea0$¿Qué instancia rinde cada estudiante?$pea0$, $pea0$El recuperatorio es para un parcial con menos de 5, un ausente o para llevar a 7 un parcial si el otro ya es 7 o más. El integrador, para quien desaprobó o faltó a ambos, o los aprobó con 5 o 6.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Recuperatorio","Integrador"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '06cc1906-9e12-41b1-8340-d7cd21fe4bfa'::uuid and not public.pregunta_en_uso('06cc1906-9e12-41b1-8340-d7cd21fe4bfa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '06cc1906-9e12-41b1-8340-d7cd21fe4bfa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('08ce6de9-009b-4608-81d7-47d20ff8aeb1'::uuid, $pea0$Sacó 3 en el primer parcial y 8 en el segundo$pea0$, false, 1, null, null::int, $pea0$Recuperatorio$pea0$),
  ('570f340c-d175-497a-864f-e2a4ca9234da'::uuid, $pea0$Faltó a los dos parciales$pea0$, false, 2, null, null::int, $pea0$Integrador$pea0$),
  ('94d6b490-d5fd-4db8-88cb-14ce3c67f9a0'::uuid, $pea0$Aprobó los dos parciales con 5 y 6$pea0$, false, 3, null, null::int, $pea0$Integrador$pea0$),
  ('8f47b117-da4d-457d-884f-3f077707eca5'::uuid, $pea0$Sacó 8 en el primero y 6 en el segundo, y quiere promocionar$pea0$, false, 4, null, null::int, $pea0$Recuperatorio$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('06cc1906-9e12-41b1-8340-d7cd21fe4bfa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('78288803-c940-4c3e-891b-b8149433f287'::uuid, 'formulario', $pea0$Completá los datos del integrador.$pea0$, $pea0$Toma los dos parciales, aprueba con 5 y su nota reemplaza a la de los parciales, aunque sea menor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Cantidad de preguntas"},{"id":"c2","tipo":"texto","etiqueta":"Duración (minutos)"},{"id":"c3","tipo":"texto","etiqueta":"Nota para promocionar"}]}$pea0$::jsonb, $pea0${"c1":["30","treinta"],"c2":["60","sesenta"],"c3":["7","siete"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '78288803-c940-4c3e-891b-b8149433f287'::uuid and not public.pregunta_en_uso('78288803-c940-4c3e-891b-b8149433f287'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('66efc45a-4673-47a0-8b83-ff33d63b383d'::uuid, 'formulario', $pea0$Un estudiante de ED no puede rendir en la fecha que le asignaron porque se cortó la luz en el CAU. Completá.$pea0$, $pea0$En la nota interna van DNI, legajo, materia, instancia, motivo, captura con fecha y hora, y la fecha nueva que pide. Sistema Q resuelve en 72 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área a la que va el pedido","opciones":["Sistema Q","SGEA","Operativo SOA","SAI"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Reprogramación de exámenes","Anulación por excepción","Disponibilidad de mesas de examen"]},{"id":"c3","tipo":"texto","etiqueta":"Máximo de reprogramaciones por examen"}]}$pea0$::jsonb, $pea0${"c1":["Sistema Q"],"c2":["Reprogramación de exámenes"],"c3":["4","cuatro"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '66efc45a-4673-47a0-8b83-ff33d63b383d'::uuid and not public.pregunta_en_uso('66efc45a-4673-47a0-8b83-ff33d63b383d'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('5a22ecd0-e9b2-4241-8b24-4677db8e7e9f'::uuid, 'clasificar', $pea0$¿Qué corresponde en cada caso?$pea0$, $pea0$La anulación por excepción es solo por un error durante el examen ya iniciado; si no pudo ingresar, es reprogramación. Los motivos personales no justifican ninguna de las dos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Anulación por excepción","Reprogramación"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5a22ecd0-e9b2-4241-8b24-4677db8e7e9f'::uuid and not public.pregunta_en_uso('5a22ecd0-e9b2-4241-8b24-4677db8e7e9f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5a22ecd0-e9b2-4241-8b24-4677db8e7e9f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('04f57536-96de-43e1-8096-a94ec8dca0e5'::uuid, $pea0$Inició el examen y Klarway lo cortó, y quedó una nota$pea0$, false, 1, null, null::int, $pea0$Anulación por excepción$pea0$),
  ('14bf7227-6be4-4a89-83bc-be969fcd637b'::uuid, $pea0$No pudo ingresar al examen$pea0$, false, 2, null, null::int, $pea0$Reprogramación$pea0$),
  ('941dfc0b-348c-4942-82ec-a1de7e34e281'::uuid, $pea0$Un corte de Internet en el CAU antes de iniciar$pea0$, false, 3, null, null::int, $pea0$Reprogramación$pea0$),
  ('2c8eacc4-0309-4b61-88cb-a74ec2f8b300'::uuid, $pea0$Inició el examen y la Universidad lo cortó antes de tiempo$pea0$, false, 4, null, null::int, $pea0$Anulación por excepción$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5a22ecd0-e9b2-4241-8b24-4677db8e7e9f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('077960fb-f933-4db8-8945-de5c510f524b'::uuid, 'opcion_multiple', $pea0$¿Cuántas oportunidades tiene un estudiante con una materia Regular?$pea0$, $pea0$Regular: final de 30 preguntas, 18 meses y 3 oportunidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '077960fb-f933-4db8-8945-de5c510f524b'::uuid and not public.pregunta_en_uso('077960fb-f933-4db8-8945-de5c510f524b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '077960fb-f933-4db8-8945-de5c510f524b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ff03afc8-878d-45cf-8974-0e65720ec369'::uuid, $pea0$Una, en 3 meses.$pea0$, false, 1, $pea0$Eso es Libre por nota.$pea0$, null::int, null),
  ('b1cf0997-920d-4ec3-8320-dd20fedf6cc0'::uuid, $pea0$Tres, en 18 meses.$pea0$, true, 2, $pea0$El final tiene 30 preguntas y se aprueba con 4.$pea0$, null::int, null),
  ('7d32792a-b314-495e-8f8e-0740fc78c74d'::uuid, $pea0$Ilimitadas.$pea0$, false, 3, $pea0$Hay un límite.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('077960fb-f933-4db8-8945-de5c510f524b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid, 'opcion_multiple', $pea0$Un estudiante quedó Libre por nota. ¿Cómo es su final?$pea0$, $pea0$Libre por nota: 50 preguntas, 3 meses y una oportunidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid and not public.pregunta_en_uso('e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('bb384feb-087d-4369-8f53-7df188823538'::uuid, $pea0$30 preguntas, 18 meses y 3 oportunidades.$pea0$, false, 1, $pea0$Eso es Regular.$pea0$, null::int, null),
  ('481699fb-4895-4676-8ac4-06fbcc6f5137'::uuid, $pea0$50 preguntas, 3 meses y una sola oportunidad.$pea0$, true, 2, $pea0$Conviene anotarse con tiempo.$pea0$, null::int, null),
  ('3fd149a7-8723-44e4-8ca2-c19edd257b35'::uuid, $pea0$Igual que un parcial.$pea0$, false, 3, $pea0$Es un final distinto.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid, 'opcion_multiple', $pea0$¿Qué es la promoción directa?$pea0$, $pea0$Promoción directa: todo con 7 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid and not public.pregunta_en_uso('8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1f6786af-c6c3-4f43-8b2a-498233afe775'::uuid, $pea0$Todo con 7 o más: no rinde final.$pea0$, true, 1, $pea0$Es la mejor condición.$pea0$, null::int, null),
  ('c3d21cda-a9e6-43a3-87ff-7a12d679afaa'::uuid, $pea0$Los parciales con 5.$pea0$, false, 2, $pea0$Con 5 queda regular.$pea0$, null::int, null),
  ('722549ec-18c7-4935-8a37-63c47e679593'::uuid, $pea0$Aprobar el integrador con 4.$pea0$, false, 3, $pea0$No es promoción directa.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid, 'verdadero_falso', $pea0$Con 5 o 6 en los dos parciales, el estudiante puede ir al integrador para promocionar.$pea0$, $pea0$Si saca 7 en el integrador, promociona; su nota reemplaza aunque baje.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid and not public.pregunta_en_uso('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9068b4c5-504a-44aa-864e-c4153e477e35'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('8c242470-8856-4f2c-81b1-b574831395fc'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid, 'opcion_multiple', $pea0$El final de una materia Regular se aprueba con:$pea0$, $pea0$El final regular se aprueba con 4.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid and not public.pregunta_en_uso('cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0da71759-b578-4f80-81f0-b161992575c0'::uuid, $pea0$6$pea0$, false, 1, $pea0$Es menos.$pea0$, null::int, null),
  ('7538be99-89f2-4eca-8e3a-1a222be3321a'::uuid, $pea0$4$pea0$, true, 2, $pea0$Con 30 preguntas.$pea0$, null::int, null),
  ('37ebf5bb-649b-4367-82b4-ca499f7b1868'::uuid, $pea0$7$pea0$, false, 3, $pea0$El 7 es para promocionar.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('9b2b2cb0-f231-4631-8899-d875db6ed5aa'::uuid, 'clasificar', $pea0$¿En qué condición queda cada estudiante? (correlativas aprobadas)$pea0$, $pea0$Las dos promociones aprueban sin final; regular rinde final.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Promoción directa","Promoción indirecta","Regular"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9b2b2cb0-f231-4631-8899-d875db6ed5aa'::uuid and not public.pregunta_en_uso('9b2b2cb0-f231-4631-8899-d875db6ed5aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9b2b2cb0-f231-4631-8899-d875db6ed5aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6cb12469-ce32-4a63-8aeb-3aa24c7aaee0'::uuid, $pea0$3 de 4 TP con 7 o más y los 2 parciales con 7 o más$pea0$, false, 1, null, null::int, $pea0$Promoción directa$pea0$),
  ('fbb1f563-bf76-4fe7-8584-ac9335e48c51'::uuid, $pea0$4 de 4 TP con 7 o más y parciales con 5 y 6$pea0$, false, 2, null, null::int, $pea0$Promoción indirecta$pea0$),
  ('09814495-4295-4fda-8632-7ac6e680486a'::uuid, $pea0$3 de 4 TP con 5 o más y parciales con 5$pea0$, false, 3, null, null::int, $pea0$Regular$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9b2b2cb0-f231-4631-8899-d875db6ed5aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('6e08784a-6eed-4479-8380-d3023368d2e5'::uuid, 'formulario', $pea0$Completá las condiciones del final.$pea0$, $pea0$La regularidad da 3 oportunidades. Libre por nota tiene 3 meses y una sola oportunidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Correctas para aprobar el final regular (de 30)"},{"id":"c2","tipo":"texto","etiqueta":"Meses que dura la regularidad"},{"id":"c3","tipo":"texto","etiqueta":"Correctas para aprobar el final libre por nota (de 50)"}]}$pea0$::jsonb, $pea0${"c1":["14","catorce"],"c2":["18","dieciocho"],"c3":["24","veinticuatro"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6e08784a-6eed-4479-8380-d3023368d2e5'::uuid and not public.pregunta_en_uso('6e08784a-6eed-4479-8380-d3023368d2e5'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('30f843a7-c741-4772-8fbf-9be116d23d96'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de la asistencia y del final? Marcá todas las correctas.$pea0$, $pea0$En MIP de PD el final no suma oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '30f843a7-c741-4772-8fbf-9be116d23d96'::uuid and not public.pregunta_en_uso('30f843a7-c741-4772-8fbf-9be116d23d96'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '30f843a7-c741-4772-8fbf-9be116d23d96'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('abf8a877-3e0f-4926-8caa-1ad32b035405'::uuid, $pea0$La asistencia del 75 % se pide en ED y PD.$pea0$, true, 1, null, null::int, null),
  ('fe2f67af-f28f-464e-8d94-0f9cd575a061'::uuid, $pea0$En PD, en MEC, MIA y MAP, el final suma un oral si aprueba el escrito.$pea0$, true, 2, null, null::int, null),
  ('4bda9ef8-5217-4448-89bc-234843cea8b6'::uuid, $pea0$Idiomas no tiene promoción indirecta.$pea0$, true, 3, null, null::int, null),
  ('73e8c5d1-5279-4369-8b7e-b9c653c90413'::uuid, $pea0$En EDH se pide el 75 % de asistencia.$pea0$, false, 4, $pea0$En EDH no aplica.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('30f843a7-c741-4772-8fbf-9be116d23d96'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid, 'opcion_multiple', $pea0$Un estudiante de Práctica Profesional pidió organización y en Soy Siglo le figura "Aprobado". ¿Ya tiene organización?$pea0$, $pea0$En el pedido de asignación, "Aprobado" no es asignación: se confirma con los datos en "Revisar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid and not public.pregunta_en_uso('ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('75484bdc-9f8c-4826-8eda-4b78b159565d'::uuid, $pea0$Sí, "Aprobado" es la asignación.$pea0$, false, 1, $pea0$En ese formulario, "Aprobado" es que se recibió.$pea0$, null::int, null),
  ('002427ba-d851-4e8a-8f36-204b26f94188'::uuid, $pea0$No necesariamente: tiene que ver la organización y el tutor en "Revisar".$pea0$, true, 2, $pea0$Ahí se confirma la asignación.$pea0$, null::int, null),
  ('43b62f71-8ba8-4897-81af-6978b402790f'::uuid, $pea0$Sí, y la organización lo va a llamar.$pea0$, false, 3, $pea0$El primer contacto lo hace el estudiante.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid, 'opcion_multiple', $pea0$Una estudiante quiere hacer la Práctica Solidaria en una protectora de animales. ¿Qué le decís?$pea0$, $pea0$La organización tiene que trabajar en forma directa con personas, en derechos humanos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid and not public.pregunta_en_uso('90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8626988d-14ea-4d14-89f0-d549748aedfd'::uuid, $pea0$Que está bien si tiene 3 años de trayectoria.$pea0$, false, 1, $pea0$No es acción directa en derechos humanos.$pea0$, null::int, null),
  ('b86deba5-3abe-4d62-8269-4dbd17298f74'::uuid, $pea0$Que no se aprueba: tiene que ser acción directa en derechos humanos.$pea0$, true, 2, $pea0$Puede proponer otra o pedir una asignación.$pea0$, null::int, null),
  ('ade010a4-a56d-468a-86b7-639dba9c998c'::uuid, $pea0$Que solo necesita un tutor.$pea0$, false, 3, $pea0$El tipo de organización no sirve.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid, 'verdadero_falso', $pea0$Las materias de proceso se pueden rendir libres si el estudiante no cumple.$pea0$, $pea0$No se promocionan ni se rinden libres: si no cumple, recursa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid and not public.pregunta_en_uso('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('41006d2d-6a15-42f8-84af-a4149dd34fba'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('9ee6679e-b45b-49f4-8316-da4253d7cde5'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid, 'opcion_multiple', $pea0$¿Quiénes rinden el EFIP?$pea0$, $pea0$El EFIP es solo para grado a distancia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid and not public.pregunta_en_uso('3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0c1d7b5b-0c8a-42a9-8aea-bab494177ea7'::uuid, $pea0$Estudiantes de grado en ED y EDH.$pea0$, true, 1, $pea0$Es presencial ante un tribunal.$pea0$, null::int, null),
  ('3c995fc7-e8eb-4dfb-898c-3efbc6c94f83'::uuid, $pea0$Todos los estudiantes, incluido pregrado.$pea0$, false, 2, $pea0$El pregrado no rinde EFIP.$pea0$, null::int, null),
  ('1ef37a3c-9ac9-4dd7-8dc8-6d0961dad72b'::uuid, $pea0$Solo los de PD.$pea0$, false, 3, $pea0$En PD sigue la Defensa Oral.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid, 'opcion_multiple', $pea0$La organización le pide al estudiante que firme el convenio de la Práctica Profesional. ¿Qué le decís?$pea0$, $pea0$El estudiante no firma ni presenta convenios: se firman de forma digital en Soy Siglo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid and not public.pregunta_en_uso('524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('356d1564-81fb-47f2-82d4-ed14933d2a1b'::uuid, $pea0$Que lo firme y lo suba a Canvas.$pea0$, false, 1, $pea0$El estudiante no firma convenios.$pea0$, null::int, null),
  ('ced083f1-1554-438f-84be-5b7ad4c69ff8'::uuid, $pea0$Que los convenios se firman de forma digital en Soy Siglo, sin su intervención.$pea0$, true, 2, $pea0$Entre la Universidad y la organización.$pea0$, null::int, null),
  ('41f84f13-aead-4536-811f-4155818e490b'::uuid, $pea0$Que lo mande por mail a la Universidad.$pea0$, false, 3, $pea0$No corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('6294448a-c232-4098-8211-9a809261a666'::uuid, 'formulario', $pea0$Completá los requisitos de Práctica Profesional.$pea0$, $pea0$Además, 3 de 4 TP aprobados y las correlativas aprobadas. Si le falta una correlativa, queda Regular hasta 18 meses.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Horas en la organización"},{"id":"c2","tipo":"texto","etiqueta":"Nota mínima de la organización"},{"id":"c3","tipo":"select","etiqueta":"TP obligatorio","opciones":["TP4","TP1","TP2","TP3"]}]}$pea0$::jsonb, $pea0${"c1":["250","doscientas cincuenta"],"c2":["7","siete"],"c3":["TP4"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6294448a-c232-4098-8211-9a809261a666'::uuid and not public.pregunta_en_uso('6294448a-c232-4098-8211-9a809261a666'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('dfc17238-78c1-403f-8389-4a5b1ec88e86'::uuid, 'ordenar', $pea0$Un estudiante inscripto en Práctica Profesional pide que la Universidad le asigne la organización. Ordená.$pea0$, $pea0$El estado "Aprobado" no significa asignación. Las carreras de Ciencias de la Salud no usan Soy Siglo: todo lo gestiona su coordinador.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'dfc17238-78c1-403f-8389-4a5b1ec88e86'::uuid and not public.pregunta_en_uso('dfc17238-78c1-403f-8389-4a5b1ec88e86'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'dfc17238-78c1-403f-8389-4a5b1ec88e86'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f25dd01d-6a7c-44ba-816f-311ab7da957f'::uuid, $pea0$Asistir al taller preparatorio obligatorio$pea0$, false, 1, null, 1::int, null),
  ('6b7340e1-f795-470a-8b69-170c2bf196b9'::uuid, $pea0$Entrar a Soy Siglo con el correo institucional$pea0$, false, 2, null, 2::int, null),
  ('50e60430-2104-47ea-8f91-6715cfdcc4b9'::uuid, $pea0$Completar "Solicito que la Universidad me asigne una organización"$pea0$, false, 3, null, 3::int, null),
  ('6ad1d500-2d22-4e6a-86b3-05dbebe3546b'::uuid, $pea0$Confirmar la asignación viendo la organización y el tutor en "Revisar"$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('dfc17238-78c1-403f-8389-4a5b1ec88e86'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3bb632f1-0dc1-4192-845e-a33cac7a9c75'::uuid, 'clasificar', $pea0$¿Qué EFIP pide cada requisito?$pea0$, $pea0$El EFIP es solo para grado en ED y EDH. Sin EFIP I aprobado no puede cursar Seminario Final; el EFIP II es requisito para la defensa del TFG.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["EFIP I","EFIP II"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3bb632f1-0dc1-4192-845e-a33cac7a9c75'::uuid and not public.pregunta_en_uso('3bb632f1-0dc1-4192-845e-a33cac7a9c75'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3bb632f1-0dc1-4192-845e-a33cac7a9c75'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a0a9d58d-bfd3-4a06-8bf3-455f4970481d'::uuid, $pea0$Seminario de Práctica Regular, o el Módulo EFIP I cursando o Regular$pea0$, false, 1, null, null::int, $pea0$EFIP I$pea0$),
  ('601009fb-2171-455f-851d-9eab400108c0'::uuid, $pea0$Todas las materias aprobadas y Seminario Final Regular$pea0$, false, 2, null, null::int, $pea0$EFIP II$pea0$),
  ('08e12c7d-3c79-42ec-8e86-8d7429d06979'::uuid, $pea0$El visado del analítico aprobado$pea0$, false, 3, null, null::int, $pea0$EFIP II$pea0$),
  ('1961bae9-adee-4c8e-8d42-2e3fb5b59778'::uuid, $pea0$Producción en idioma, si la carrera tiene idiomas$pea0$, false, 4, null, null::int, $pea0$EFIP I$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3bb632f1-0dc1-4192-845e-a33cac7a9c75'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('f71eeb6c-72a8-4d90-8832-a346fcc32cd2'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de la Práctica Solidaria? Marcá todas las correctas.$pea0$, $pea0$La organización tiene que tener acción directa en derechos humanos, estructura mínima, 3 años de trayectoria y un tutor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f71eeb6c-72a8-4d90-8832-a346fcc32cd2'::uuid and not public.pregunta_en_uso('f71eeb6c-72a8-4d90-8832-a346fcc32cd2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f71eeb6c-72a8-4d90-8832-a346fcc32cd2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('52c65690-cc1e-45b1-894f-c6d9e790ab8b'::uuid, $pea0$Se cursa desde el tercer cuatrimestre y no tiene costo.$pea0$, true, 1, null, null::int, null),
  ('fabb3bed-553b-43be-8b4c-814ad4607672'::uuid, $pea0$Tiene 4 encuentros virtuales por Teams en las semanas 3, 6, 10 y 13.$pea0$, true, 2, null, null::int, null),
  ('f1efd913-384a-448b-8e50-b4ba31955cf1'::uuid, $pea0$El estudiante no firma convenios.$pea0$, true, 3, null, null::int, null),
  ('6d972625-a15f-4d01-8d4b-60c8eed05be6'::uuid, $pea0$Una protectora de animales sirve como organización.$pea0$, false, 4, $pea0$Se rechazan las protectoras de animales.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f71eeb6c-72a8-4d90-8832-a346fcc32cd2'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('6fef7877-dabc-44ec-8784-6c125d5e3bfa'::uuid, $pea0$Examen final: Normas y acompañamiento$pea0$, 'integrador', '72e9fb9b-76fd-4d7e-80c5-9da430f7ba59'::uuid, 8, 80, 3,
        24, 15, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('5cad4842-3013-45b3-84e0-5ef738056f14'::uuid, '6fef7877-dabc-44ec-8784-6c125d5e3bfa'::uuid, '72e9fb9b-76fd-4d7e-80c5-9da430f7ba59'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene un 0 en un parcial que rindió hace tres días y no recibió nada. ¿Qué hacés?$pea0$, $pea0$Hay 10 días hábiles de auditoría y 7 para notificar; en ese lapso no se deriva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid and not public.pregunta_en_uso('868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5444bb17-1a44-4395-82fb-6c67644b34f0'::uuid, $pea0$Derivás a SOA - Legalidad.$pea0$, false, 1, $pea0$Todavía corren los plazos.$pea0$, null::int, null),
  ('0ebb926b-de4f-460a-8f84-139410a62b61'::uuid, $pea0$Le explicás que la auditoría tiene 10 días hábiles y la notificación 7 más: que espere.$pea0$, true, 2, $pea0$Se deriva solo si pasa el plazo sin notificación.$pea0$, null::int, null),
  ('4b62b886-19f5-44fd-8d95-f0b1cb46047b'::uuid, $pea0$Le decís que presente el descargo.$pea0$, false, 3, $pea0$Todavía no hay notificación.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('93dac230-8b0b-4076-80f6-482a00722c4e'::uuid, 'opcion_multiple', $pea0$¿En qué instancia puede el estudiante ofrecer prueba?$pea0$, $pea0$El descargo es la única instancia para ofrecer prueba.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '93dac230-8b0b-4076-80f6-482a00722c4e'::uuid and not public.pregunta_en_uso('93dac230-8b0b-4076-80f6-482a00722c4e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '93dac230-8b0b-4076-80f6-482a00722c4e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f4758374-a038-4e97-88e5-750d75d5c644'::uuid, $pea0$En el descargo, dentro de 5 días hábiles.$pea0$, true, 1, $pea0$Es la única instancia.$pea0$, null::int, null),
  ('88f75c24-9a20-4d45-8353-f66033c250e1'::uuid, $pea0$En el recurso jerárquico.$pea0$, false, 2, $pea0$No se ofrece prueba nueva.$pea0$, null::int, null),
  ('a6535fca-08a7-4b85-895d-22957503879b'::uuid, $pea0$Por HubSpot, cuando quiera.$pea0$, false, 3, $pea0$No se reciben descargos por HubSpot.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('93dac230-8b0b-4076-80f6-482a00722c4e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d2321667-0c37-4fad-87e7-cf111343f540'::uuid, 'opcion_multiple', $pea0$¿Qué consecuencia tiene un apercibimiento (falta grave)?$pea0$, $pea0$Falta grave: 0, materia libre y registro.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd2321667-0c37-4fad-87e7-cf111343f540'::uuid and not public.pregunta_en_uso('d2321667-0c37-4fad-87e7-cf111343f540'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd2321667-0c37-4fad-87e7-cf111343f540'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3b76971c-1930-4204-8af6-1f5d055e5c9f'::uuid, $pea0$Ninguna.$pea0$, false, 1, $pea0$Sí tiene consecuencias.$pea0$, null::int, null),
  ('f12786d1-a10e-4808-8f7e-5c277fc06385'::uuid, $pea0$0 en la actividad, materia libre y registro en el legajo.$pea0$, true, 2, $pea0$Queda en el analítico.$pea0$, null::int, null),
  ('d4519b7d-200f-4016-8752-4b8921f3c094'::uuid, $pea0$Solo un llamado de atención.$pea0$, false, 3, $pea0$Eso es una falta leve.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d2321667-0c37-4fad-87e7-cf111343f540'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid, 'verdadero_falso', $pea0$El recurso jerárquico se ofrece de entrada a cualquier estudiante sancionado.$pea0$, $pea0$No se ofrece de entrada; solo se interviene si ya lo presentó.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid and not public.pregunta_en_uso('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7374d2d1-77bf-44c2-886f-9ce34458f0c4'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('36879f09-c572-4540-8b8d-b2941bef8881'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid, 'opcion_multiple', $pea0$Un estudiante copió más del 50 % de un TP. ¿Qué tipo de falta es?$pea0$, $pea0$Copia de más del 50 %: falta grave y materia libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid and not public.pregunta_en_uso('61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d0b85f2c-4ce8-4895-82d5-4c240ba58dec'::uuid, $pea0$Leve.$pea0$, false, 1, $pea0$Menos del 50 % es leve.$pea0$, null::int, null),
  ('e32136bf-1d0b-413f-8d02-dd7db8f1b4c8'::uuid, $pea0$Grave, con materia libre.$pea0$, true, 2, $pea0$Más del 50 %.$pea0$, null::int, null),
  ('1fbbae50-4a69-4e9a-808d-80608d29150d'::uuid, $pea0$No es falta.$pea0$, false, 3, $pea0$Sí lo es.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('d177e28f-f49c-4ed1-8036-c6ab9abe3302'::uuid, 'ordenar', $pea0$Ordená el procedimiento disciplinario después de un examen.$pea0$, $pea0$El descargo es la única instancia para ofrecer prueba y nunca se presenta por HubSpot. El Recurso Jerárquico no se ofrece de manera proactiva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd177e28f-f49c-4ed1-8036-c6ab9abe3302'::uuid and not public.pregunta_en_uso('d177e28f-f49c-4ed1-8036-c6ab9abe3302'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd177e28f-f49c-4ed1-8036-c6ab9abe3302'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7f9b8552-b7b0-4c38-83b3-84a71ca51f81'::uuid, $pea0$La Universidad audita el examen (10 días hábiles)$pea0$, false, 1, null, 1::int, null),
  ('2ec00c94-6df3-4f01-8918-6482ee3b25b9'::uuid, $pea0$Notifica la irregularidad al correo registrado (hasta 7 días hábiles más)$pea0$, false, 2, null, 2::int, null),
  ('4fb8569f-be76-40a5-8129-966481171d06'::uuid, $pea0$El estudiante presenta su descargo (5 días hábiles)$pea0$, false, 3, null, 3::int, null),
  ('15a082bc-e009-48a0-8526-9c2d60dbdd7d'::uuid, $pea0$Recurso de Reconsideración$pea0$, false, 4, null, 4::int, null),
  ('de583208-2348-4b75-8180-6834778e64db'::uuid, $pea0$Recurso Jerárquico$pea0$, false, 5, null, 5::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d177e28f-f49c-4ed1-8036-c6ab9abe3302'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('0a1b8167-90e4-4b4d-82fe-ac5c5d01e969'::uuid, 'clasificar', $pea0$¿Qué sanción corresponde a cada falta?$pea0$, $pea0$Una falta leve es llamado de atención y 0; si se suma otra anomalía leve en el mismo examen, pasa a grave: apercibimiento, 0 y la materia queda Libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Llamado de atención","Apercibimiento"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0a1b8167-90e4-4b4d-82fe-ac5c5d01e969'::uuid and not public.pregunta_en_uso('0a1b8167-90e4-4b4d-82fe-ac5c5d01e969'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0a1b8167-90e4-4b4d-82fe-ac5c5d01e969'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0ca3d55c-9245-47b3-8ab8-f7053e2c661a'::uuid, $pea0$Copia menor al 50 % en un TP$pea0$, false, 1, null, null::int, $pea0$Llamado de atención$pea0$),
  ('8bde9620-ff0d-4624-84f5-4d136b762cdb'::uuid, $pea0$Copia mayor al 50 % en un TP$pea0$, false, 2, null, null::int, $pea0$Apercibimiento$pea0$),
  ('a412f7ea-7353-4457-896e-39b89200d0ad'::uuid, $pea0$Leer en voz alta durante un examen online$pea0$, false, 3, null, null::int, $pea0$Llamado de atención$pea0$),
  ('b3726bc7-9bb0-4ec7-8198-5ab4b10138e1'::uuid, $pea0$Dos anomalías leves en el mismo examen online$pea0$, false, 4, null, null::int, $pea0$Apercibimiento$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0a1b8167-90e4-4b4d-82fe-ac5c5d01e969'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('b3338a11-78fc-443c-8840-f5ec1f7ac566'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto del apercibimiento? Marcá todas las correctas.$pea0$, $pea0$El llamado de atención queda solo en el legajo; desde el apercibimiento, también en el analítico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b3338a11-78fc-443c-8840-f5ec1f7ac566'::uuid and not public.pregunta_en_uso('b3338a11-78fc-443c-8840-f5ec1f7ac566'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b3338a11-78fc-443c-8840-f5ec1f7ac566'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4d3a2047-e11b-48fe-8436-66c9881262e9'::uuid, $pea0$Es una sanción por falta grave.$pea0$, true, 1, null, null::int, null),
  ('e938921c-7225-4e2b-8761-97e89cc01c3f'::uuid, $pea0$Pone 0 en la actividad y la materia queda Libre.$pea0$, true, 2, null, null::int, null),
  ('d7854c72-f313-421a-8420-2adfa0dd312b'::uuid, $pea0$Queda registrado en el legajo y en el analítico.$pea0$, true, 3, null, null::int, null),
  ('566dd7f3-6a70-42d1-8ad6-5fa8e51d44b2'::uuid, $pea0$Aparta al estudiante de cursar y rendir 6 o 12 meses.$pea0$, false, 4, $pea0$Eso es la suspensión.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b3338a11-78fc-443c-8840-f5ec1f7ac566'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid, 'opcion_multiple', $pea0$Una estudiante con discapacidad visual pide más tiempo en los exámenes por primera vez. ¿Qué hacés?$pea0$, $pea0$La primera vez: CUD en Digital Admin y derivación a Accesibilidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid and not public.pregunta_en_uso('f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1d2f607a-6f92-40b7-87c4-ba21d08caed4'::uuid, $pea0$Derivás a Sistema Q.$pea0$, false, 1, $pea0$Eso es cuando ya tiene el check.$pea0$, null::int, null),
  ('576ea1e7-4ef5-4fc5-80cf-823120cdc679'::uuid, $pea0$Que cargue el CUD en Digital Admin y derivás a Accesibilidad.$pea0$, true, 2, $pea0$Contacto en 72 horas hábiles.$pea0$, null::int, null),
  ('b6009c63-7e19-4e4f-8e07-6127200916ce'::uuid, $pea0$Le das más tiempo vos.$pea0$, false, 3, $pea0$Lo gestiona Accesibilidad.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid, 'opcion_multiple', $pea0$Un estudiante con el check de discapacidad necesita más tiempo en su próximo final. ¿Cómo se pide?$pea0$, $pea0$Con el check, la extensión de tiempo de cada examen va a Sistema Q.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid and not public.pregunta_en_uso('fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8dc8630a-b90b-4f1f-86f0-3bca339a3a8a'::uuid, $pea0$Por Sistema Q, con fecha, tipo de examen y materia.$pea0$, true, 1, $pea0$Se pide para cada examen.$pea0$, null::int, null),
  ('1fc795b3-0785-4cf9-897c-07f23e466adf'::uuid, $pea0$A Accesibilidad otra vez.$pea0$, false, 2, $pea0$Eso es la primera vez.$pea0$, null::int, null),
  ('a942c0f9-56ae-417b-8538-f77a317d860c'::uuid, $pea0$No hace falta pedirlo.$pea0$, false, 3, $pea0$Se pide por examen.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e42e25ac-5766-436e-86a1-453579d93d31'::uuid, 'verdadero_falso', $pea0$Los ajustes razonables pueden incluir recortar contenidos del programa.$pea0$, $pea0$Nunca se recortan contenidos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e42e25ac-5766-436e-86a1-453579d93d31'::uuid and not public.pregunta_en_uso('e42e25ac-5766-436e-86a1-453579d93d31'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e42e25ac-5766-436e-86a1-453579d93d31'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('85c2f910-831d-408c-8760-8fe5141a33ca'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('03a5169e-616f-46b0-823e-d0e135f0b025'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e42e25ac-5766-436e-86a1-453579d93d31'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid, 'opcion_multiple', $pea0$Un estudiante está muy angustiado con los finales. ¿A dónde lo orientás?$pea0$, $pea0$El Gabinete de Bienestar tiene encuentros individuales que se piden desde La Nube.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid and not public.pregunta_en_uso('59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3a3d1771-af6a-43cb-859b-8d8dd9515d87'::uuid, $pea0$Al Gabinete de Bienestar: encuentro individual desde La Nube.$pea0$, true, 1, $pea0$Hay psicólogos para todas las modalidades.$pea0$, null::int, null),
  ('9d0ab9e3-3c46-4226-8aae-4c5afd6d625c'::uuid, $pea0$A Grupo de Riesgo.$pea0$, false, 2, $pea0$No quiere darse de baja.$pea0$, null::int, null),
  ('421ca27e-9b6a-491e-8063-0d15d1325da5'::uuid, $pea0$Al docente.$pea0$, false, 3, $pea0$El acompañamiento emocional es del Gabinete.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('093f3533-907c-4977-8804-5486999913e6'::uuid, 'opcion_multiple', $pea0$¿Cuál de estos ajustes existe para estudiantes con discapacidad?$pea0$, $pea0$Los ajustes incluyen hasta el 100 % más de tiempo y otros apoyos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '093f3533-907c-4977-8804-5486999913e6'::uuid and not public.pregunta_en_uso('093f3533-907c-4977-8804-5486999913e6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '093f3533-907c-4977-8804-5486999913e6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('153387a6-2856-4e55-89c3-1de279c6aebc'::uuid, $pea0$Aprobar materias sin rendir.$pea0$, false, 1, $pea0$No es un ajuste.$pea0$, null::int, null),
  ('c7ad5186-39ab-476a-8962-895f86b77fcc'::uuid, $pea0$Hasta el doble del tiempo de examen.$pea0$, true, 2, $pea0$Y otros apoyos, como lectores de pantalla.$pea0$, null::int, null),
  ('163f15f9-24cd-4c48-8d5f-5e2decaac151'::uuid, $pea0$Recortar el programa.$pea0$, false, 3, $pea0$Nunca se recortan contenidos.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('093f3533-907c-4977-8804-5486999913e6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('864fdae7-3345-483d-869f-b5e2757d0f54'::uuid, 'formulario', $pea0$Una estudiante con discapacidad pide un ajuste por primera vez. Completá.$pea0$, $pea0$Va con "Ajustes acordados por discapacidad", DNI, legajo, la solicitud detallada y el correo actualizado, porque el especialista la contacta por mail.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Dónde carga el CUD","opciones":["Digital Admin","HubSpot","Canvas"]},{"id":"c2","tipo":"select","etiqueta":"Área a la que derivás la primera solicitud","opciones":["Accesibilidad","Sistema Q","Gabinete de Bienestar","SGEA"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (horas hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Digital Admin"],"c2":["Accesibilidad"],"c3":["72","setenta y dos"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '864fdae7-3345-483d-869f-b5e2757d0f54'::uuid and not public.pregunta_en_uso('864fdae7-3345-483d-869f-b5e2757d0f54'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('74fd73e9-7caf-405f-8db9-ee9bd3dbf77a'::uuid, 'clasificar', $pea0$¿Es un ajuste razonable que existe?$pea0$, $pea0$Tampoco se recortan contenidos ni se brinda apoyo terapéutico individual. Quien rinde con ajustes lo hace en la sede o CAU asignado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí existe","No existe"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '74fd73e9-7caf-405f-8db9-ee9bd3dbf77a'::uuid and not public.pregunta_en_uso('74fd73e9-7caf-405f-8db9-ee9bd3dbf77a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '74fd73e9-7caf-405f-8db9-ee9bd3dbf77a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('655c7931-d640-40e0-852a-9d0c37e45ee2'::uuid, $pea0$Extensión de tiempo de examen$pea0$, false, 1, null, null::int, $pea0$Sí existe$pea0$),
  ('39355b06-0a2b-4c5d-8cc3-c1ab482fdf23'::uuid, $pea0$Intérprete de Lengua de Señas$pea0$, false, 2, null, null::int, $pea0$Sí existe$pea0$),
  ('3b8fe07f-9325-4051-87b6-ccac5d25d8f8'::uuid, $pea0$Recorte de contenidos del programa$pea0$, false, 3, null, null::int, $pea0$No existe$pea0$),
  ('04bcf1d0-6b38-4c9a-8779-5523cf16cfd2'::uuid, $pea0$Apoyo terapéutico individual$pea0$, false, 4, null, null::int, $pea0$No existe$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('74fd73e9-7caf-405f-8db9-ee9bd3dbf77a'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('234b9981-8660-448e-82da-180cd0ce03bb'::uuid, $pea0$Examen final: Plataformas del estudiante$pea0$, 'integrador', 'e53c3af0-f81a-4a01-8604-c2525d27d326'::uuid, 8, 80, 3,
        24, 15, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('580f06ed-6819-4111-8814-46f2a3dae503'::uuid, '234b9981-8660-448e-82da-180cd0ce03bb'::uuid, 'e53c3af0-f81a-4a01-8604-c2525d27d326'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid, 'opcion_multiple', $pea0$Un estudiante de viaje ve "No tienes permiso para acceder a este recurso" en Canvas. ¿Qué le decís?$pea0$, $pea0$Ese mensaje lo genera Microsoft por inicios desde distintos lugares: se resuelve restableciendo la contraseña.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid and not public.pregunta_en_uso('8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('03ccbe82-611a-485f-8c90-d04f2c5d7022'::uuid, $pea0$Que derive a SITA.$pea0$, false, 1, $pea0$Se resuelve sin derivar.$pea0$, null::int, null),
  ('e0c1c150-179d-47da-8ff0-269864a1a499'::uuid, $pea0$Que restablezca su contraseña desde el recupero institucional.$pea0$, true, 2, $pea0$El mensaje aparece por iniciar sesión desde otro lugar.$pea0$, null::int, null),
  ('a57e5ae3-968b-40d9-8cb8-fb21264c7b72'::uuid, $pea0$Que espere a volver.$pea0$, false, 3, $pea0$Lo puede resolver ya.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e0887aeb-6d69-41f5-800e-68df95974e39'::uuid, 'opcion_multiple', $pea0$Un estudiante no puede recuperar su contraseña. ¿Quién hace el recupero?$pea0$, $pea0$El recupero de contraseña lo hace siempre el estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e0887aeb-6d69-41f5-800e-68df95974e39'::uuid and not public.pregunta_en_uso('e0887aeb-6d69-41f5-800e-68df95974e39'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e0887aeb-6d69-41f5-800e-68df95974e39'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0b6827bc-bcc6-4ace-87c9-d9a9e4778a02'::uuid, $pea0$El asesor, desde el SGU.$pea0$, false, 1, $pea0$El asesor no lo hace.$pea0$, null::int, null),
  ('f43b6de9-48e6-4d04-88b2-40a41e78ef27'::uuid, $pea0$Siempre el estudiante, desde el recupero institucional.$pea0$, true, 2, $pea0$Si no le llega el mail, revisás su correo personal.$pea0$, null::int, null),
  ('dbe898db-9d30-45df-8ecb-cd4eec2c81e5'::uuid, $pea0$SITA, por ticket.$pea0$, false, 3, $pea0$No se deriva el recupero.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e0887aeb-6d69-41f5-800e-68df95974e39'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid, 'opcion_multiple', $pea0$Una materia no aparece en Canvas: se inscribió hace un día y el cursado empezó. ¿Qué hacés?$pea0$, $pea0$Se deriva recién pasadas 72 horas desde la inscripción o el inicio del cursado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid and not public.pregunta_en_uso('549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f4253a06-8124-49ce-81ff-2c7dc76415c3'::uuid, $pea0$Derivás en el momento.$pea0$, false, 1, $pea0$Todavía no pasaron 72 horas.$pea0$, null::int, null),
  ('6c96aab2-f306-43b0-80e4-db53c558d657'::uuid, $pea0$Le pedís que espere a que pasen 72 horas.$pea0$, true, 2, $pea0$Después, si sigue, se deriva.$pea0$, null::int, null),
  ('d2939897-8a53-4854-8bd2-bf30f1b893fe'::uuid, $pea0$Derivás a Contenido.$pea0$, false, 3, $pea0$Contenido no atiende demoras de descarga.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid, 'verdadero_falso', $pea0$En un TP autocorregible, entrar solo a mirar el TP no cambia la nota.$pea0$, $pea0$Cuenta como un nuevo intento: vale el último.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5fb30a34-20e3-4244-8811-f7a506438eea'::uuid and not public.pregunta_en_uso('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5fb30a34-20e3-4244-8811-f7a506438eea'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('91400bdc-8515-4d12-8215-109f71143741'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d797fbc6-39c0-4fec-82e0-c0931ec3de8b'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('9b70690c-65c2-4859-87cd-02310092bdb1'::uuid, 'opcion_multiple', $pea0$Un estudiante no entra a eBook21 pero sí al Portal y a Canvas. ¿Qué corresponde?$pea0$, $pea0$Si solo falla eBook21, se pide el blanqueo de la biblioteca.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9b70690c-65c2-4859-87cd-02310092bdb1'::uuid and not public.pregunta_en_uso('9b70690c-65c2-4859-87cd-02310092bdb1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9b70690c-65c2-4859-87cd-02310092bdb1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('872c334f-ee5e-4d8d-8320-aef83c271be0'::uuid, $pea0$Derivar "Blanqueo de Contraseña E-Book".$pea0$, true, 1, $pea0$Falla solo la biblioteca.$pea0$, null::int, null),
  ('485aae21-41c8-4dd3-834b-21ee29cdc2c0'::uuid, $pea0$Que recupere la contraseña institucional.$pea0$, false, 2, $pea0$Esa le funciona.$pea0$, null::int, null),
  ('217e2add-a0d8-41d8-8403-f00ede1787c7'::uuid, $pea0$Derivar "Error Plataformas".$pea0$, false, 3, $pea0$Es un problema de la biblioteca.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9b70690c-65c2-4859-87cd-02310092bdb1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('2ddbd302-6a0f-4cb9-8364-2390ccdf9d56'::uuid, 'ordenar', $pea0$Un estudiante no puede entrar a las plataformas. Ordená lo que hacés.$pea0$, $pea0$Si el correo figura con "-", se migra con el botón Migrar. Ante una caída masiva no se deriva: se espera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2ddbd302-6a0f-4cb9-8364-2390ccdf9d56'::uuid and not public.pregunta_en_uso('2ddbd302-6a0f-4cb9-8364-2390ccdf9d56'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2ddbd302-6a0f-4cb9-8364-2390ccdf9d56'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0a857fe6-8b2c-422a-8499-c98be88ff526'::uuid, $pea0$Impersonar desde SGU y verificar en Perfil el correo institucional$pea0$, false, 1, null, 1::int, null),
  ('9a22295c-ac03-414e-882a-23a69561e663'::uuid, $pea0$Ver si falla una plataforma o todas$pea0$, false, 2, null, 2::int, null),
  ('21a19b6e-02be-4e78-8ee6-0224992eb037'::uuid, $pea0$Que el estudiante recupere la contraseña desde el recupero institucional$pea0$, false, 3, null, 3::int, null),
  ('13f480db-de09-4568-8139-a0a7f40b4071'::uuid, $pea0$Si sigue sin entrar, derivar "Error Plataformas" con captura$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2ddbd302-6a0f-4cb9-8364-2390ccdf9d56'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('615d1284-067c-42c7-863d-17c255801d23'::uuid, 'formulario', $pea0$Completá las reglas de la contraseña institucional.$pea0$, $pea0$Con 10 intentos fallidos en menos de 60 segundos se bloquea un minuto.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Mínimo de caracteres"},{"id":"c2","tipo":"texto","etiqueta":"Cuántos de los 4 tipos de caracteres necesita"},{"id":"c3","tipo":"select","etiqueta":"Qué hace el mensaje \"No tienes permiso para acceder a este recurso\"","opciones":["Se resuelve restableciendo la contraseña","Se deriva a SITA","Es una caída masiva"]}]}$pea0$::jsonb, $pea0${"c1":["8","ocho"],"c2":["3","tres"],"c3":["Se resuelve restableciendo la contraseña"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '615d1284-067c-42c7-863d-17c255801d23'::uuid and not public.pregunta_en_uso('615d1284-067c-42c7-863d-17c255801d23'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c12be4fa-7891-4297-89a5-fcf3d7aa35aa'::uuid, 'clasificar', $pea0$Nota de un TP autocorregible en MEC. ¿Se deriva o no?$pea0$, $pea0$En MEC vale el último intento, y entrar a mirar cuenta como intento. La derivación es "Carga de nota TP corrección automática".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Se deriva","No se deriva"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c12be4fa-7891-4297-89a5-fcf3d7aa35aa'::uuid and not public.pregunta_en_uso('c12be4fa-7891-4297-89a5-fcf3d7aa35aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c12be4fa-7891-4297-89a5-fcf3d7aa35aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d4e4c82a-fb28-49de-8597-2dc379665a52'::uuid, $pea0$Dice que no volvió a entrar y la nota cambió$pea0$, false, 1, null, null::int, $pea0$Se deriva$pea0$),
  ('cde544fc-6560-42d0-85e5-027c90b55bb9'::uuid, $pea0$La nota está en Canvas pero no en el Portal después de 24 horas$pea0$, false, 2, null, null::int, $pea0$Se deriva$pea0$),
  ('1f5789eb-54f7-4c54-8b30-b2e1df5a7661'::uuid, $pea0$Volvió a entrar solo para mirarlo y le bajó la nota$pea0$, false, 3, null, null::int, $pea0$No se deriva$pea0$),
  ('4ad37eaf-d4e6-475c-837f-40694d8efdbb'::uuid, $pea0$La nota bajó por entrega tarde$pea0$, false, 4, null, null::int, $pea0$No se deriva$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c12be4fa-7891-4297-89a5-fcf3d7aa35aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('5cb1d46c-bf43-41ad-837e-95548c682959'::uuid, 'opcion_multiple', $pea0$Una materia no aparece en Canvas. ¿Qué verificás antes de derivar? Marcá todas las correctas.$pea0$, $pea0$Si se cumple todo, derivás "Descarga de materia en Nuevo SAM" con materia, comisión, fechas y captura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5cb1d46c-bf43-41ad-837e-95548c682959'::uuid and not public.pregunta_en_uso('5cb1d46c-bf43-41ad-837e-95548c682959'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5cb1d46c-bf43-41ad-837e-95548c682959'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0c328a0e-7fe6-4aa3-806a-a6495ae4ec93'::uuid, $pea0$Que esté bien inscripto.$pea0$, true, 1, null, null::int, null),
  ('92cc9d90-a687-44fd-89be-fc7d4124b168'::uuid, $pea0$Que el cursado haya empezado.$pea0$, true, 2, null, null::int, null),
  ('85c952d2-e532-46fa-8c1e-9bc41ec4b69f'::uuid, $pea0$Que hayan pasado más de 72 horas desde la inscripción o el inicio.$pea0$, true, 3, null, null::int, null),
  ('d2f5d583-c9e4-47f1-875d-f8b93ce2051d'::uuid, $pea0$Su contraseña, para probar entrar por él.$pea0$, false, 4, $pea0$Nunca pidas ni anotes la contraseña del estudiante.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5cb1d46c-bf43-41ad-837e-95548c682959'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('270b7328-cf9e-453a-8354-1a680f15951b'::uuid, 'opcion_multiple', $pea0$Una estudiante rinde mañana y no se registró en Klarway. ¿Qué le decís?$pea0$, $pea0$Klarway se usa en PC o Mac y el registro tarda hasta 24 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '270b7328-cf9e-453a-8354-1a680f15951b'::uuid and not public.pregunta_en_uso('270b7328-cf9e-453a-8354-1a680f15951b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '270b7328-cf9e-453a-8354-1a680f15951b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8ed39c7a-402b-4b6f-84ce-439926d17697'::uuid, $pea0$Que se registre al momento de rendir.$pea0$, false, 1, $pea0$El registro tarda.$pea0$, null::int, null),
  ('04743100-f156-4083-8f86-341d2fe25c7c'::uuid, $pea0$Que se registre ya: puede tardar hasta 24 horas hábiles, y necesita PC o Mac.$pea0$, true, 2, $pea0$El celular no sirve.$pea0$, null::int, null),
  ('05d2f98b-9511-483c-8c16-9006fa11f4ac'::uuid, $pea0$Que rinda desde el celular.$pea0$, false, 3, $pea0$No sirve.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('270b7328-cf9e-453a-8354-1a680f15951b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('fdb58703-be37-4941-8ae1-b57fe0260743'::uuid, 'opcion_multiple', $pea0$Un estudiante de ED no se inscribió al parcial en el plazo. ¿Qué pasa?$pea0$, $pea0$Fuera de plazo, el sistema asigna una fecha automáticamente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fdb58703-be37-4941-8ae1-b57fe0260743'::uuid and not public.pregunta_en_uso('fdb58703-be37-4941-8ae1-b57fe0260743'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fdb58703-be37-4941-8ae1-b57fe0260743'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('638c39db-22cd-47ed-8bc7-9424793ca3b5'::uuid, $pea0$Pierde el parcial.$pea0$, false, 1, $pea0$No lo pierde.$pea0$, null::int, null),
  ('7399de27-586b-4cc8-83be-059eb756f574'::uuid, $pea0$El sistema le asigna una fecha automáticamente.$pea0$, true, 2, $pea0$Que la revise en el Portal.$pea0$, null::int, null),
  ('56e644a0-5499-42f3-8b34-922b471d7480'::uuid, $pea0$Tiene que pedir una excepción.$pea0$, false, 3, $pea0$No hace falta.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fdb58703-be37-4941-8ae1-b57fe0260743'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid, 'verdadero_falso', $pea0$Desde la primera semana se puede inscribir a los dos parciales.$pea0$, $pea0$No hace falta esperar a rendir el primero.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid and not public.pregunta_en_uso('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('412116b4-63e7-4fb1-8ffd-1abbede32a0a'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('08c7023e-43da-4291-85f3-1928e94d16bb'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid, 'opcion_multiple', $pea0$Durante un examen online algo falla. ¿Qué tiene que hacer el estudiante?$pea0$, $pea0$Si algo falla, captura con fecha y hora.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid and not public.pregunta_en_uso('9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d3f205cc-9c7f-4a83-82d1-d1262f3eba23'::uuid, $pea0$Sacar una captura con fecha y hora.$pea0$, true, 1, $pea0$Se informa por Consulta Alumnos.$pea0$, null::int, null),
  ('fd460cc0-3efa-4a96-8a23-001f360b0f55'::uuid, $pea0$Cerrar y volver a abrir sin avisar.$pea0$, false, 2, $pea0$Hace falta la evidencia.$pea0$, null::int, null),
  ('7984eedc-3759-4ce4-8148-9e5a5fbaef0f'::uuid, $pea0$Llamar al docente.$pea0$, false, 3, $pea0$Se informa por Consulta Alumnos.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid, 'opcion_multiple', $pea0$¿Qué hace falta durante el examen en Klarway?$pea0$, $pea0$Klarway pide programas cerrados, rostro validado, buena luz y micrófono encendido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid and not public.pregunta_en_uso('cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f45c5cb4-bb37-40b7-855f-628080845e2a'::uuid, $pea0$Tener otros programas abiertos para consultar.$pea0$, false, 1, $pea0$Tienen que estar cerrados.$pea0$, null::int, null),
  ('97d97be9-2c5d-4506-8473-8125a18d2900'::uuid, $pea0$Programas cerrados, rostro validado, buena luz y micrófono encendido.$pea0$, true, 2, $pea0$Son las condiciones del examen.$pea0$, null::int, null),
  ('21ccbad8-700e-415f-8f79-714071a2b7c9'::uuid, $pea0$Solo conexión a Internet.$pea0$, false, 3, $pea0$Hace falta más.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('2ce1a058-7c43-4548-89c7-e76444d9d210'::uuid, 'ordenar', $pea0$Ordená lo que hace el estudiante el día del examen en Klarway.$pea0$, $pea0$Antes, se registró una vez con DNI o pasaporte; el registro se valida en hasta 24 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2ce1a058-7c43-4548-89c7-e76444d9d210'::uuid and not public.pregunta_en_uso('2ce1a058-7c43-4548-89c7-e76444d9d210'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2ce1a058-7c43-4548-89c7-e76444d9d210'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7f88ba56-fea3-4554-8f8e-aba3dd6025ea'::uuid, $pea0$Cerrar los programas$pea0$, false, 1, null, 1::int, null),
  ('5374ae53-ada8-402f-8898-2dd9ff0c0f94'::uuid, $pea0$Entrar con las credenciales del Portal$pea0$, false, 2, null, 2::int, null),
  ('78eb341f-fd43-4158-8b5d-66ba6932710f'::uuid, $pea0$Validar el rostro$pea0$, false, 3, null, 3::int, null),
  ('ee7bbb22-4617-47d4-8b0f-64fe42379e86'::uuid, $pea0$Aceptar las condiciones$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2ce1a058-7c43-4548-89c7-e76444d9d210'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('4e157bc9-6ee0-4907-8578-ad4910ff4070'::uuid, 'formulario', $pea0$Klarway falla mientras un estudiante rinde desde su casa. Completá.$pea0$, $pea0$También puede contactar a su CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué tiene que sacar","opciones":["Una captura del error con fecha y hora visibles","Una foto del DNI","Nada"]},{"id":"c2","tipo":"select","etiqueta":"Por dónde la envía","opciones":["Consulta Alumnos, Área Tecnológica, Sistema de Examen","El chat del docente","Un correo a Biblioteca"]}]}$pea0$::jsonb, $pea0${"c1":["Una captura del error con fecha y hora visibles"],"c2":["Consulta Alumnos, Área Tecnológica, Sistema de Examen"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4e157bc9-6ee0-4907-8578-ad4910ff4070'::uuid and not public.pregunta_en_uso('4e157bc9-6ee0-4907-8578-ad4910ff4070'::uuid);

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('be1f4086-c140-4506-8a39-a5b04fd65558'::uuid, $pea0$Examen final: Trámites$pea0$, 'integrador', '9fe6df40-deab-4faa-8040-e0ecc8236963'::uuid, 8, 80, 3,
        24, 15, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('8921586d-db19-4a8e-84de-28df50bbe58a'::uuid, 'be1f4086-c140-4506-8a39-a5b04fd65558'::uuid, '9fe6df40-deab-4faa-8040-e0ecc8236963'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid, 'opcion_multiple', $pea0$Una estudiante de ED quiere pasarse a EDH y tiene un final anotado. ¿Qué le decís?$pea0$, $pea0$El cambio de modalidad se pide en fecha, sin deuda y sin finales pendientes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid and not public.pregunta_en_uso('cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('732eaf22-87a2-45cc-8f34-69ffc03ddcc9'::uuid, $pea0$Que el pase se hace igual.$pea0$, false, 1, $pea0$Con un final pendiente no se pide.$pea0$, null::int, null),
  ('981f910a-f462-40a8-8daa-fb68cd31d85e'::uuid, $pea0$Que primero rinde (o se baja de la mesa) y después se pide el pase, en fecha.$pea0$, true, 2, $pea0$Sin finales pendientes.$pea0$, null::int, null),
  ('5754d95e-08a7-42b0-89ae-fe4e7a79bffd'::uuid, $pea0$Que pierde el final.$pea0$, false, 3, $pea0$Primero rinde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid, 'opcion_multiple', $pea0$En un cambio de modalidad, ¿qué pasa con las materias que está cursando?$pea0$, $pea0$Aprobadas y regulares se conservan; cursando y libres por nota se recursan.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid and not public.pregunta_en_uso('f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7a732960-2f08-4440-8202-9eda98258923'::uuid, $pea0$Se conservan.$pea0$, false, 1, $pea0$Se conservan las aprobadas y regulares.$pea0$, null::int, null),
  ('219bb522-e84e-4eff-8c34-d2edebbef2a1'::uuid, $pea0$Se recursan.$pea0$, true, 2, $pea0$También las libres por nota.$pea0$, null::int, null),
  ('8429da2f-cea7-4dd8-80ab-fa13605cee02'::uuid, $pea0$Quedan aprobadas.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid, 'opcion_multiple', $pea0$¿Cómo se analiza una equivalencia?$pea0$, $pea0$Se comparan programas, no nombres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid and not public.pregunta_en_uso('1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('92e13484-1c8e-431e-8082-26cffbdedb50'::uuid, $pea0$Por el nombre de la materia.$pea0$, false, 1, $pea0$Se comparan programas.$pea0$, null::int, null),
  ('c2b45cda-d75b-4161-85e0-36deee8b27eb'::uuid, $pea0$Comparando programas: contenidos, objetivos y bibliografía.$pea0$, true, 2, $pea0$Hasta el 70 % del plan.$pea0$, null::int, null),
  ('fca64aa0-0f71-4c07-81ad-4092cc1076bd'::uuid, $pea0$Con la nota de origen.$pea0$, false, 3, $pea0$No es el criterio.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('fa573e29-fcbc-401c-8056-ce97faba976f'::uuid, 'opcion_multiple', $pea0$Un pedido de equivalencia con regla, ¿cuánto tarda?$pea0$, $pea0$Con regla, 3 días hábiles; sin regla, programas, tutor y 30 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fa573e29-fcbc-401c-8056-ce97faba976f'::uuid and not public.pregunta_en_uso('fa573e29-fcbc-401c-8056-ce97faba976f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fa573e29-fcbc-401c-8056-ce97faba976f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b44fe021-2775-46f3-8435-ba8cc7665183'::uuid, $pea0$3 días hábiles, sin programas.$pea0$, true, 1, $pea0$Sin regla tarda 30 días hábiles.$pea0$, null::int, null),
  ('bb57edcf-5441-485d-8e97-755d1e21f9b0'::uuid, $pea0$30 días hábiles.$pea0$, false, 2, $pea0$Eso es sin regla.$pea0$, null::int, null),
  ('9241af24-4fe5-410e-8ff8-218c2bf52f9c'::uuid, $pea0$Una semana.$pea0$, false, 3, $pea0$Son 3 días hábiles.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fa573e29-fcbc-401c-8056-ce97faba976f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid, 'verdadero_falso', $pea0$Si la equivalencia es condicional, la documentación se completa hasta la quinta semana de cursado.$pea0$, $pea0$Si no, las materias quedan libres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', null, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid and not public.pregunta_en_uso('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('17f03012-150c-44c1-83e9-86cf1c7a6ccd'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('74ade634-20d9-4557-8c2c-2e2fa55ee3a2'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid, 'opcion_multiple', $pea0$El tutor rechazó la materia que sugirió el estudiante, pero le reconoció otra. ¿Es un error?$pea0$, $pea0$El tutor decide la equivalencia y puede otorgar otra materia distinta de la sugerida.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid and not public.pregunta_en_uso('c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a55a2daf-c1a3-4cf3-8c6b-804f0057f1cd'::uuid, $pea0$Sí, hay que reclamar.$pea0$, false, 1, $pea0$No es un error.$pea0$, null::int, null),
  ('dd5afafd-93b6-49d7-895b-6953bff3f1f5'::uuid, $pea0$No: el tutor puede reconocer otra materia que considere equivalente.$pea0$, true, 2, $pea0$El detalle está en el portal.$pea0$, null::int, null),
  ('148f9290-65b1-45b0-8be0-e78c74a9dcf2'::uuid, $pea0$Sí, se pierde la equivalencia.$pea0$, false, 3, $pea0$Se reconoce otra materia.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('dced14af-02d7-4c7b-8331-73fa589741c5'::uuid, 'opcion_multiple', $pea0$Un estudiante pide la baja. ¿Qué le aclarás?$pea0$, $pea0$La baja no devuelve lo pagado ni cancela la deuda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'dced14af-02d7-4c7b-8331-73fa589741c5'::uuid and not public.pregunta_en_uso('dced14af-02d7-4c7b-8331-73fa589741c5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'dced14af-02d7-4c7b-8331-73fa589741c5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dab6c6bc-8ff9-4bc7-8eff-4df9f197d885'::uuid, $pea0$Que le devuelven lo pagado.$pea0$, false, 1, $pea0$La baja no tiene reintegro.$pea0$, null::int, null),
  ('9de886c2-7033-431e-80b5-c35c16584a6a'::uuid, $pea0$Que la baja no devuelve lo pagado ni cancela la deuda.$pea0$, true, 2, $pea0$Se pide sin deuda ni libros pendientes.$pea0$, null::int, null),
  ('9f29fa84-0cfc-4fac-8aab-77068353a447'::uuid, $pea0$Que no necesita estar sin deuda.$pea0$, false, 3, $pea0$Sí lo necesita.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('dced14af-02d7-4c7b-8331-73fa589741c5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid, 'opcion_multiple', $pea0$Un estudiante necesita un certificado de alumno regular. ¿Cuál le sirve?$pea0$, $pea0$El certificado de alumno regular del Portal tiene plena validez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid and not public.pregunta_en_uso('c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('61fc6098-4e3f-4c95-85f1-6f2fbe14c5d8'::uuid, $pea0$El del Portal, que tiene plena validez.$pea0$, true, 1, $pea0$Con firma digital, solo si la entidad lo exige.$pea0$, null::int, null),
  ('881ec1b4-af34-45ae-8ce1-dabc46f11c52'::uuid, $pea0$Solo uno en papel firmado.$pea0$, false, 2, $pea0$El del Portal es válido.$pea0$, null::int, null),
  ('7dbc7a8e-51c4-47b3-882a-4f4af23856b1'::uuid, $pea0$Ninguno: lo pide la entidad.$pea0$, false, 3, $pea0$Lo descarga el estudiante.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid, 'opcion_multiple', $pea0$Para una segunda carrera, ¿qué tiene que estar listo antes de derivar a Equivalencias?$pea0$, $pea0$Segunda carrera: legajo de destino creado, sin duplicados, y derivación con los dos legajos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid and not public.pregunta_en_uso('3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('85dc8685-974e-4118-8595-c1f6a0b19ee9'::uuid, $pea0$Nada: se deriva siempre.$pea0$, false, 1, $pea0$Hay un requisito.$pea0$, null::int, null),
  ('3ed5e86d-032f-419b-86be-a6214fd6d6c3'::uuid, $pea0$El legajo de destino creado y sin duplicados.$pea0$, true, 2, $pea0$Se deriva con los dos legajos y las dos carreras.$pea0$, null::int, null),
  ('1b0932df-22a8-4154-8cf8-cff3fc7966a8'::uuid, $pea0$El título de la primera carrera.$pea0$, false, 3, $pea0$No es requisito.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('9da0402a-f354-44a9-820c-441cf4fa4860'::uuid, 'opcion_multiple', $pea0$¿Qué necesita un analítico parcial?$pea0$, $pea0$El analítico parcial necesita documentación completa y tasa vigente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9da0402a-f354-44a9-820c-441cf4fa4860'::uuid and not public.pregunta_en_uso('9da0402a-f354-44a9-820c-441cf4fa4860'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9da0402a-f354-44a9-820c-441cf4fa4860'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b51dc0e4-fd44-4743-8134-c337000a1f65'::uuid, $pea0$DNI, analítico secundario, legajo completo y la tasa paga.$pea0$, true, 1, $pea0$La tasa vale 3 meses.$pea0$, null::int, null),
  ('e0e4aa4a-10e4-4111-8b2c-1f67062c15e9'::uuid, $pea0$Solo pedirlo por mail.$pea0$, false, 2, $pea0$Hace falta documentación y tasa.$pea0$, null::int, null),
  ('c69a46e7-a4f9-4a45-85f7-d1a3aa134495'::uuid, $pea0$El título secundario sin legalizar.$pea0$, false, 3, $pea0$Se pide el legajo completo.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9da0402a-f354-44a9-820c-441cf4fa4860'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('40ee74bf-0b50-435a-8598-091aa193dbbb'::uuid, 'clasificar', $pea0$Una estudiante pasa de ED a EDH. ¿Cómo queda cada materia?$pea0$, $pea0$Lo que ya ganó lo conserva; lo que está en curso se pierde. Entre ED y EDH el Seminario de Práctica regular conserva la regularidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Se conserva","Libre por Pase"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '40ee74bf-0b50-435a-8598-091aa193dbbb'::uuid and not public.pregunta_en_uso('40ee74bf-0b50-435a-8598-091aa193dbbb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '40ee74bf-0b50-435a-8598-091aa193dbbb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cb19cb55-92b9-475b-8997-274fb97afc62'::uuid, $pea0$Materia aprobada$pea0$, false, 1, null, null::int, $pea0$Se conserva$pea0$),
  ('fb69fdf4-bf72-4f9e-8176-c731f86fe762'::uuid, $pea0$Materia regular$pea0$, false, 2, null, null::int, $pea0$Se conserva$pea0$),
  ('09f311da-1a50-43db-882d-05f13c026cf4'::uuid, $pea0$Materia que está cursando$pea0$, false, 3, null, null::int, $pea0$Libre por Pase$pea0$),
  ('4a9921f9-40bd-4f81-8f04-357406ddc9cc'::uuid, $pea0$Materia Libre por Nota$pea0$, false, 4, null, null::int, $pea0$Libre por Pase$pea0$),
  ('847aa026-3263-4577-8710-7bd6bbe31bf5'::uuid, $pea0$Seminario de Práctica regular$pea0$, false, 5, null, null::int, $pea0$Se conserva$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('40ee74bf-0b50-435a-8598-091aa193dbbb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('e903e679-8274-409b-82d3-c62a7f354cc9'::uuid, 'formulario', $pea0$El pase de ED a EDH en el CAU. Completá.$pea0$, $pea0$Va con DNI, legajo, carrera, submodalidad de origen y de destino, CAU de destino y si tiene materias Cursando o Libre por Nota.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área a la que va","opciones":["Gestiones N2","Trámites","Equivalencias","SOPER"]},{"id":"c2","tipo":"select","etiqueta":"Qué es para el CAU","opciones":["Un cambio de submodalidad","Un cambio de carrera","Una baja"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo máximo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Gestiones N2"],"c2":["Un cambio de submodalidad"],"c3":["5","cinco"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e903e679-8274-409b-82d3-c62a7f354cc9'::uuid and not public.pregunta_en_uso('e903e679-8274-409b-82d3-c62a7f354cc9'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid, 'clasificar', $pea0$¿Cuánto tarda cada equivalencia?$pea0$, $pea0$Con regla alcanzan el analítico y el plan legalizados; sin regla, se adjuntan los programas legalizados. Si mezcla las dos, es mixta y se resuelve en partes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["3 días hábiles","30 días hábiles"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid and not public.pregunta_en_uso('6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('211e0ad0-f88d-48a6-899f-860b5267055f'::uuid, $pea0$Con regla (con predictamen)$pea0$, false, 1, null, null::int, $pea0$3 días hábiles$pea0$),
  ('1ca3d589-7e1f-4eb1-8a0f-fdef23ffe059'::uuid, $pea0$Sin regla, la analiza un tutor$pea0$, false, 2, null, null::int, $pea0$30 días hábiles$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('43ff6675-9d6a-4456-899e-5acb9df794a2'::uuid, 'opcion_multiple', $pea0$¿Qué no se da por equivalencia externa? Marcá todas las correctas.$pea0$, $pea0$Se aprueban en Siglo 21. Como máximo se reconoce el 70 % del plan de destino.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '43ff6675-9d6a-4456-899e-5acb9df794a2'::uuid and not public.pregunta_en_uso('43ff6675-9d6a-4456-899e-5acb9df794a2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '43ff6675-9d6a-4456-899e-5acb9df794a2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ad6789a8-6dcd-4fe5-8f9e-6990e9236114'::uuid, $pea0$Práctica Solidaria.$pea0$, true, 1, null, null::int, null),
  ('eabca40f-475e-4af9-892d-da0c72c892fd'::uuid, $pea0$Práctica Profesional.$pea0$, true, 2, null, null::int, null),
  ('27368303-cabb-4409-824a-988e90a0fd77'::uuid, $pea0$Seminario Final.$pea0$, true, 3, null, null::int, null),
  ('331b9272-1a1e-47dc-893f-ed257b16398f'::uuid, $pea0$Cualquier materia común con contenidos equivalentes.$pea0$, false, 4, $pea0$Esas sí se pueden reconocer.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('43ff6675-9d6a-4456-899e-5acb9df794a2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('b217ec03-6458-4fbf-8a11-4608d8b3f72b'::uuid, 'clasificar', $pea0$¿A qué área va cada pedido?$pea0$, $pea0$El alumno regular común se descarga del Portal; con firma digital va a Trámites, igual que el de no sanción. Los analíticos parciales van a Secretaría Académica y el título en trámite, a Operación Títulos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Trámites","Secretaría Académica","Operación Títulos"]}$pea0$::jsonb, null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b217ec03-6458-4fbf-8a11-4608d8b3f72b'::uuid and not public.pregunta_en_uso('b217ec03-6458-4fbf-8a11-4608d8b3f72b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b217ec03-6458-4fbf-8a11-4608d8b3f72b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7854c7a8-ffe2-4d5c-8dbe-2a64285ef3ec'::uuid, $pea0$Certificado de alumno regular con firma digital$pea0$, false, 1, null, null::int, $pea0$Trámites$pea0$),
  ('1b65f99b-7a20-4cb3-875b-ffac21b4f6ec'::uuid, $pea0$Certificado de no sanción$pea0$, false, 2, null, null::int, $pea0$Trámites$pea0$),
  ('694780d5-2295-494d-838e-e8473180ec4d'::uuid, $pea0$Analítico parcial con programas$pea0$, false, 3, null, null::int, $pea0$Secretaría Académica$pea0$),
  ('0b997132-db45-4349-85c1-9da39bed6cd2'::uuid, $pea0$Constancia de título en trámite$pea0$, false, 4, null, null::int, $pea0$Operación Títulos$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b217ec03-6458-4fbf-8a11-4608d8b3f72b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion)
values ('6bf3c70e-ea81-487e-8993-3e3e098d3f17'::uuid, 'formulario', $pea0$Un estudiante tiene una equivalencia "Regular condicional". Completá.$pea0$, $pea0$También quedan Libre las que esté cursando. Si una materia sugerida se rechaza y queda Libre, caen las correlativas que dependen de ella.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Hasta qué semana de cursado tiene para completar la documentación"},{"id":"c2","tipo":"select","etiqueta":"Si no la completa, esas materias quedan","opciones":["Libre","Regular","Aprobadas"]}]}$pea0$::jsonb, $pea0${"c1":["5","5.ª","quinta"],"c2":["Libre"]}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6bf3c70e-ea81-487e-8993-3e3e098d3f17'::uuid and not public.pregunta_en_uso('6bf3c70e-ea81-487e-8993-3e3e098d3f17'::uuid);
