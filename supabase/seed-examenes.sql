-- Generado por scripts/importar-examenes.mts a partir de contenido/examenes. No editar a mano.

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('1cf1aea3-4069-410b-84ac-766195e7a2c9'::uuid, $pea0$Examen final: Aranceles, becas y pagos$pea0$, 'integrador', '6b54eb6c-d227-47ed-8717-9d6b6a2dbe62'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('4c3506a2-835f-4417-8d99-5e73da5aac23'::uuid, '1cf1aea3-4069-410b-84ac-766195e7a2c9'::uuid, '6b54eb6c-d227-47ed-8717-9d6b6a2dbe62'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('ceb1ebb4-1aae-4ae4-8ab5-4c24bfcab917'::uuid, '1cf1aea3-4069-410b-84ac-766195e7a2c9'::uuid, '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('32085046-7676-43c9-8ce7-9c50e1de075a'::uuid, $pea0$Examen del módulo: Aranceles y pagos$pea0$, 'modulo', '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('c319dbfb-468e-4fc0-8dfd-c3f9309ed31c'::uuid, '1cf1aea3-4069-410b-84ac-766195e7a2c9'::uuid, '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('b2a259f6-8327-411b-8c73-3ef031c869da'::uuid, $pea0$Examen del módulo: Becas y beneficios$pea0$, 'modulo', '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid, 'opcion_multiple', $pea0$Un estudiante de grado en EDH va a cursar 5 materias en el semestre. ¿Qué paga?$pea0$, $pea0$En grado a distancia, de 4 a 6 materias se paga el semestre completo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('33406d3d-9a82-40c6-8470-6245741f6f15'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene deuda de un período anterior y quiere pagar la matrícula actual. ¿Qué pasa con su pago?$pea0$, $pea0$Todo pago va primero a la deuda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid, 'opcion_multiple', $pea0$Un estudiante pagó ayer y el ticket sigue pendiente. ¿Qué le decís?$pea0$, $pea0$El pago puede tardar 72 horas hábiles; el reclamo se hace pasado ese plazo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid, 'opcion_multiple', $pea0$Un estudiante pide que le devuelvan la matrícula porque cambió de opinión. ¿Qué le decís?$pea0$, $pea0$No hay reintegro habitual y la matrícula no se devuelve.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c8ae3798-6378-481f-82b3-b4c18989358f'::uuid, 'opcion_multiple', $pea0$Una ingresante pagó matrícula y Ticket A, no aprobó materias y no se pudo adaptar. ¿Qué le ofrecés?$pea0$, $pea0$La Garantía de Adaptación es para ingresantes sin materias aprobadas, hasta 2 años del ingreso.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid, 'verdadero_falso', $pea0$El asesor puede pedir la Garantía de Adaptación impersonando al estudiante.$pea0$, $pea0$La autogestión es exclusiva del estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid and not public.pregunta_en_uso('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2751e5bf-fd51-4c92-8c86-bc201b1c22fe'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('7e358e08-83ea-4450-8dc8-752396b8e985'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere darse de baja. ¿Qué es lo primero?$pea0$, $pea0$En una baja: escuchar, ofrecer alternativas y derivar a Grupo de Riesgo sin prometer.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('552b5625-a6ba-4c9d-80af-25ffc60d9afa'::uuid, 'formulario', $pea0$Un estudiante pagó hace dos días hábiles y el ticket sigue pendiente en Pago Electrónico. Completá cómo lo gestionás.$pea0$, $pea0$El pago no imputado se reclama pasadas 72 horas hábiles y va a SOPER según el medio de pago; tarda 3 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Desde cuándo se puede reclamar (horas hábiles desde la fecha real de pago)"},{"id":"c2","tipo":"select","etiqueta":"Área a la que se deriva el pago no imputado","opciones":["SOPER","Cobranzas","Tesorería","Grupo de Riesgo"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo de respuesta (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["72","72 horas","72 horas hábiles"],"c2":["SOPER"],"c3":["3","tres"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '552b5625-a6ba-4c9d-80af-25ffc60d9afa'::uuid and not public.pregunta_en_uso('552b5625-a6ba-4c9d-80af-25ffc60d9afa'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c41a7acb-ca7c-48a5-8cd9-e339e6060786'::uuid, 'ordenar', $pea0$Un ingresante quiere la Garantía de Adaptación y además pasarse a otra carrera. Ordená la gestión manual.$pea0$, $pea0$Con pase o con varios legajos la gestión es manual: primero se valida, se carga a N2 y se aplica la garantía antes del pase, nunca al revés.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4f39ad5b-f269-4aed-8de1-554c51163fa4'::uuid, 'clasificar', $pea0$¿A qué área derivás cada caso?$pea0$, $pea0$Traspaso por pago imputado por error: SOPER. Ticket que no se genera: Cobranzas. Libre deuda con error: Tesorería. Reintegro asociado a una baja: Grupo de Riesgo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["SOPER","Cobranzas","Tesorería","Grupo de Riesgo"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d9313963-d10e-4549-8762-3b54ddba89c9'::uuid, 'opcion_multiple', $pea0$Una estudiante pide anular un pago que hizo con Mobbex en una cuota hace tres horas. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Salvo en el pago duplicado, anular un pago genera deuda y Cobranzas da de baja administrativa el legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d58471e1-73bf-4078-8962-c21182d210cd'::uuid, 'formulario', $pea0$Un estudiante de grado en ED pagó Ticket A y Ticket B y no cursó ninguna materia. Terminó el semestre. Completá.$pea0$, $pea0$En ED y EDH se reconocen los aranceles de cursado, nunca la matrícula. Solo se deriva si una falla impide hacerlo desde el botón.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Cuánto del cursado se le puede reconocer","opciones":["hasta el 40 % del Ticket B","hasta el 50 %","hasta el 100 % del cursado"]},{"id":"c2","tipo":"select","etiqueta":"¿Se reconoce la matrícula?","opciones":["Sí","No"]},{"id":"c3","tipo":"select","etiqueta":"Desde dónde lo pide","opciones":["El botón de nota de crédito por período no cursado","Un ticket a SOPER","Un correo a Cobranzas"]}]}$pea0$::jsonb, $pea0${"c1":["hasta el 100 % del cursado"],"c2":["No"],"c3":["El botón de nota de crédito por período no cursado"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd58471e1-73bf-4078-8962-c21182d210cd'::uuid and not public.pregunta_en_uso('d58471e1-73bf-4078-8962-c21182d210cd'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a2451a6e-865c-45cc-8848-51233beadadf'::uuid, 'clasificar', $pea0$Grado en ED o EDH. ¿Qué paga cada estudiante además de la matrícula?$pea0$, $pea0$De 1 a 3 materias, el paquete de hasta 3; de 4 a 6, Ticket A + Ticket B. Si entra en el B, solo el Ticket B y hasta 3 materias.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Paquete de hasta 3","Semestre completo","Ticket B"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a2451a6e-865c-45cc-8848-51233beadadf'::uuid and not public.pregunta_en_uso('a2451a6e-865c-45cc-8848-51233beadadf'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a2451a6e-865c-45cc-8848-51233beadadf'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7e2a4860-7b0f-497c-890b-4c71eff1766e'::uuid, $pea0$Va a cursar 2 materias en el semestre$pea0$, false, 1, null, null::int, $pea0$Paquete de hasta 3$pea0$),
  ('52b748bf-d9ff-430f-85da-4de0a00fd73b'::uuid, $pea0$Va a cursar 5 materias en el semestre$pea0$, false, 2, null, null::int, $pea0$Semestre completo$pea0$),
  ('01ab4699-7500-49c7-84a9-956e5da2e326'::uuid, $pea0$Empieza recién en el Subperíodo B con 3 materias$pea0$, false, 3, null, null::int, $pea0$Ticket B$pea0$),
  ('d581521e-128f-4e43-85f9-62ef01a63cff'::uuid, $pea0$Va a cursar 6 materias$pea0$, false, 4, null, null::int, $pea0$Semestre completo$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a2451a6e-865c-45cc-8848-51233beadadf'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('bfb06122-ba4d-44bb-847b-ee05a89015ef'::uuid, 'formulario', $pea0$Completá los topes de materias por semestre.$pea0$, $pea0$Las extras no tienen becas ni beneficios; los ingresantes las suman recién después del primer cuatrimestre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Extras por semestre"},{"id":"c2","tipo":"texto","etiqueta":"Tope con extras en grado"},{"id":"c3","tipo":"texto","etiqueta":"Tope con extras en pregrado"},{"id":"c4","tipo":"texto","etiqueta":"Materias de verano como máximo"}]}$pea0$::jsonb, $pea0${"c1":["2","dos"],"c2":["8","ocho"],"c3":["6","seis"],"c4":["4","cuatro"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'bfb06122-ba4d-44bb-847b-ee05a89015ef'::uuid and not public.pregunta_en_uso('bfb06122-ba4d-44bb-847b-ee05a89015ef'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('bb167ec3-d674-4ed1-8883-1b34a8430bc6'::uuid, 'formulario', $pea0$Un estudiante de grado pagó A y B y cursó 2 materias. Terminó el semestre. Completá la nota de crédito.$pea0$, $pea0$Antes, validá que no haya una nota de crédito previa por lo mismo. En pregrado los porcentajes son otros.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Cuánto se le puede reconocer","opciones":["Hasta el 40 % del Ticket B","Hasta el 100 % del cursado","Hasta el 50 %"]},{"id":"c2","tipo":"select","etiqueta":"¿Se reconoce la matrícula?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["Hasta el 40 % del Ticket B"],"c2":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'bb167ec3-d674-4ed1-8883-1b34a8430bc6'::uuid and not public.pregunta_en_uso('bb167ec3-d674-4ed1-8883-1b34a8430bc6'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('83569c7d-8ec7-4216-8d43-790c99d5ec3b'::uuid, 'clasificar', $pea0$Nota de crédito por período no cursado en grado. ¿Cuánto se reconoce?$pea0$, $pea0$Se pide desde el botón de nota de crédito por período no cursado en SGU o Campus.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Hasta el 50 %","Hasta el 100 % del cursado","Hasta el 40 % del Ticket B"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83569c7d-8ec7-4216-8d43-790c99d5ec3b'::uuid and not public.pregunta_en_uso('83569c7d-8ec7-4216-8d43-790c99d5ec3b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '83569c7d-8ec7-4216-8d43-790c99d5ec3b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ce8df4d5-8894-4850-8f17-e0fd76cbdab9'::uuid, $pea0$Pagó solo el Ticket B y no cursó$pea0$, false, 1, null, null::int, $pea0$Hasta el 50 %$pea0$),
  ('abbb1ff9-2603-41f8-8970-5bcfb01176f3'::uuid, $pea0$Pagó A y B y no cursó ninguna$pea0$, false, 2, null, null::int, $pea0$Hasta el 100 % del cursado$pea0$),
  ('ea2c22c0-1ec6-403e-8d01-706ead1aae44'::uuid, $pea0$Pagó A y B y cursó de 1 a 3 materias$pea0$, false, 3, null, null::int, $pea0$Hasta el 40 % del Ticket B$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('83569c7d-8ec7-4216-8d43-790c99d5ec3b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5d70971f-a93f-4dd8-8aa7-c1923e0d66df'::uuid, 'formulario', $pea0$Un estudiante pagó hace 5 días hábiles en efectivo y el ticket sigue pendiente. Completá lo que validás.$pea0$, $pea0$Validás medio, importe, comprobante, concepto y si pidió factura a nombre de una empresa. Plazo: 3 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Desde qué fecha se cuentan las 72 horas hábiles","opciones":["La fecha real de pago","La fecha del reclamo","La fecha del ticket"]},{"id":"c2","tipo":"select","etiqueta":"Qué revisás en la Cuenta","opciones":["Que no figure como saldo a favor","Su promedio","Sus materias"]},{"id":"c3","tipo":"select","etiqueta":"Área","opciones":["SOPER","Cobranzas","Tesorería"]}]}$pea0$::jsonb, $pea0${"c1":["La fecha real de pago"],"c2":["Que no figure como saldo a favor"],"c3":["SOPER"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5d70971f-a93f-4dd8-8aa7-c1923e0d66df'::uuid and not public.pregunta_en_uso('5d70971f-a93f-4dd8-8aa7-c1923e0d66df'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('542648fb-5fe2-404c-86df-9a4bc51651c4'::uuid, 'ordenar', $pea0$Un estudiante pagó matrícula y Ticket A pero solo va a cursar en el período B. Ordená la gestión.$pea0$, $pea0$Si está inscripto en el A con actividad, no corresponde; sin actividad, se pide la anulación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '542648fb-5fe2-404c-86df-9a4bc51651c4'::uuid and not public.pregunta_en_uso('542648fb-5fe2-404c-86df-9a4bc51651c4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '542648fb-5fe2-404c-86df-9a4bc51651c4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('45c84336-fae5-41a1-8578-3bccc10775e6'::uuid, $pea0$Verificar en qué período quiere cursar y cuántas materias$pea0$, false, 1, null, 1::int, null),
  ('26ccccc5-fae0-44c1-8267-50c0effc6c81'::uuid, $pea0$Si no se inscribió en el A y tiene el B pendiente, intentar anular el ticket desde la botonera$pea0$, false, 2, null, 2::int, null),
  ('4b42c17e-b64a-48d6-8ecb-94228632e472'::uuid, $pea0$Derivar a SOPER como "Traspaso de aranceles por pago imputado erróneamente", con carrera, modalidad, tickets y materias de cada período$pea0$, false, 3, null, 3::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('542648fb-5fe2-404c-86df-9a4bc51651c4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3c104010-d230-4e60-8c8a-0ecc97ef39bd'::uuid, 'clasificar', $pea0$Traspaso de fondos entre estudiantes. ¿Corresponde?$pea0$, $pea0$No se ofrecen traspasos entre estudiantes. Si el cedente se da de baja, lo maneja Grupo de Riesgo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Corresponde","No corresponde"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3c104010-d230-4e60-8c8a-0ecc97ef39bd'::uuid and not public.pregunta_en_uso('3c104010-d230-4e60-8c8a-0ecc97ef39bd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3c104010-d230-4e60-8c8a-0ecc97ef39bd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('667415ef-2a57-444d-83e6-fa0c7a48b9e9'::uuid, $pea0$Pagó por error desde el Pago Electrónico de otro estudiante$pea0$, false, 1, null, null::int, $pea0$Corresponde$pea0$),
  ('7784f82d-a11a-4146-8aab-d5d2164d1937'::uuid, $pea0$El cedente se da de baja$pea0$, false, 2, null, null::int, $pea0$Corresponde$pea0$),
  ('896236f9-fdf0-4e19-8ff5-d5a1c33b6f54'::uuid, $pea0$Un estudiante quiere regalarle su saldo a un compañero$pea0$, false, 3, null, null::int, $pea0$No corresponde$pea0$),
  ('38d78289-3379-4b2a-818a-57a64a933a55'::uuid, $pea0$Lo ofrece el asesor como solución a un pedido de baja$pea0$, false, 4, null, null::int, $pea0$No corresponde$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3c104010-d230-4e60-8c8a-0ecc97ef39bd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('41252691-763c-46b4-8c18-7f36d239487b'::uuid, 'formulario', $pea0$Traspaso entre alumnos que sí corresponde. Completá.$pea0$, $pea0$Van también los DNI. Al cedente le queda la deuda, sin los recargos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["SOPER","Cobranzas","Becas"]},{"id":"c2","tipo":"select","etiqueta":"Qué documento firman","opciones":["Un acuerdo firmado por los dos, legalizado por el CAU","Una nota a la Rectora","Nada"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["SOPER"],"c2":["Un acuerdo firmado por los dos, legalizado por el CAU"],"c3":["10","diez"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '41252691-763c-46b4-8c18-7f36d239487b'::uuid and not public.pregunta_en_uso('41252691-763c-46b4-8c18-7f36d239487b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('37442e9c-e7a1-49e8-8940-d2b1152787a2'::uuid, 'opcion_multiple', $pea0$Una promoción no se aplicó por error de sistemas y vence mañana. El estudiante tiene un ticket que muestra que quería pagar en plazo. ¿Qué hacés?$pea0$, $pea0$Adjuntás la captura de e-pagos con el importe y la de precios para ese legajo y fecha.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '37442e9c-e7a1-49e8-8940-d2b1152787a2'::uuid and not public.pregunta_en_uso('37442e9c-e7a1-49e8-8940-d2b1152787a2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '37442e9c-e7a1-49e8-8940-d2b1152787a2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ad255bfe-7022-4cae-8652-f3e7b3d8e1dd'::uuid, $pea0$Que pague el precio completo y después reclame.$pea0$, false, 1, $pea0$Si es error de sistemas, no paga el precio completo.$pea0$, null::int, null),
  ('66c9ca88-d326-4846-8047-eb988a581bd6'::uuid, $pea0$Tomás un pago a cuenta por el importe con promoción y derivás a SOPER "NC Promoción NO aplicada" con la fase.$pea0$, true, 2, $pea0$Es lo indicado cuando vence en 48 horas o ya venció.$pea0$, null::int, null),
  ('2a729a52-9402-455e-80f4-545c86b099fb'::uuid, $pea0$Derivás a Cobranzas para que aplique el descuento.$pea0$, false, 3, $pea0$Eso es cuando faltan más de 48 horas.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('37442e9c-e7a1-49e8-8940-d2b1152787a2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('97814167-cce7-4f27-8423-a29a711929e0'::uuid, 'clasificar', $pea0$¿Adónde va cada nota de crédito?$pea0$, $pea0$"NC Recupero" va a Cobranzas; con deuda de períodos anteriores, a SOPER como "NC Promoción no aplicada".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["SOPER","Cobranzas"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '97814167-cce7-4f27-8423-a29a711929e0'::uuid and not public.pregunta_en_uso('97814167-cce7-4f27-8423-a29a711929e0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '97814167-cce7-4f27-8423-a29a711929e0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('98869bd9-d677-4af8-8c50-fe6062351421'::uuid, $pea0$Beca vigente al pagar que no se aplicó$pea0$, false, 1, null, null::int, $pea0$SOPER$pea0$),
  ('b37f9692-37e6-464a-8069-ec22a9633953'::uuid, $pea0$Promoción no aplicada que vence en más de 48 horas$pea0$, false, 2, null, null::int, $pea0$Cobranzas$pea0$),
  ('991c3c91-7609-4d90-8808-9ae36c57a136'::uuid, $pea0$Diferencia de aranceles por cambio de modalidad$pea0$, false, 3, null, null::int, $pea0$SOPER$pea0$),
  ('eb214d72-7bf2-4100-894f-01bf517183f3'::uuid, $pea0$Generó los tickets de recupero y no ve la promoción$pea0$, false, 4, null, null::int, $pea0$Cobranzas$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('97814167-cce7-4f27-8423-a29a711929e0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('64b6764c-100d-4faf-8ccd-3473921e75b8'::uuid, 'opcion_multiple', $pea0$Un estudiante pagó el 1 de marzo y su beca quedó vigente el 15 de marzo. Pide la nota de crédito por beca no aplicada. ¿Corresponde?$pea0$, $pea0$La vigencia se valida en el listado de becas o en el ticket donde se otorgó.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '64b6764c-100d-4faf-8ccd-3473921e75b8'::uuid and not public.pregunta_en_uso('64b6764c-100d-4faf-8ccd-3473921e75b8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '64b6764c-100d-4faf-8ccd-3473921e75b8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8e0dc76d-019c-4ea0-8197-f43bd84a536b'::uuid, $pea0$Sí, la beca es de todo el semestre.$pea0$, false, 1, $pea0$Las becas no son retroactivas.$pea0$, null::int, null),
  ('bb066c00-a0e4-4e62-8de5-01f815484abc'::uuid, $pea0$No: pagó antes de que estuviera vigente y las becas no son retroactivas.$pea0$, true, 2, $pea0$Se valida la fecha del pago contra la vigencia.$pea0$, null::int, null),
  ('d1390709-433a-47ca-856a-adf11f507688'::uuid, $pea0$Sí, si lo pide antes de fin de mes.$pea0$, false, 3, $pea0$No depende de eso.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('64b6764c-100d-4faf-8ccd-3473921e75b8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2f957aec-3a2f-473f-8d95-38e73fce90ac'::uuid, 'formulario', $pea0$Un estudiante tiene dos matrículas sin pagar y dejó de cursar en EDH. Completá lo de recupero.$pea0$, $pea0$Hay que ofrecerlo de forma proactiva. Lo que paga vuelve como descuento fijo el semestre siguiente, mitad en A y mitad en B.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Descuento sobre los aranceles"},{"id":"c2","tipo":"select","etiqueta":"Cómo tiene que pagar","opciones":["Todo el semestre de una vez","Primero la matrícula y después los aranceles","En cuotas mensuales"]},{"id":"c3","tipo":"select","etiqueta":"¿Aplica en PD?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["60","60 %","60%"],"c2":["Todo el semestre de una vez"],"c3":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2f957aec-3a2f-473f-8d95-38e73fce90ac'::uuid and not public.pregunta_en_uso('2f957aec-3a2f-473f-8d95-38e73fce90ac'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('705ccc7b-3253-437c-8c89-6af1a1db422b'::uuid, 'clasificar', $pea0$Recupero: ¿qué hacés según lo que decide?$pea0$, $pea0$Al aceptar, se cierra el ticket como Grupo Recupero, "Alumno recupero".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Tomás el pago y cerrás en primera línea","Derivás a Grupo Recupero","Derivás a Grupo Recupero con el motivo","Riesgo de Baja"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '705ccc7b-3253-437c-8c89-6af1a1db422b'::uuid and not public.pregunta_en_uso('705ccc7b-3253-437c-8c89-6af1a1db422b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '705ccc7b-3253-437c-8c89-6af1a1db422b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3ff91c3f-6f5f-4f1a-8473-86ea69262b7f'::uuid, $pea0$Acepta y paga$pea0$, false, 1, null, null::int, $pea0$Tomás el pago y cerrás en primera línea$pea0$),
  ('a0bd1bf2-304f-4e52-8bea-ab6f75732586'::uuid, $pea0$Le interesa pero no puede pagar ahora$pea0$, false, 2, null, null::int, $pea0$Derivás a Grupo Recupero$pea0$),
  ('33b2c973-fdee-4946-8acb-6e242e0a6ecf'::uuid, $pea0$Rechaza la propuesta$pea0$, false, 3, null, null::int, $pea0$Derivás a Grupo Recupero con el motivo$pea0$),
  ('f236b3b9-0c1f-4dd4-8840-a8ceea48f634'::uuid, $pea0$Quiere darse de baja$pea0$, false, 4, null, null::int, $pea0$Riesgo de Baja$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('705ccc7b-3253-437c-8c89-6af1a1db422b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e08e2fcc-d4e4-4a44-8885-091c0c6d24ba'::uuid, 'formulario', $pea0$Libre deuda con error. Completá según el caso.$pea0$, $pea0$Con deuda real, la tipificación es "Análisis motivo de deuda".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Si no hay deuda real, área","opciones":["Tesorería","SOPER","Cobranzas"]},{"id":"c2","tipo":"select","etiqueta":"Si la deuda existe, área","opciones":["SOPER","Tesorería","Becas"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo de los dos casos (horas hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Tesorería"],"c2":["SOPER"],"c3":["72","setenta y dos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e08e2fcc-d4e4-4a44-8885-091c0c6d24ba'::uuid and not public.pregunta_en_uso('e08e2fcc-d4e4-4a44-8885-091c0c6d24ba'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('31035c77-6da3-4dc4-8bf6-9e99b209fb11'::uuid, 'ordenar', $pea0$Un estudiante quiere facturar a nombre de su empresa al pagar. Ordená los pasos en Pago Electrónico.$pea0$, $pea0$El tercero tiene que estar registrado en AFIP. Si no está vinculado a la empresa, presenta el formulario firmado y sellado con la constancia de ARCA, todos los semestres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '31035c77-6da3-4dc4-8bf6-9e99b209fb11'::uuid and not public.pregunta_en_uso('31035c77-6da3-4dc4-8bf6-9e99b209fb11'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '31035c77-6da3-4dc4-8bf6-9e99b209fb11'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5a00ef1c-84de-4a6d-881c-783d49614828'::uuid, $pea0$Entrar a Datos de facturación$pea0$, false, 1, null, 1::int, null),
  ('ecef3fdf-69e5-4b15-88a7-aed8a500ae0d'::uuid, $pea0$Editar y asociar el CUIT$pea0$, false, 2, null, 2::int, null),
  ('24aa02f4-408c-443f-8a1b-ebf2c1a0576c'::uuid, $pea0$Completar los datos de la empresa$pea0$, false, 3, null, 3::int, null),
  ('ba98f278-591f-4295-8e63-0b0f0d167ccd'::uuid, $pea0$Pagar: la factura llega a su correo y al que indique$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('31035c77-6da3-4dc4-8bf6-9e99b209fb11'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9d15e718-8308-40c8-8ac6-9c42143b4fa9'::uuid, 'opcion_multiple', $pea0$Aparece el aviso de CUIT nominado por AGIP y el estudiante ya pagó. ¿Qué tiene que hacer para la refacturación?$pea0$, $pea0$La emisión va a Administración como "Pedido de Facturación a una Empresa". Plazo: 72 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9d15e718-8308-40c8-8ac6-9c42143b4fa9'::uuid and not public.pregunta_en_uso('9d15e718-8308-40c8-8ac6-9c42143b4fa9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9d15e718-8308-40c8-8ac6-9c42143b4fa9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b1bfe91f-d8cd-4c2f-8ab5-ee583e0bb806'::uuid, $pea0$Nada, se corrige solo.$pea0$, false, 1, $pea0$Hay un paso previo.$pea0$, null::int, null),
  ('79717f6e-8ec0-40ac-8a6b-64b00717d77f'::uuid, $pea0$Primero pagar la percepción por Pago Electrónico.$pea0$, true, 2, $pea0$Es el paso para refacturar.$pea0$, null::int, null),
  ('1e183a31-ed26-4f88-8a4b-486cd9efcb30'::uuid, $pea0$Pedir la anulación del pago.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9d15e718-8308-40c8-8ac6-9c42143b4fa9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ba1cf6b6-23f7-4001-8a27-8f64fafbb2d9'::uuid, 'opcion_multiple', $pea0$Un pago con dos tarjetas: la segunda operación no se aprobó. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Lo mismo si se cierra la página antes de terminar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ba1cf6b6-23f7-4001-8a27-8f64fafbb2d9'::uuid and not public.pregunta_en_uso('ba1cf6b6-23f7-4001-8a27-8f64fafbb2d9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ba1cf6b6-23f7-4001-8a27-8f64fafbb2d9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('86d891a1-c2a6-4e81-8515-0fb0fb70d14e'::uuid, $pea0$El pago entero se anula.$pea0$, true, 1, null, null::int, null),
  ('edc0f7c0-0f9b-4688-83ab-5af520d926f0'::uuid, $pea0$No queda pagado a medias.$pea0$, true, 2, null, null::int, null),
  ('31bbf060-b20e-47fd-8a92-bcb0ee1568e1'::uuid, $pea0$Queda pagada la parte de la primera tarjeta.$pea0$, false, 3, $pea0$Se anula todo.$pea0$, null::int, null),
  ('1aa8972c-1a6d-4563-8c13-49560a5217c7'::uuid, $pea0$Se genera una nota de crédito automática por la primera parte.$pea0$, false, 4, $pea0$No queda pagado nada.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ba1cf6b6-23f7-4001-8a27-8f64fafbb2d9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('142b5409-7a98-4837-8a6b-bd2dd48eeed4'::uuid, 'clasificar', $pea0$¿Qué medio de pago le sugerís a cada estudiante?$pea0$, $pea0$Recargos, cuotas y bancos están en el documento oficial: verificalo siempre antes de asesorar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Rebanking","Go Cuotas","Mobbex","Cupón de Rapipago o Pago Fácil"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '142b5409-7a98-4837-8a6b-bd2dd48eeed4'::uuid and not public.pregunta_en_uso('142b5409-7a98-4837-8a6b-bd2dd48eeed4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '142b5409-7a98-4837-8a6b-bd2dd48eeed4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('74e87b37-9277-47b2-8c2c-5cf8d27d85ad'::uuid, $pea0$No tiene tarjeta de crédito y quiere cuotas$pea0$, false, 1, null, null::int, $pea0$Rebanking$pea0$),
  ('10505915-0f22-46a5-847c-4f875eb3091b'::uuid, $pea0$Quiere pagar con débito en cuotas$pea0$, false, 2, null, null::int, $pea0$Go Cuotas$pea0$),
  ('adc331fa-0486-41a6-8dcc-21d0aacb4ac4'::uuid, $pea0$Quiere descuento pagando en una cuota$pea0$, false, 3, null, null::int, $pea0$Mobbex$pea0$),
  ('8eb54c80-8629-4c0c-8303-d1a8b47d2481'::uuid, $pea0$Quiere pagar en efectivo$pea0$, false, 4, null, null::int, $pea0$Cupón de Rapipago o Pago Fácil$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('142b5409-7a98-4837-8a6b-bd2dd48eeed4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d4e419aa-4592-478f-81c2-1ceeb0153e1d'::uuid, 'opcion_multiple', $pea0$Le rechazan un pago con tarjeta a un estudiante. ¿Qué le sugerís primero?$pea0$, $pea0$Puede ser el límite, una autorización pendiente o una regla de la tarjeta.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd4e419aa-4592-478f-81c2-1ceeb0153e1d'::uuid and not public.pregunta_en_uso('d4e419aa-4592-478f-81c2-1ceeb0153e1d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd4e419aa-4592-478f-81c2-1ceeb0153e1d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('852f8cdb-69e5-4e6a-8bfb-3f0699fd8265'::uuid, $pea0$Que derive a Cobranzas.$pea0$, false, 1, $pea0$No es un error de la Universidad.$pea0$, null::int, null),
  ('a3a4b80c-521d-44a4-8ca0-e520ba6d804c'::uuid, $pea0$Revisar que haya tipeado el número y la fecha de vencimiento, y probar un monto menor, como matrícula y Ticket A.$pea0$, true, 2, $pea0$El rechazo lo resuelve el estudiante con su banco.$pea0$, null::int, null),
  ('2ea7b2ff-33ed-4320-8324-40a9face4b42'::uuid, $pea0$Que use una tarjeta de otra persona.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d4e419aa-4592-478f-81c2-1ceeb0153e1d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9573ce15-96c8-4ee9-8467-e3578f23f7af'::uuid, 'formulario', $pea0$Un estudiante sin actividad académica hace un año y medio vuelve a estudiar. Completá.$pea0$, $pea0$Sin actividad por más de 1 año calendario queda en baja administrativa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"En qué situación está","opciones":["Baja administrativa","Regular","Suspendido"]},{"id":"c2","tipo":"select","etiqueta":"Qué tiene que hacer","opciones":["Matricularse de nuevo","Nada","Pedir una equivalencia"]}]}$pea0$::jsonb, $pea0${"c1":["Baja administrativa"],"c2":["Matricularse de nuevo"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9573ce15-96c8-4ee9-8467-e3578f23f7af'::uuid and not public.pregunta_en_uso('9573ce15-96c8-4ee9-8467-e3578f23f7af'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid, 'opcion_multiple', $pea0$Una estudiante tiene el beneficio familiar y le otorgan una beca. ¿Qué pasa?$pea0$, $pea0$Una beca y un beneficio no se acumulan: se aplica el que más conviene.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid, 'opcion_multiple', $pea0$Una postulación a beca llegó completa. ¿Qué hacés?$pea0$, $pea0$Completa, se deriva a Becas sin tocar el formulario; incompleta, se cierra y la pide de nuevo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid, 'verdadero_falso', $pea0$Las becas son retroactivas al inicio del semestre.$pea0$, $pea0$Becas y beneficios duran un semestre y no son retroactivos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid and not public.pregunta_en_uso('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8bd075f1-d096-41b6-8f8e-baeaff84f98b'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('0d13a145-9f6f-4c0a-8eb7-5a63676f5265'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid, 'opcion_multiple', $pea0$Un estudiante con promedio 9 tiene una sola materia para recibirse. ¿Qué beneficio le corresponde?$pea0$, $pea0$Persistencia: 30 % del arancel, promedio 8 y 1 o 2 materias por cursar, una vez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3093d264-e25d-4002-8470-c22705b0086c'::uuid, 'opcion_multiple', $pea0$¿Qué piden las becas de ayuda económica?$pea0$, $pea0$Ayuda económica: promedio 8, 2 aprobadas y vulnerabilidad comprobable.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('139c9f1d-c27e-44b6-848d-feaaefc43dee'::uuid, 'clasificar', $pea0$¿Qué es cada caso: beca o beneficio?$pea0$, $pea0$La beca se otorga por mérito; el beneficio, por una situación o cualidad del estudiante, sin mirar lo académico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Beca","Beneficio"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('01b9b241-6f57-4941-8f44-a6a908f7bf83'::uuid, 'formulario', $pea0$Un estudiante con promedio 8,5 y dos materias por cursar pregunta por el beneficio de persistencia sobre los aranceles. Completá.$pea0$, $pea0$Es un 30 % sobre el arancel, lo pide el propio estudiante en el Portal y se aplica una sola vez en toda la carrera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Porcentaje sobre el arancel"},{"id":"c2","tipo":"select","etiqueta":"Quién lo pide","opciones":["El estudiante desde su Portal","El asesor con el botón de imitar","Becas por HubSpot"]},{"id":"c3","tipo":"select","etiqueta":"Cuántas veces en la carrera","opciones":["Una sola vez","Una por semestre","Sin límite"]}]}$pea0$::jsonb, $pea0${"c1":["30","30 %","30%"],"c2":["El estudiante desde su Portal"],"c3":["Una sola vez"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '01b9b241-6f57-4941-8f44-a6a908f7bf83'::uuid and not public.pregunta_en_uso('01b9b241-6f57-4941-8f44-a6a908f7bf83'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0fbb6ecb-068c-460a-8dd4-73e9d7c20027'::uuid, 'ordenar', $pea0$Llega un ticket de "Solicitud de beca" desde el formulario de La Nube. Ordená lo que hacés.$pea0$, $pea0$Si ya está aplicada, se resuelve en el momento. Si falta documentación, se cierra con un comentario público que indica qué corregir.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e19ffd07-cf58-40bb-8486-1a9012ba29e1'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de todas las becas? Marcá todas las correctas.$pea0$, $pea0$Primero se aplica la beca y después la promoción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('912c68e8-3e8d-4800-85c5-5640df2f3b5a'::uuid, 'formulario', $pea0$Un estudiante completó el formulario de beca en La Nube. Completá qué se genera.$pea0$, $pea0$Después revisás la documentación y los requisitos académicos antes de derivar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué se genera solo","opciones":["Un ticket de HubSpot","Un correo al CAU","Nada"]},{"id":"c2","tipo":"select","etiqueta":"En qué vista aparece","opciones":["Postulaciones de Becas Servicios","Riesgo de baja","Gestiones N2"]},{"id":"c3","tipo":"select","etiqueta":"Asunto del ticket","opciones":["Solicitud de beca","Beca familiar directo","NC beca no aplicada"]}]}$pea0$::jsonb, $pea0${"c1":["Un ticket de HubSpot"],"c2":["Postulaciones de Becas Servicios"],"c3":["Solicitud de beca"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '912c68e8-3e8d-4800-85c5-5640df2f3b5a'::uuid and not public.pregunta_en_uso('912c68e8-3e8d-4800-85c5-5640df2f3b5a'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('89fce2a1-504c-4a34-8eeb-9403805abcec'::uuid, 'clasificar', $pea0$¿Qué es cada descuento?$pea0$, $pea0$Las becas son por mérito; los beneficios, por una situación o cualidad, sin mirar lo académico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Beneficio","Beca"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '89fce2a1-504c-4a34-8eeb-9403805abcec'::uuid and not public.pregunta_en_uso('89fce2a1-504c-4a34-8eeb-9403805abcec'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '89fce2a1-504c-4a34-8eeb-9403805abcec'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f346b058-780c-4cd2-8f54-a642c822e34c'::uuid, $pea0$Familiar directo$pea0$, false, 1, null, null::int, $pea0$Beneficio$pea0$),
  ('044ff228-6ec3-4a83-83a2-1969c33d76ea'::uuid, $pea0$Empresa amiga$pea0$, false, 2, null, null::int, $pea0$Beneficio$pea0$),
  ('bfcdf0ac-885e-4457-8a70-d67a5607222e'::uuid, $pea0$Mejor promedio del colegio$pea0$, false, 3, null, null::int, $pea0$Beca$pea0$),
  ('85e70346-9d46-4d3e-856f-b387d160f04f'::uuid, $pea0$Doble titulación$pea0$, false, 4, null, null::int, $pea0$Beneficio$pea0$),
  ('cd73bdb5-ae6a-41a5-870d-b9f247b376e5'::uuid, $pea0$Talentos en situación vulnerable$pea0$, false, 5, null, null::int, $pea0$Beca$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('89fce2a1-504c-4a34-8eeb-9403805abcec'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e234dea9-7344-44ce-80fb-55caefe828a8'::uuid, 'formulario', $pea0$Completá los requisitos de Talentos en situación vulnerable para un reinscripto.$pea0$, $pea0$Además, vulnerabilidad comprobable y sin sanciones graves.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Promedio mínimo"},{"id":"c2","tipo":"texto","etiqueta":"Materias aprobadas en el período anterior"},{"id":"c3","tipo":"select","etiqueta":"Porcentaje posible","opciones":["50 % o 70 %","30 %","100 %"]}]}$pea0$::jsonb, $pea0${"c1":["8","ocho"],"c2":["2","dos"],"c3":["50 % o 70 %"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e234dea9-7344-44ce-80fb-55caefe828a8'::uuid and not public.pregunta_en_uso('e234dea9-7344-44ce-80fb-55caefe828a8'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9c016147-c4c4-484e-8cd5-01ba4777970d'::uuid, 'opcion_multiple', $pea0$¿Qué presenta para Talentos en situación vulnerable? Marcá todo lo que va.$pea0$, $pea0$Las solicitudes incompletas se rechazan.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9c016147-c4c4-484e-8cd5-01ba4777970d'::uuid and not public.pregunta_en_uso('9c016147-c4c4-484e-8cd5-01ba4777970d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9c016147-c4c4-484e-8cd5-01ba4777970d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('bec101b3-bef5-4142-8aef-8095a0fc15fc'::uuid, $pea0$La situación del grupo familiar: ingresos, egresos, vivienda y cobertura de salud.$pea0$, true, 1, null, null::int, null),
  ('5e3c4cfc-e3ae-4812-81e8-8a7c943b7ba5'::uuid, $pea0$CV y una carta manuscrita.$pea0$, true, 2, null, null::int, null),
  ('23c32099-4c5b-40a0-8b35-6c63be293c1f'::uuid, $pea0$Una carta de recomendación de alguien que no sea familiar.$pea0$, true, 3, null, null::int, null),
  ('9edc8e6d-f44b-499f-8219-67b52711600e'::uuid, $pea0$Una carta de recomendación de un familiar.$pea0$, false, 4, $pea0$Tiene que ser de alguien que no sea familiar.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9c016147-c4c4-484e-8cd5-01ba4777970d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c2362754-35d8-41a9-80d8-85a3801ee47a'::uuid, 'clasificar', $pea0$¿Cuántas horas semanales de retribución corresponden?$pea0$, $pea0$Colabora con la Universidad, sin relación laboral. Un área lo contacta para coordinar las tareas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["10 horas","8 horas","4 horas"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c2362754-35d8-41a9-80d8-85a3801ee47a'::uuid and not public.pregunta_en_uso('c2362754-35d8-41a9-80d8-85a3801ee47a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c2362754-35d8-41a9-80d8-85a3801ee47a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fe9fbbda-1ae1-4c9b-8da7-d2515e8b4990'::uuid, $pea0$Beca del 70 %$pea0$, false, 1, null, null::int, $pea0$10 horas$pea0$),
  ('ece4bc94-7ba5-418e-8c59-908889341ce5'::uuid, $pea0$Beca del 50 %$pea0$, false, 2, null, null::int, $pea0$8 horas$pea0$),
  ('fa3828b5-a199-4f01-8023-4e98c9ad4020'::uuid, $pea0$Beca del 30 %$pea0$, false, 3, null, null::int, $pea0$4 horas$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c2362754-35d8-41a9-80d8-85a3801ee47a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('79eb2d40-1a17-4b8c-8646-e29a0db16929'::uuid, 'formulario', $pea0$Alto rendimiento para un reinscripto. Completá.$pea0$, $pea0$Se renueva si mantiene las condiciones y no tiene sanciones.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Porcentaje de los aranceles"},{"id":"c2","tipo":"texto","etiqueta":"Promedio mínimo en el último semestre (con aplazos)"},{"id":"c3","tipo":"texto","etiqueta":"Materias aprobadas como mínimo"}]}$pea0$::jsonb, $pea0${"c1":["30","30 %","30%"],"c2":["8","ocho"],"c3":["2","dos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '79eb2d40-1a17-4b8c-8646-e29a0db16929'::uuid and not public.pregunta_en_uso('79eb2d40-1a17-4b8c-8646-e29a0db16929'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f2c6cec5-4fe0-42b2-887f-da005d5df22e'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene beneficio familiar directo y le otorgan una beca académica. ¿Qué pasa?$pea0$, $pea0$Sí se suma una promoción: primero la beca y después la promoción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f2c6cec5-4fe0-42b2-887f-da005d5df22e'::uuid and not public.pregunta_en_uso('f2c6cec5-4fe0-42b2-887f-da005d5df22e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f2c6cec5-4fe0-42b2-887f-da005d5df22e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a0d311a9-63ff-496d-85d0-f1059a0131d3'::uuid, $pea0$Se suman las dos.$pea0$, false, 1, $pea0$No son acumulables.$pea0$, null::int, null),
  ('7a884a02-000a-4526-8958-46fdb6cd4e27'::uuid, $pea0$Se aplica la que más le conviene.$pea0$, true, 2, $pea0$Beca y beneficio no se suman.$pea0$, null::int, null),
  ('553c11e9-bb09-41cb-8d6f-119fa4cdde4b'::uuid, $pea0$Pierde las dos.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f2c6cec5-4fe0-42b2-887f-da005d5df22e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('63e1046a-f250-4aff-804a-bb10ec487698'::uuid, 'ordenar', $pea0$Un estudiante tiene una beca y una promoción. Ordená cómo se aplican los descuentos.$pea0$, $pea0$Las becas sí se suman con promociones, primero la beca.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '63e1046a-f250-4aff-804a-bb10ec487698'::uuid and not public.pregunta_en_uso('63e1046a-f250-4aff-804a-bb10ec487698'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '63e1046a-f250-4aff-804a-bb10ec487698'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('55848688-c081-4dff-8f6f-ea98c187842a'::uuid, $pea0$Se aplica la beca$pea0$, false, 1, null, 1::int, null),
  ('940ffe64-a314-4ac9-872f-bf70337e7a43'::uuid, $pea0$Se aplica la promoción sobre lo que queda$pea0$, false, 2, null, 2::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('63e1046a-f250-4aff-804a-bb10ec487698'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('dc67b7bf-bb4e-4fdc-8005-88ba9aaf6157'::uuid, 'clasificar', $pea0$Llega un ticket de postulación. ¿Qué hacés?$pea0$, $pea0$Los datos del formulario se cargan solos y no se modifican.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Lo resolvés en el momento","Cerrás con comentario público","Derivás a Becas con nota interna"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'dc67b7bf-bb4e-4fdc-8005-88ba9aaf6157'::uuid and not public.pregunta_en_uso('dc67b7bf-bb4e-4fdc-8005-88ba9aaf6157'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'dc67b7bf-bb4e-4fdc-8005-88ba9aaf6157'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fe5512df-186e-4300-8a1f-0d996828b092'::uuid, $pea0$La beca ya figura aplicada en el listado de SGU$pea0$, false, 1, null, null::int, $pea0$Lo resolvés en el momento$pea0$),
  ('ee11c855-1e74-4719-8dd1-af78095a0cbd'::uuid, $pea0$Falta documentación$pea0$, false, 2, null, null::int, $pea0$Cerrás con comentario público$pea0$),
  ('fad272e1-4ebb-4359-8121-69d1076a8145'::uuid, $pea0$No cumple los requisitos académicos$pea0$, false, 3, null, null::int, $pea0$Cerrás con comentario público$pea0$),
  ('2eebdf30-7de1-4309-8c95-52e2281ff5b1'::uuid, $pea0$Está todo completo y cumple$pea0$, false, 4, null, null::int, $pea0$Derivás a Becas con nota interna$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('dc67b7bf-bb4e-4fdc-8005-88ba9aaf6157'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6e957a51-7edb-45c1-8ff7-396ab5b51949'::uuid, 'opcion_multiple', $pea0$Un estudiante pregunta por la Beca Santander. ¿La derivás a Becas?$pea0$, $pea0$Las becas de CAU Social se gestionan en esos CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6e957a51-7edb-45c1-8ff7-396ab5b51949'::uuid and not public.pregunta_en_uso('6e957a51-7edb-45c1-8ff7-396ab5b51949'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6e957a51-7edb-45c1-8ff7-396ab5b51949'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('68d093a7-2729-48cd-866d-f50d422ccc1e'::uuid, $pea0$Sí, como todas las becas.$pea0$, false, 1, $pea0$No es una beca de Siglo 21.$pea0$, null::int, null),
  ('85e04f55-cd63-4cc8-8645-9698a09fc834'::uuid, $pea0$No: la Beca Santander no es de Siglo 21 y no se deriva a Becas.$pea0$, true, 2, $pea0$Lo mismo con la Beca Empresa de Negocio.$pea0$, null::int, null),
  ('f414af53-68db-41d2-8f61-9ea5193d007f'::uuid, $pea0$Sí, por HubSpot con nota interna.$pea0$, false, 3, $pea0$No corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6e957a51-7edb-45c1-8ff7-396ab5b51949'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1116af25-7b53-48bf-810c-03bf113b67b4'::uuid, 'formulario', $pea0$Beneficio por familiar directo. Completá.$pea0$, $pea0$Lleva DNI, legajo, la documentación del parentesco y el DNI del familiar. El porcentaje figura de dos formas en la base: confirmalo con Becas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Tipificación","opciones":["Beca familiar directo","Beneficio segunda carrera","Beca empresa amiga"]},{"id":"c2","tipo":"select","etiqueta":"Área","opciones":["Becas","SOPER","Trámites"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Beca familiar directo"],"c2":["Becas"],"c3":["3","tres"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1116af25-7b53-48bf-810c-03bf113b67b4'::uuid and not public.pregunta_en_uso('1116af25-7b53-48bf-810c-03bf113b67b4'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d8f623a6-6f0b-41a4-8787-18e15953c480'::uuid, 'clasificar', $pea0$¿Califica para familiar directo?$pea0$, $pea0$Familiar directo: esposos, padres, hijos o hermanos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd8f623a6-6f0b-41a4-8787-18e15953c480'::uuid and not public.pregunta_en_uso('d8f623a6-6f0b-41a4-8787-18e15953c480'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd8f623a6-6f0b-41a4-8787-18e15953c480'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1428e074-82d8-428a-8d0a-70d705a2b25a'::uuid, $pea0$Su hermano cursa a la vez en Siglo 21$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('7367c8ed-0129-44ce-80f8-08453018e08a'::uuid, $pea0$Su madre egresó de grado de Siglo 21$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('ef534f1d-56fa-492a-8a89-e5a4af5adf45'::uuid, $pea0$Su esposa cursa a la vez en Siglo 21$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('0a9ac6bb-128a-4f29-86f9-e9dcd9052501'::uuid, $pea0$Su primo cursa a la vez en Siglo 21$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d8f623a6-6f0b-41a4-8787-18e15953c480'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('446d87ee-2557-40d2-8355-7bd97e9c317a'::uuid, 'opcion_multiple', $pea0$Un egresado de otra universidad empieza una carrera en Siglo 21. ¿Le corresponde el beneficio de segunda carrera?$pea0$, $pea0$Va como "Beneficio segunda carrera", con DNI y el legajo donde se aplica.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '446d87ee-2557-40d2-8355-7bd97e9c317a'::uuid and not public.pregunta_en_uso('446d87ee-2557-40d2-8355-7bd97e9c317a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '446d87ee-2557-40d2-8355-7bd97e9c317a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c1228d85-4026-4272-8714-ad234a86f991'::uuid, $pea0$Sí, porque ya tiene una carrera.$pea0$, false, 1, $pea0$Solo para quien cursa dos a la vez o egresó de Siglo 21.$pea0$, null::int, null),
  ('0e7d7563-2b27-401b-87ee-76e6e4808482'::uuid, $pea0$No: segunda carrera nunca aplica a egresados de otras instituciones.$pea0$, true, 2, $pea0$Es una condición del beneficio.$pea0$, null::int, null),
  ('03898aa5-73c4-440a-8b7c-41a15604090d'::uuid, $pea0$Sí, con su título legalizado.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('446d87ee-2557-40d2-8355-7bd97e9c317a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0f295404-6d8f-4e52-886b-7d4279a799f7'::uuid, 'formulario', $pea0$Doble titulación. Completá.$pea0$, $pea0$Va como "Beneficio de doble titulación", con el DNI.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Cuántas matrículas paga"},{"id":"c2","tipo":"select","etiqueta":"Qué verificás antes","opciones":["Que haya iniciado las equivalencias de doble titulación","Su promedio","Que tenga una beca"]},{"id":"c3","tipo":"select","etiqueta":"Qué legajos van en el ticket","opciones":["Los dos","Solo el nuevo","Ninguno"]}]}$pea0$::jsonb, $pea0${"c1":["1","una"],"c2":["Que haya iniciado las equivalencias de doble titulación"],"c3":["Los dos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0f295404-6d8f-4e52-886b-7d4279a799f7'::uuid and not public.pregunta_en_uso('0f295404-6d8f-4e52-886b-7d4279a799f7'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a52fbc7a-d598-4d1b-8371-a46c6e734567'::uuid, 'opcion_multiple', $pea0$Empresa amiga. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Va como "Beca empresa amiga".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a52fbc7a-d598-4d1b-8371-a46c6e734567'::uuid and not public.pregunta_en_uso('a52fbc7a-d598-4d1b-8371-a46c6e734567'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a52fbc7a-d598-4d1b-8371-a46c6e734567'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2dbc9f3d-99dc-42b9-8e5f-693e2a61d86c'::uuid, $pea0$Es para quien trabaja en una empresa con convenio.$pea0$, true, 1, null, null::int, null),
  ('81b58b21-5f66-47ea-8329-76e54064ed5b'::uuid, $pea0$También para su familiar directo.$pea0$, true, 2, null, null::int, null),
  ('411c13b8-70c4-4746-8018-b843c9766606'::uuid, $pea0$Adjunta el último recibo de sueldo o un certificado de trabajo, y el DNI.$pea0$, true, 3, null, null::int, null),
  ('d1454215-a58c-49dd-88dc-b354ce7730a0'::uuid, $pea0$Mira el promedio del estudiante.$pea0$, false, 4, $pea0$Los beneficios no miran lo académico.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a52fbc7a-d598-4d1b-8371-a46c6e734567'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b9726533-67cb-4623-81c4-16cd280d7988'::uuid, 'clasificar', $pea0$Beneficio de persistencia sobre los aranceles. ¿Le corresponde?$pea0$, $pea0$Pide promedio 8 o más con aplazos, 1 o 2 materias por cursar, y se aplica una sola vez en la carrera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b9726533-67cb-4623-81c4-16cd280d7988'::uuid and not public.pregunta_en_uso('b9726533-67cb-4623-81c4-16cd280d7988'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b9726533-67cb-4623-81c4-16cd280d7988'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('627e5641-4a6e-45e4-8055-777692fd5255'::uuid, $pea0$Promedio 8,5 y le quedan 2 materias por cursar$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('07c474ba-9f9c-457d-8cc8-3c8eb38d4890'::uuid, $pea0$Promedio 7,5 y le queda 1 materia$pea0$, false, 2, null, null::int, $pea0$No$pea0$),
  ('ba21f2a6-01ab-4718-8cdc-583ef5ebc888'::uuid, $pea0$Promedio 9 y le quedan 4 materias$pea0$, false, 3, null, null::int, $pea0$No$pea0$),
  ('067eb649-3980-4b49-8acb-92f0cc4b83ea'::uuid, $pea0$Promedio 8 y ya lo usó una vez$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b9726533-67cb-4623-81c4-16cd280d7988'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7bc36ad6-aca9-485d-8bef-f769deadbc60'::uuid, 'opcion_multiple', $pea0$El Portal le rechazó el beneficio de persistencia a un estudiante que cumple todo. ¿Qué hacés?$pea0$, $pea0$El motivo del rechazo dice si fue por promedio, por adeudar más de dos materias o porque ya se aplicó.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7bc36ad6-aca9-485d-8bef-f769deadbc60'::uuid and not public.pregunta_en_uso('7bc36ad6-aca9-485d-8bef-f769deadbc60'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7bc36ad6-aca9-485d-8bef-f769deadbc60'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e634dd78-1cdd-4fc3-85ae-0cf70e78d3ad'::uuid, $pea0$Lo pedís vos con el botón de imitar.$pea0$, false, 1, $pea0$El asesor no puede pedirlo así.$pea0$, null::int, null),
  ('50a9077b-971f-485d-8ed5-f5c82255ee04'::uuid, $pea0$Derivás a Becas como "Beneficio Persistencia a la Graduación", con la captura del error.$pea0$, true, 2, $pea0$Solo si cumple todo y el Portal no lo deja.$pea0$, null::int, null),
  ('2bc4525a-13b9-45a8-876c-12a4e718f4d8'::uuid, $pea0$Le decís que no le corresponde.$pea0$, false, 3, $pea0$Cumple los requisitos.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7bc36ad6-aca9-485d-8bef-f769deadbc60'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('96b2006b-1886-4f85-89c6-a95c934b314c'::uuid, 'formulario', $pea0$Beneficio de persistencia sobre la matrícula. Completá.$pea0$, $pea0$En ED y EDH, si solo adeuda el EFIP II y la defensa oral; en PD, solo la defensa oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Porcentaje"},{"id":"c2","tipo":"select","etiqueta":"Cómo se aplica","opciones":["Automático con el check de validación académica","Lo pide en el Portal","Por ticket a Becas"]},{"id":"c3","tipo":"texto","etiqueta":"Horas que espera para pagar la matrícula generada"}]}$pea0$::jsonb, $pea0${"c1":["50","50 %","50%"],"c2":["Automático con el check de validación académica"],"c3":["24","veinticuatro"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '96b2006b-1886-4f85-89c6-a95c934b314c'::uuid and not public.pregunta_en_uso('96b2006b-1886-4f85-89c6-a95c934b314c'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('755242d3-cc32-4c1c-860b-2157851f63bf'::uuid, 'clasificar', $pea0$Tiene el check en SGU o no. ¿Adónde va?$pea0$, $pea0$Sin el check, va a Operación Títulos como "Carga de validación académica" y sigue el proceso de visado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Becas","Operación Títulos"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '755242d3-cc32-4c1c-860b-2157851f63bf'::uuid and not public.pregunta_en_uso('755242d3-cc32-4c1c-860b-2157851f63bf'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '755242d3-cc32-4c1c-860b-2157851f63bf'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('629d0c67-e08b-4a03-8a8f-ecfd1223d26e'::uuid, $pea0$Tiene el check y no ve el beneficio de matrícula$pea0$, false, 1, null, null::int, $pea0$Becas$pea0$),
  ('424be33a-c197-4d41-8a4f-dd3bd5755069'::uuid, $pea0$No tiene el check$pea0$, false, 2, null, null::int, $pea0$Operación Títulos$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('755242d3-cc32-4c1c-860b-2157851f63bf'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fa0ff693-85d4-44ff-80c5-80a9b887afb8'::uuid, 'opcion_multiple', $pea0$Una ingresante pide la Beca Alumno Regular del 25 %. ¿Le corresponde?$pea0$, $pea0$Revisá siempre los requisitos de cada categoría.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fa0ff693-85d4-44ff-80c5-80a9b887afb8'::uuid and not public.pregunta_en_uso('fa0ff693-85d4-44ff-80c5-80a9b887afb8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fa0ff693-85d4-44ff-80c5-80a9b887afb8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5d9ee48c-6362-4058-8a9e-2b6f3665c11d'::uuid, $pea0$Sí, si tiene buen promedio en el secundario.$pea0$, false, 1, $pea0$No es para ingresantes.$pea0$, null::int, null),
  ('4d25adc9-7698-45b6-85fe-a230f9f9daef'::uuid, $pea0$No: Beca Discapacidad y Beca Alumno Regular solo se renuevan a quien ya las tenía.$pea0$, true, 2, $pea0$No son para ingresantes.$pea0$, null::int, null),
  ('c46baaad-421d-435d-8b73-e0030d4cdb8a'::uuid, $pea0$Sí, desde el segundo semestre.$pea0$, false, 3, $pea0$Solo se renuevan.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fa0ff693-85d4-44ff-80c5-80a9b887afb8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('02ff5125-23eb-4566-8a2e-49cf2e012229'::uuid, 'verdadero_falso', $pea0$Si el formulario de postulación sigue abierto pasada la fecha de cierre, el estudiante puede completarlo igual.$pea0$, $pea0$El plazo puede extenderse. El resultado llega al correo institucional dentro de los 20 días corridos del cierre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '02ff5125-23eb-4566-8a2e-49cf2e012229'::uuid and not public.pregunta_en_uso('02ff5125-23eb-4566-8a2e-49cf2e012229'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '02ff5125-23eb-4566-8a2e-49cf2e012229'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0e32975f-61f7-48d1-85fb-769172eec7f5'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('37e4727e-5517-41a3-835e-0b4a14a4899f'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('02ff5125-23eb-4566-8a2e-49cf2e012229'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cd9ebffd-f4e7-4d67-82bd-c2ce4c34252f'::uuid, 'opcion_multiple', $pea0$¿Dónde recibe el estudiante el resultado de su postulación a beca?$pea0$, $pea0$La respuesta final la da Becas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cd9ebffd-f4e7-4d67-82bd-c2ce4c34252f'::uuid and not public.pregunta_en_uso('cd9ebffd-f4e7-4d67-82bd-c2ce4c34252f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cd9ebffd-f4e7-4d67-82bd-c2ce4c34252f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5b2d2bac-2121-4004-8996-bedb0f20dfbf'::uuid, $pea0$En el CAU, en papel.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('59641c92-15b3-4721-8dd1-0138596fbc64'::uuid, $pea0$En su correo institucional, dentro de los 20 días corridos del cierre.$pea0$, true, 2, $pea0$Así se comunica el resultado.$pea0$, null::int, null),
  ('30e17ad9-b805-49b3-8ca1-1fc9cc70f0ff'::uuid, $pea0$Por WhatsApp.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cd9ebffd-f4e7-4d67-82bd-c2ce4c34252f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1215ea24-e677-48c6-81c1-75ddf4e39864'::uuid, 'verdadero_falso', $pea0$Las becas valen por toda la carrera una vez otorgadas.$pea0$, $pea0$Valen por un semestre y se renuevan a pedido del estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1215ea24-e677-48c6-81c1-75ddf4e39864'::uuid and not public.pregunta_en_uso('1215ea24-e677-48c6-81c1-75ddf4e39864'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1215ea24-e677-48c6-81c1-75ddf4e39864'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7c992ffe-6994-4ae4-8350-215881ed4825'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('0597b6c3-1d2f-4a46-876f-7fa79e6388a3'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1215ea24-e677-48c6-81c1-75ddf4e39864'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, $pea0$Examen final: Cursado y modalidades$pea0$, 'integrador', 'f928a96f-8136-4848-84e6-283de543bf0b'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('8938ff3e-818d-489f-815d-24c136ba9772'::uuid, '6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, 'f928a96f-8136-4848-84e6-283de543bf0b'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('8f1accae-9aa0-4a54-814d-7a2d93507727'::uuid, '6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, 'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 16)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('3fa849ba-af8e-45a6-8e99-74ff2d6dc6fd'::uuid, $pea0$Examen del módulo: Ingreso$pea0$, 'modulo', 'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('22019b22-dbb9-4867-8b88-f1d123806df0'::uuid, '6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 16)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('9308cd7d-e8e9-4455-8271-445743392d30'::uuid, $pea0$Examen del módulo: Modalidades$pea0$, 'modulo', '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('d8d71a21-2a58-42a9-8e77-3fa4dfaef1df'::uuid, '6b1b6357-a53e-4d02-8ecb-02b0d646395d'::uuid, 'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 16)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('4d4ffdcf-c849-49b5-801d-603c858e89fb'::uuid, $pea0$Examen del módulo: Cursado$pea0$, 'modulo', 'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid, 'opcion_multiple', $pea0$Una ingresante quiere rendir su primer parcial virtual desde el celular porque no tiene computadora. ¿Qué le decís?$pea0$, $pea0$Para rendir virtual hace falta una notebook que cumpla los requisitos; tablet y celular no sirven.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3d619862-2725-46d7-841e-fcf9f33f0527'::uuid, 'opcion_multiple', $pea0$Un estudiante cargó su documentación en Digital Admin hace dos días hábiles y no la ve en Documentos Digitales. ¿Qué hacés?$pea0$, $pea0$Lo cargado en Digital Admin puede tardar hasta 7 días hábiles en verse en Documentos Digitales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid, 'opcion_multiple', $pea0$Una aspirante de 35 años sin el secundario terminado aprobó hasta segundo año. ¿Puede ingresar por el régimen de mayores de 25?$pea0$, $pea0$El régimen de mayores de 25 exige el ciclo básico del secundario aprobado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid, 'verdadero_falso', $pea0$Con cinco o más materias aprobadas en el legajo, el estudiante queda eximido de Universitarios 21.$pea0$, $pea0$Con 5 o más aprobadas en el legajo queda eximido de las dos materias.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid and not public.pregunta_en_uso('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dbefdfce-0dc8-4f1a-8daa-384bb9840c59'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('b3194b5d-c001-466d-8d7d-23bf48cbcc2d'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid, 'opcion_multiple', $pea0$Un estudiante perdió el DNI y tiene que completar el legajo. ¿Qué puede presentar mientras tanto?$pea0$, $pea0$Con el DNI perdido o robado, presenta el comprobante del trámite y después el DNI definitivo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d66569c7-6c72-46e6-89e2-96233999afba'::uuid, 'formulario', $pea0$Un ingresante de grado todavía no tiene el analítico del secundario. Completá lo que le explicás.$pea0$, $pea0$En grado hay un año y medio para completar el legajo; si no, no se reinscribe al 4.º período. En pregrado, 1 año y el 3.º período.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué presenta mientras tanto","opciones":["Una constancia de título en trámite que diga que no adeuda materias","Una declaración jurada","Nada, alcanza con el DNI"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo para completar el legajo en grado (años)"},{"id":"c3","tipo":"texto","etiqueta":"Si no lo completa, no se reinscribe al período número"}]}$pea0$::jsonb, $pea0${"c1":["Una constancia de título en trámite que diga que no adeuda materias"],"c2":["1,5","1.5","un año y medio","1 año y medio"],"c3":["4","4.º","cuarto"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd66569c7-6c72-46e6-89e2-96233999afba'::uuid and not public.pregunta_en_uso('d66569c7-6c72-46e6-89e2-96233999afba'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0a3aecf5-3533-497f-8711-c2a6d4c1e159'::uuid, 'opcion_multiple', $pea0$Una estudiante carga su documentación en Digital Admin. ¿Qué le van a rechazar? Marcá todas las que se rechazan.$pea0$, $pea0$Desde que la carga, puede tardar hasta 7 días hábiles en verse en Documentos Digitales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3de4e45e-877c-4a6c-8601-aaf0ca3f0579'::uuid, 'clasificar', $pea0$¿Quién puede certificar las copias de la documentación?$pea0$, $pea0$Certifican el CAU o la sede, un juez de paz, el registro civil o un escribano público. La secretaría del juzgado no sirve.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí puede","No puede"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('89c1dc47-a605-4933-877d-4643beb8d026'::uuid, 'opcion_multiple', $pea0$¿Qué documentación obligatoria presenta un ingresante de grado? Marcá todas las que van.$pea0$, $pea0$Se presenta en la sede o CAU con original y copia, y la copia certificada se envía en formato digital.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '89c1dc47-a605-4933-877d-4643beb8d026'::uuid and not public.pregunta_en_uso('89c1dc47-a605-4933-877d-4643beb8d026'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '89c1dc47-a605-4933-877d-4643beb8d026'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b4c002d5-c30f-4568-8674-afe2459b6c28'::uuid, $pea0$La solicitud de inscripción firmada.$pea0$, true, 1, null, null::int, null),
  ('e65fbc9d-9eca-47ed-8dd1-6da82ca57b62'::uuid, $pea0$DNI vigente (no el digital) o, si es extranjero, pasaporte vigente.$pea0$, true, 2, null, null::int, null),
  ('5c2c0d6e-3723-41a7-82e6-0c8d858d9316'::uuid, $pea0$Secundario completo y ficha médica.$pea0$, true, 3, null, null::int, null),
  ('2a3988d2-5f38-45b4-85c8-d95ac87466b2'::uuid, $pea0$2 fotos color 3x3.$pea0$, true, 4, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('89c1dc47-a605-4933-877d-4643beb8d026'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e4321938-ed9e-4bea-8c41-10d22f2643e2'::uuid, 'formulario', $pea0$Completá los plazos para completar el legajo en pregrado.$pea0$, $pea0$En grado, 1 año y medio y el 4.º período.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Plazo (años)"},{"id":"c2","tipo":"texto","etiqueta":"Si no lo completa, no se reinscribe al período número"}]}$pea0$::jsonb, $pea0${"c1":["1","un año","uno"],"c2":["3","3.º","tercero"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e4321938-ed9e-4bea-8c41-10d22f2643e2'::uuid and not public.pregunta_en_uso('e4321938-ed9e-4bea-8c41-10d22f2643e2'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a2e5dd49-e059-4625-886e-8c9aaf189a75'::uuid, 'formulario', $pea0$Completá lo de la constancia de título en trámite del secundario.$pea0$, $pea0$Se usa mientras no tiene el analítico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué tiene que decir","opciones":["Que no adeuda materias","Que está cursando","Su promedio"]},{"id":"c2","tipo":"select","etiqueta":"Cuántas veces se presenta","opciones":["Una sola vez","Cada semestre","Cada año"]}]}$pea0$::jsonb, $pea0${"c1":["Que no adeuda materias"],"c2":["Una sola vez"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a2e5dd49-e059-4625-886e-8c9aaf189a75'::uuid and not public.pregunta_en_uso('a2e5dd49-e059-4625-886e-8c9aaf189a75'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6135b050-0a9e-4da9-89cf-3f79a9116d56'::uuid, 'clasificar', $pea0$¿Qué piden en cada situación de documentación?$pea0$, $pea0$En Fonoaudiología, con informe, firma, sello y matrícula del profesional.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Comprobante del trámite del nuevo y después el definitivo","Certificado en trámite o constancia de que no adeuda materias","Apto fonoaudiológico y audiometría tonal","Convalidación del título"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6135b050-0a9e-4da9-89cf-3f79a9116d56'::uuid and not public.pregunta_en_uso('6135b050-0a9e-4da9-89cf-3f79a9116d56'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6135b050-0a9e-4da9-89cf-3f79a9116d56'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('83ffae15-da59-4eaf-8d58-c92bdee72919'::uuid, $pea0$Le robaron el DNI$pea0$, false, 1, null, null::int, $pea0$Comprobante del trámite del nuevo y después el definitivo$pea0$),
  ('875f87ae-fc07-4f36-88d2-9787332f2682'::uuid, $pea0$Todavía no tiene el analítico del secundario$pea0$, false, 2, null, null::int, $pea0$Certificado en trámite o constancia de que no adeuda materias$pea0$),
  ('9e2fde91-7a92-486b-87fd-82a7edbad181'::uuid, $pea0$Estudia Fonoaudiología$pea0$, false, 3, null, null::int, $pea0$Apto fonoaudiológico y audiometría tonal$pea0$),
  ('ef5f2cd8-ff4d-41c2-8e25-d863a0bfa3e1'::uuid, $pea0$Terminó el secundario en el exterior$pea0$, false, 4, null, null::int, $pea0$Convalidación del título$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6135b050-0a9e-4da9-89cf-3f79a9116d56'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9c94437b-8259-46e3-8c8f-327f89946af1'::uuid, 'formulario', $pea0$Un estudiante extranjero de grado. Completá.$pea0$, $pea0$Migraciones pide acreditar avance académico a los 6 o 12 meses.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Organismo que da la residencia","opciones":["Dirección Nacional de Migraciones","El CAU","El Ministerio de Educación"]},{"id":"c2","tipo":"select","etiqueta":"Quién le da la constancia de inscripción para el trámite","opciones":["El Centro de Internacionalización","Trámites","Gestiones N2"]},{"id":"c3","tipo":"select","etiqueta":"Cuándo presenta el DNI argentino","opciones":["Durante el primer año","Antes de inscribirse","Al egresar"]}]}$pea0$::jsonb, $pea0${"c1":["Dirección Nacional de Migraciones"],"c2":["El Centro de Internacionalización"],"c3":["Durante el primer año"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9c94437b-8259-46e3-8c8f-327f89946af1'::uuid and not public.pregunta_en_uso('9c94437b-8259-46e3-8c8f-327f89946af1'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f90b201e-fd22-4993-876d-159b22a70dca'::uuid, 'clasificar', $pea0$Documentación del exterior para equivalencias. ¿Qué necesita?$pea0$, $pea0$La legalización va con apostilla de La Haya o por consulado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Legalizado y traducido por Traductor Público Nacional","Legalizado, sin traducción","El traductor no necesita estar inscripto en el Registro"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f90b201e-fd22-4993-876d-159b22a70dca'::uuid and not public.pregunta_en_uso('f90b201e-fd22-4993-876d-159b22a70dca'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f90b201e-fd22-4993-876d-159b22a70dca'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('41f0e051-e125-410c-829b-8d1fc166e7f1'::uuid, $pea0$Analítico emitido en Italia, en italiano$pea0$, false, 1, null, null::int, $pea0$Legalizado y traducido por Traductor Público Nacional$pea0$),
  ('ba533787-5d62-4506-82af-c1b6971c6159'::uuid, $pea0$Analítico emitido en Chile, en español$pea0$, false, 2, null, null::int, $pea0$Legalizado, sin traducción$pea0$),
  ('cf82ca76-ad84-4aff-84f2-cc776f4994b2'::uuid, $pea0$Documentación de Brasil traducida$pea0$, false, 3, null, null::int, $pea0$El traductor no necesita estar inscripto en el Registro$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f90b201e-fd22-4993-876d-159b22a70dca'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6bc77305-7403-476a-8178-879daedb9110'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene 4 materias aprobadas en Siglo 21 y le otorgan 2 equivalencias externas. ¿Qué pasa con Universitarios 21?$pea0$, $pea0$Una equivalencia externa por una de esas dos materias, sola, no sirve.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6bc77305-7403-476a-8178-879daedb9110'::uuid and not public.pregunta_en_uso('6bc77305-7403-476a-8178-879daedb9110'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6bc77305-7403-476a-8178-879daedb9110'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('473b9c12-f860-4192-8d97-5b0595e9fd5f'::uuid, $pea0$Nada: tiene que cursar las dos materias igual.$pea0$, false, 1, $pea0$Llega a 5 o más aprobadas.$pea0$, null::int, null),
  ('c7d95d48-fbc3-4f80-83ae-c9be35db498c'::uuid, $pea0$Queda eximido, porque llega a 5 o más aprobadas en su legajo.$pea0$, true, 2, $pea0$Sumadas a lo cursado en Siglo 21, cuentan.$pea0$, null::int, null),
  ('ae621746-e005-4ef5-8a91-b8e8156a55b2'::uuid, $pea0$Queda eximido solo de una.$pea0$, false, 3, $pea0$Exime de las dos.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6bc77305-7403-476a-8178-879daedb9110'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8f92c362-4ee4-45f0-8933-6dfa6f9b36ed'::uuid, 'clasificar', $pea0$¿Queda eximido de Universitarios 21?$pea0$, $pea0$Lo que exime es llegar a 5 o más aprobadas en el legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8f92c362-4ee4-45f0-8933-6dfa6f9b36ed'::uuid and not public.pregunta_en_uso('8f92c362-4ee4-45f0-8933-6dfa6f9b36ed'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8f92c362-4ee4-45f0-8933-6dfa6f9b36ed'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4b1ab9e7-5c56-486d-819d-8668c331f579'::uuid, $pea0$5 equivalencias externas aprobadas en su legajo$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('2ac36b6c-34fd-4a0d-875f-bb10f86433ae'::uuid, $pea0$Una equivalencia externa por Aprender en el Siglo 21$pea0$, false, 2, null, null::int, $pea0$No$pea0$),
  ('1cf334be-b444-44cb-8864-2800a1830ee6'::uuid, $pea0$3 aprobadas en Siglo 21 y 2 equivalencias externas$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('bc7e9e4b-47e2-49e9-896b-35585183b2e7'::uuid, $pea0$4 equivalencias externas$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8f92c362-4ee4-45f0-8933-6dfa6f9b36ed'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c0f3e31a-ff5b-4b60-88c2-bd27825161af'::uuid, 'formulario', $pea0$Completá lo que es Universitarios 21.$pea0$, $pea0$Son Aprender en el Siglo 21 y Tecnología, Humanidades y Modelos Globales, con las reglas de su modalidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Cuántas materias son"},{"id":"c2","tipo":"select","etiqueta":"Hay que aprobarlas para inscribirse a materias de qué cuatrimestre","opciones":["Cuarto","Segundo","Último"]}]}$pea0$::jsonb, $pea0${"c1":["2","dos"],"c2":["Cuarto"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c0f3e31a-ff5b-4b60-88c2-bd27825161af'::uuid and not public.pregunta_en_uso('c0f3e31a-ff5b-4b60-88c2-bd27825161af'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('befd5433-54a0-4853-8c16-2efcb95b4b7f'::uuid, 'opcion_multiple', $pea0$¿Qué cumple una notebook para rendir virtual? Marcá todas las correctas.$pea0$, $pea0$Tiene que cumplir todos los requisitos, no solo uno.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'befd5433-54a0-4853-8c16-2efcb95b4b7f'::uuid and not public.pregunta_en_uso('befd5433-54a0-4853-8c16-2efcb95b4b7f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'befd5433-54a0-4853-8c16-2efcb95b4b7f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('07ce6b16-7eaa-4e2c-872c-2ec1367d7191'::uuid, $pea0$Cámara y micrófono.$pea0$, true, 1, null, null::int, null),
  ('640e9b82-510a-4529-89bd-c41bbcfb7713'::uuid, $pea0$Windows 10 o superior, o Mac Monterrey 12.6.3 o superior.$pea0$, true, 2, null, null::int, null),
  ('0b42ae23-4f79-436b-8b6a-b9008512b431'::uuid, $pea0$El procesador, la memoria y la conexión que se piden.$pea0$, true, 3, null, null::int, null),
  ('a0b067a2-72fa-4426-862b-0a44282bd88a'::uuid, $pea0$Puede ser una tablet si tiene cámara.$pea0$, false, 4, $pea0$La tablet y el celular no sirven.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('befd5433-54a0-4853-8c16-2efcb95b4b7f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1662d0f4-5c48-47cf-85cd-76d9b3b8ce68'::uuid, 'opcion_multiple', $pea0$Un ingresante no tiene conexión a Internet en su casa. ¿Qué le decís?$pea0$, $pea0$No es algo que el CAU pueda resolver.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1662d0f4-5c48-47cf-85cd-76d9b3b8ce68'::uuid and not public.pregunta_en_uso('1662d0f4-5c48-47cf-85cd-76d9b3b8ce68'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1662d0f4-5c48-47cf-85cd-76d9b3b8ce68'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7766c4c3-f9b2-4842-8d18-a1fe19422212'::uuid, $pea0$Que no hay problema, puede cursar desde el CAU.$pea0$, false, 1, $pea0$No lo puede dar por resuelto el CAU.$pea0$, null::int, null),
  ('defce7e2-286f-4b1b-8a10-c1e72bad8225'::uuid, $pea0$Que tiene que informarlo a la Universidad, que evalúa si puede admitirlo o seguir cursando.$pea0$, true, 2, $pea0$La conexión es requisito para cursar.$pea0$, null::int, null),
  ('636eee33-063b-45f0-8475-1b3c46f8b5b9'::uuid, $pea0$Que se dé de baja.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1662d0f4-5c48-47cf-85cd-76d9b3b8ce68'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6586f733-ec5a-4ed5-8f06-b29a42033b40'::uuid, 'opcion_multiple', $pea0$Una persona fue expulsada de otra universidad oficial y quiere inscribirse. ¿Qué pasa?$pea0$, $pea0$Seguir cursando depende también de no tener sanciones académicas o administrativas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6586f733-ec5a-4ed5-8f06-b29a42033b40'::uuid and not public.pregunta_en_uso('6586f733-ec5a-4ed5-8f06-b29a42033b40'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6586f733-ec5a-4ed5-8f06-b29a42033b40'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3ecb8177-8c61-42bf-8d1a-873280932f44'::uuid, $pea0$Se inscribe normalmente.$pea0$, false, 1, $pea0$Hay una inhabilitación.$pea0$, null::int, null),
  ('bddbfd32-2c8b-4b38-8dff-306e98170a50'::uuid, $pea0$Está inhabilitada para cursar, salvo resolución del Rectorado.$pea0$, true, 2, $pea0$Es una condición para cursar.$pea0$, null::int, null),
  ('de8eb9b5-8f87-473f-87cd-9a9196c8f486'::uuid, $pea0$Debe esperar un año.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6586f733-ec5a-4ed5-8f06-b29a42033b40'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('808568fa-0eed-4548-8e01-df77db3c876a'::uuid, 'ordenar', $pea0$Un mayor de 25 sin secundario completo quiere ingresar. Ordená.$pea0$, $pea0$Recibir la documentación no implica la admisión. El trámite tiene resolución rectoral (45 días hábiles).$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '808568fa-0eed-4548-8e01-df77db3c876a'::uuid and not public.pregunta_en_uso('808568fa-0eed-4548-8e01-df77db3c876a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '808568fa-0eed-4548-8e01-df77db3c876a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c61a71be-f7fd-4cbd-8712-09bceca79896'::uuid, $pea0$Presenta una carta a la Rectora con los motivos y por qué elige esa carrera$pea0$, false, 1, null, 1::int, null),
  ('3d2e053c-64cb-458f-8e57-cc13a4c8be17'::uuid, $pea0$Adjunta DNI, CV con certificados, constancias de experiencia y el analítico del secundario incompleto legalizado$pea0$, false, 2, null, 2::int, null),
  ('cdd5777f-8e18-41d3-87b2-1b68d565a0cd'::uuid, $pea0$La Universidad evalúa el caso$pea0$, false, 3, null, 3::int, null),
  ('32b5b661-722f-4334-8029-aeb641d830c4'::uuid, $pea0$Se comunica si fue admitido$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('808568fa-0eed-4548-8e01-df77db3c876a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4779c512-8bc0-4017-8194-1167a3e55506'::uuid, 'formulario', $pea0$El trámite de mayor de 25 está "Pendiente en Tutor". Completá cuándo derivás.$pea0$, $pea0$También si figura "Finalizado" sin informar si fue admitido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días hábiles que tienen que pasar"},{"id":"c2","tipo":"select","etiqueta":"Área","opciones":["Equivalencias","Trámites","Gestiones N2"]},{"id":"c3","tipo":"select","etiqueta":"Tipificación","opciones":["Ingreso Secundario incompleto-Mayor 25 años","Cambio de carrera","Consulta documentación de equivalencias"]}]}$pea0$::jsonb, $pea0${"c1":["30","treinta"],"c2":["Equivalencias"],"c3":["Ingreso Secundario incompleto-Mayor 25 años"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4779c512-8bc0-4017-8194-1167a3e55506'::uuid and not public.pregunta_en_uso('4779c512-8bc0-4017-8194-1167a3e55506'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7e3220c8-238b-4c5b-8589-6bef189bf98a'::uuid, 'opcion_multiple', $pea0$Un estudiante admitido como mayor de 25 en Contador quiere sumar la Tecnicatura en Gestión Contable e Impositiva. ¿Necesita otra resolución?$pea0$, $pea0$Si no tienen conexión directa, el tutor de la segunda carrera decide.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7e3220c8-238b-4c5b-8589-6bef189bf98a'::uuid and not public.pregunta_en_uso('7e3220c8-238b-4c5b-8589-6bef189bf98a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7e3220c8-238b-4c5b-8589-6bef189bf98a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b6d64aac-002a-4cd6-8f9e-37a7f7ed6dc6'::uuid, $pea0$Sí, siempre.$pea0$, false, 1, $pea0$No si son afines.$pea0$, null::int, null),
  ('580d54c2-a032-4e8b-8732-cf0a99afea67'::uuid, $pea0$No: son carreras totalmente afines.$pea0$, true, 2, $pea0$No hace falta una nueva resolución.$pea0$, null::int, null),
  ('22c0c5f1-5749-4dd8-844e-6b88f5a11400'::uuid, $pea0$Sí, y tiene que volver a presentar todo.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7e3220c8-238b-4c5b-8589-6bef189bf98a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e01de754-906f-4701-8b5f-de49912460ce'::uuid, 'formulario', $pea0$Completá lo del Módulo 0.$pea0$, $pea0$Lo tienen algunas materias troncales; el listado está en La Nube.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Dónde está","opciones":["En el Aula Virtual (Canvas), dentro de la materia","En La Nube","En el CAU"]},{"id":"c2","tipo":"select","etiqueta":"Cuándo se habilita","opciones":["Un mes antes del inicio de clases","El primer día de clases","Al aprobar el primer parcial"]},{"id":"c3","tipo":"select","etiqueta":"A quién consulta un ejercicio","opciones":["Al tutor virtual por la mensajería","Al CAU","A SGEA"]}]}$pea0$::jsonb, $pea0${"c1":["En el Aula Virtual (Canvas), dentro de la materia"],"c2":["Un mes antes del inicio de clases"],"c3":["Al tutor virtual por la mensajería"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e01de754-906f-4701-8b5f-de49912460ce'::uuid and not public.pregunta_en_uso('e01de754-906f-4701-8b5f-de49912460ce'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3201b749-9ba8-4b76-8041-517760da5bb6'::uuid, 'verdadero_falso', $pea0$Todas las materias tienen Módulo 0.$pea0$, $pea0$Solo algunas materias troncales, como Herramientas Matemáticas o Estadística y Probabilidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3201b749-9ba8-4b76-8041-517760da5bb6'::uuid and not public.pregunta_en_uso('3201b749-9ba8-4b76-8041-517760da5bb6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3201b749-9ba8-4b76-8041-517760da5bb6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('87e5a0f0-8879-47b9-82c8-33f0e855b567'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d76f1dff-7c9b-4e69-8877-c9c583607ab0'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3201b749-9ba8-4b76-8041-517760da5bb6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('45d34473-66c6-429f-8814-513c5de3aa7e'::uuid, 'opcion_multiple', $pea0$Una estudiante cambió de mail y no lo actualizó. Dice que no le llegó un aviso. ¿Qué le explicás?$pea0$, $pea0$Que lo actualice en sus datos cuanto antes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '45d34473-66c6-429f-8814-513c5de3aa7e'::uuid and not public.pregunta_en_uso('45d34473-66c6-429f-8814-513c5de3aa7e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '45d34473-66c6-429f-8814-513c5de3aa7e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4b6a9a42-46bc-4570-8266-1a7726d3a7a3'::uuid, $pea0$Que la Universidad se lo tiene que reenviar a WhatsApp.$pea0$, false, 1, $pea0$El canal oficial es el correo registrado.$pea0$, null::int, null),
  ('8adea692-1487-4281-8378-2db5b30672f7'::uuid, $pea0$Que el correo registrado es el canal oficial y mantenerlo actualizado es responsabilidad suya.$pea0$, true, 2, $pea0$Los avisos siguen llegando a la casilla vieja.$pea0$, null::int, null),
  ('862be019-ce33-4df1-8a28-79b0580918af'::uuid, $pea0$Que el aviso no tiene validez.$pea0$, false, 3, $pea0$La notificación vale.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('45d34473-66c6-429f-8814-513c5de3aa7e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7c5fff06-0ab3-403e-8ecb-e95e3f556eee'::uuid, 'opcion_multiple', $pea0$¿Qué ficha médica sirve?$pea0$, $pea0$La solicitud de inscripción lleva la firma certificada por un escribano, un juez de paz o la autoridad del CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7c5fff06-0ab3-403e-8ecb-e95e3f556eee'::uuid and not public.pregunta_en_uso('7c5fff06-0ab3-403e-8ecb-e95e3f556eee'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7c5fff06-0ab3-403e-8ecb-e95e3f556eee'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c6efd7b8-da4d-4527-81e3-eb7131285f84'::uuid, $pea0$Un certificado de buena salud de cualquier médico.$pea0$, false, 1, $pea0$No vale.$pea0$, null::int, null),
  ('113efda1-0d32-4d2b-895b-43bb083bb843'::uuid, $pea0$El modelo oficial, firmado por un profesional matriculado.$pea0$, true, 2, $pea0$Compartí siempre el enlace oficial de La Nube.$pea0$, null::int, null),
  ('7ce271d1-544d-49f3-8eed-768564bca8da'::uuid, $pea0$Una declaración jurada.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7c5fff06-0ab3-403e-8ecb-e95e3f556eee'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9182e648-3410-489a-8f55-d50dc66fc0c9'::uuid, 'clasificar', $pea0$¿Quién puede certificar la firma de la solicitud de inscripción?$pea0$, $pea0$La solicitud lleva la firma del estudiante certificada.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9182e648-3410-489a-8f55-d50dc66fc0c9'::uuid and not public.pregunta_en_uso('9182e648-3410-489a-8f55-d50dc66fc0c9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9182e648-3410-489a-8f55-d50dc66fc0c9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('81cb86be-e989-43bf-8932-2c17747fd944'::uuid, $pea0$Un escribano$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('dfb9de9d-7a40-41de-8add-7599c9db315f'::uuid, $pea0$Un juez de paz$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('3b7ea518-e844-4698-8fee-165f34f28e25'::uuid, $pea0$La autoridad del CAU$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('095ff5a1-a7e1-4aef-8b48-cf87d4660f16'::uuid, $pea0$Un compañero de trabajo$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9182e648-3410-489a-8f55-d50dc66fc0c9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e3b64f69-d56e-4237-8a7c-6bc0a58a237b'::uuid, 'opcion_multiple', $pea0$¿Cuánto puede tardar la documentación en verse en Documentos Digitales desde que el estudiante la carga?$pea0$, $pea0$Se carga en Digital Admin siguiendo el instructivo de La Nube.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e3b64f69-d56e-4237-8a7c-6bc0a58a237b'::uuid and not public.pregunta_en_uso('e3b64f69-d56e-4237-8a7c-6bc0a58a237b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e3b64f69-d56e-4237-8a7c-6bc0a58a237b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dd005e63-3bdb-46ab-8af4-c596e2d101a5'::uuid, $pea0$24 horas.$pea0$, false, 1, $pea0$Puede tardar más.$pea0$, null::int, null),
  ('941275c5-c003-4fe0-8942-3bbe73adab19'::uuid, $pea0$Hasta 7 días hábiles.$pea0$, true, 2, $pea0$Es el plazo indicado.$pea0$, null::int, null),
  ('c1122325-2ba5-451a-86b8-1cec4787b5d9'::uuid, $pea0$30 días.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e3b64f69-d56e-4237-8a7c-6bc0a58a237b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b5d67219-84f0-48bc-845c-8e6d83b33968'::uuid, 'opcion_multiple', $pea0$Un egresado tiene el título frenado por documentación. ¿Por dónde la envía?$pea0$, $pea0$Si regularizó el Seminario Final y adeuda algo, el pedido le llega automático por el Campus.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b5d67219-84f0-48bc-845c-8e6d83b33968'::uuid and not public.pregunta_en_uso('b5d67219-84f0-48bc-845c-8e6d83b33968'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b5d67219-84f0-48bc-845c-8e6d83b33968'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('65818abd-df21-4871-8189-6138010ddaef'::uuid, $pea0$Por Digital Admin, como un ingresante.$pea0$, false, 1, $pea0$En su caso es otro canal.$pea0$, null::int, null),
  ('cf0d6c7d-2f41-4103-8183-f26859be1cf3'::uuid, $pea0$Por Consulta Alumnos o el chat.$pea0$, true, 2, $pea0$Así se envía la documentación de egresados.$pea0$, null::int, null),
  ('a4498ecc-bea2-453d-85be-09a4f6c9ec80'::uuid, $pea0$La lleva en papel al Campus.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b5d67219-84f0-48bc-845c-8e6d83b33968'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('bfc0c7d5-f883-4851-85c5-afaebdaccf9e'::uuid, 'verdadero_falso', $pea0$En las carreras que lo piden, el ambo o la chaquetilla lo compra cada estudiante.$pea0$, $pea0$Es obligatorio en esas carreras.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'bfc0c7d5-f883-4851-85c5-afaebdaccf9e'::uuid and not public.pregunta_en_uso('bfc0c7d5-f883-4851-85c5-afaebdaccf9e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'bfc0c7d5-f883-4851-85c5-afaebdaccf9e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cf1a4f2a-ea62-49f0-8967-f31d8931354c'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('6840fadb-1fce-4b82-803f-eee049981472'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('bfc0c7d5-f883-4851-85c5-afaebdaccf9e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c80b95e1-9842-474e-8d13-bfdfed3c1859'::uuid, 'formulario', $pea0$Analítico secundario para el legajo. Completá.$pea0$, $pea0$Puede ser el analítico o el título del secundario.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Quiénes lo legalizan","opciones":["El ministerio, la institución y la Universidad","Solo la escuela","Un escribano"]},{"id":"c2","tipo":"select","etiqueta":"Qué datos tiene que tener","opciones":["Título, año, lugar de egreso e institución","Solo el nombre","El promedio"]}]}$pea0$::jsonb, $pea0${"c1":["El ministerio, la institución y la Universidad"],"c2":["Título, año, lugar de egreso e institución"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c80b95e1-9842-474e-8d13-bfdfed3c1859'::uuid and not public.pregunta_en_uso('c80b95e1-9842-474e-8d13-bfdfed3c1859'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ce42833d-3cf1-438d-8fef-c916932dde59'::uuid, 'opcion_multiple', $pea0$Una estudiante de PD pregunta si tiene que inscribirse a los parciales. ¿Qué le decís?$pea0$, $pea0$En PD los parciales son automáticos; en ED y EDH requieren inscripción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid, 'opcion_multiple', $pea0$¿En qué modalidad se rinde el EFIP?$pea0$, $pea0$El EFIP es para carreras de grado en ED y EDH; en PD sigue la Defensa Oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid, 'opcion_multiple', $pea0$Un estudiante pide cambiar de CAU pero tiene un final anotado para la semana que viene. ¿Qué hacés?$pea0$, $pea0$Para cambiar de CAU no puede tener deuda ni un final anotado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid, 'verdadero_falso', $pea0$En EDH se exige el 75 % de asistencia.$pea0$, $pea0$EDH es todo en la plataforma y no tiene asistencia; ED y PD sí exigen 75 %.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid and not public.pregunta_en_uso('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('01410fcb-fad6-4061-8086-36505beb9a4e'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('01b8d52e-93de-403a-8306-fcbbafa25acf'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('805d5c7f-5402-4cae-8012-14b37802df19'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene un dato mal en su legajo. ¿Cómo se corrige?$pea0$, $pea0$Los datos se corrigen con la copia del DNI físico, a Gestiones N2.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('499d23e4-8f84-44e0-820d-63fbddc279b5'::uuid, 'clasificar', $pea0$¿A qué modalidad corresponde cada característica?$pea0$, $pea0$ED combina Canvas con encuentros en el CAU; EDH es todo virtual; PD es presencial y su final suma una instancia oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["EDH","ED","PD"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2f432dd3-2a96-4711-8080-7912d843b48c'::uuid, 'formulario', $pea0$Un estudiante quiere cambiar de CAU. Completá la gestión.$pea0$, $pea0$Antes, revisá que no tenga deuda ni un final pedido y que su carrera se dicte en el CAU de destino. No se puede pasar a un CAU Social.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área a la que va el ticket","opciones":["Gestiones N2","Trámites","Operativo SOA","SOPER"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Cambio de CAU","Cambio de carrera","Cambio de modalidad"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Gestiones N2"],"c2":["Cambio de CAU"],"c3":["3","tres"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2f432dd3-2a96-4711-8080-7912d843b48c'::uuid and not public.pregunta_en_uso('2f432dd3-2a96-4711-8080-7912d843b48c'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c40bb50d-20d0-4531-8f2f-01685c5fd069'::uuid, 'ordenar', $pea0$Un estudiante pide corregir su apellido en el legajo. Ordená la gestión.$pea0$, $pea0$El DNI de Mi Argentina no sirve. Si a un campo no le corresponde cambio, va "S/D".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2127a2dc-513f-4d23-8940-419ecb8ba781'::uuid, 'formulario', $pea0$Completá cómo es el cursado en ED.$pea0$, $pea0$En grado puede sumar 1 materia 100 % virtual, que se rige por las reglas de EDH.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Semanas de cada subperíodo"},{"id":"c2","tipo":"texto","etiqueta":"Cada cuántas semanas va al CAU por materia"},{"id":"c3","tipo":"texto","etiqueta":"Materias con asistencia por subperíodo como máximo"}]}$pea0$::jsonb, $pea0${"c1":["9","nueve"],"c2":["2","dos"],"c3":["2","dos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2127a2dc-513f-4d23-8940-419ecb8ba781'::uuid and not public.pregunta_en_uso('2127a2dc-513f-4d23-8940-419ecb8ba781'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fc55607a-908d-479d-8f5d-b3c280aee297'::uuid, 'clasificar', $pea0$¿Pide 75 % de asistencia?$pea0$, $pea0$En PD la asistencia se registra con la App Siglo 21.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fc55607a-908d-479d-8f5d-b3c280aee297'::uuid and not public.pregunta_en_uso('fc55607a-908d-479d-8f5d-b3c280aee297'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fc55607a-908d-479d-8f5d-b3c280aee297'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d9ba454a-8364-48b1-84e4-e8ddce3ff95c'::uuid, $pea0$ED$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('6e9fa29d-586c-45a8-8b53-3cda861c9b00'::uuid, $pea0$PD$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('4450a53b-069c-48de-85f4-18a94cbc4b33'::uuid, $pea0$EDH$pea0$, false, 3, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fc55607a-908d-479d-8f5d-b3c280aee297'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('aacdab1d-b01c-4eca-812a-fc9cd68e24d8'::uuid, 'clasificar', $pea0$¿En qué modalidad pasa cada cosa?$pea0$, $pea0$El EFIP es solo para ED y EDH.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["PD","ED y EDH"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'aacdab1d-b01c-4eca-812a-fc9cd68e24d8'::uuid and not public.pregunta_en_uso('aacdab1d-b01c-4eca-812a-fc9cd68e24d8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'aacdab1d-b01c-4eca-812a-fc9cd68e24d8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('875220c5-8d56-4ba1-8311-190b040e0bcc'::uuid, $pea0$Los parciales se asignan sin inscripción$pea0$, false, 1, null, null::int, $pea0$PD$pea0$),
  ('76134317-65b9-4307-8a9f-4d422889212c'::uuid, $pea0$Después del Seminario Final rinde EFIP$pea0$, false, 2, null, null::int, $pea0$ED y EDH$pea0$),
  ('a321f398-9f2b-47e6-8130-ae8276bb40db'::uuid, $pea0$Después del Seminario Final rinde Defensa Oral, sin EFIP$pea0$, false, 3, null, null::int, $pea0$PD$pea0$),
  ('51a29c1e-220f-4dc9-8d55-80c2259e84ea'::uuid, $pea0$El EFIP I es requisito para cursar Seminario Final$pea0$, false, 4, null, null::int, $pea0$ED y EDH$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('aacdab1d-b01c-4eca-812a-fc9cd68e24d8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('55a2621e-1393-43fc-80b1-2b8442bfa64c'::uuid, 'opcion_multiple', $pea0$En un CAU hay solo 3 ingresantes de ED en una carrera. ¿Qué puede pasar?$pea0$, $pea0$Distancia está pensada para quien no puede asistir regularmente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '55a2621e-1393-43fc-80b1-2b8442bfa64c'::uuid and not public.pregunta_en_uso('55a2621e-1393-43fc-80b1-2b8442bfa64c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '55a2621e-1393-43fc-80b1-2b8442bfa64c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a95c93f3-b314-4739-8860-fb99a5c41e98'::uuid, $pea0$Se cierra la carrera en el CAU.$pea0$, false, 1, $pea0$No es lo que indica la norma.$pea0$, null::int, null),
  ('939207dd-9f58-4bfe-85fa-cc544492a890'::uuid, $pea0$La Universidad puede pasar a los de ED a EDH.$pea0$, true, 2, $pea0$Si no se llega a 5 ingresantes de la misma carrera.$pea0$, null::int, null),
  ('64445843-cad3-4151-86a0-aa7ddfb151a1'::uuid, $pea0$Cursan igual en ED con un solo encuentro.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('55a2621e-1393-43fc-80b1-2b8442bfa64c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c8e9ae80-25f7-459d-875e-371848424bd3'::uuid, 'opcion_multiple', $pea0$Para cambiar de CAU, ¿qué tiene que cumplir? Marcá todas las correctas.$pea0$, $pea0$Verificar la oferta es responsabilidad del estudiante: revisala con él.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c8e9ae80-25f7-459d-875e-371848424bd3'::uuid and not public.pregunta_en_uso('c8e9ae80-25f7-459d-875e-371848424bd3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c8e9ae80-25f7-459d-875e-371848424bd3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5a1c35aa-7bfd-4ebf-8ae4-92a7ea94a191'::uuid, $pea0$No tener deuda administrativa.$pea0$, true, 1, null, null::int, null),
  ('6cbb4380-8dc5-4489-8438-35c263bcf975'::uuid, $pea0$No tener una mesa de final solicitada.$pea0$, true, 2, null, null::int, null),
  ('8f2e3a1b-239f-455a-8c8b-2aa0e0589deb'::uuid, $pea0$Que su carrera se dicte en el CAU de destino.$pea0$, true, 3, null, null::int, null),
  ('18ea012e-723a-49fe-8231-0ee34bdd11f5'::uuid, $pea0$Tener todas las materias aprobadas.$pea0$, false, 4, $pea0$No es requisito.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c8e9ae80-25f7-459d-875e-371848424bd3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('eef28e40-f7c8-463e-8599-aadd00902373'::uuid, 'clasificar', $pea0$¿Puede pasarse a ese CAU?$pea0$, $pea0$Tampoco a Asunción, que es CAU Social.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'eef28e40-f7c8-463e-8599-aadd00902373'::uuid and not public.pregunta_en_uso('eef28e40-f7c8-463e-8599-aadd00902373'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'eef28e40-f7c8-463e-8599-aadd00902373'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fb58f35f-3703-4c9a-88fe-cb1487d266ef'::uuid, $pea0$Un CAU común donde se dicta su carrera$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('4d59f1d2-b642-4e4e-87fb-b3454781e93c'::uuid, $pea0$Maldonado (CAU Social)$pea0$, false, 2, null, null::int, $pea0$No$pea0$),
  ('99e3ebb3-4b91-4172-8acc-18bb27385742'::uuid, $pea0$Warmi, Abra Pampa (CAU Social)$pea0$, false, 3, null, null::int, $pea0$No$pea0$),
  ('6ab21443-5be4-4da7-86e9-d6f92e9f61fa'::uuid, $pea0$Un CAU con restricciones operativas vigentes$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('eef28e40-f7c8-463e-8599-aadd00902373'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d91763c4-e402-4d57-81e6-64c4fea63be5'::uuid, 'formulario', $pea0$Completá el ticket de cambio de CAU.$pea0$, $pea0$También va a Gestiones N2 si pregunta por el estado, si se lo rechazaron o si tuvo problemas después del cambio.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Gestiones N2","Trámites","Equivalencias"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo (días hábiles)"},{"id":"c3","tipo":"select","etiqueta":"Además del DNI y el legajo, van","opciones":["CAU de origen, CAU de destino y motivo","Solo el motivo","Las notas"]}]}$pea0$::jsonb, $pea0${"c1":["Gestiones N2"],"c2":["3","tres"],"c3":["CAU de origen, CAU de destino y motivo"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd91763c4-e402-4d57-81e6-64c4fea63be5'::uuid and not public.pregunta_en_uso('d91763c4-e402-4d57-81e6-64c4fea63be5'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('14ec7822-8c5a-41e2-8350-b35bece746a1'::uuid, 'opcion_multiple', $pea0$Para cambiar de carrera, ¿qué tiene que cumplir? Marcá todas las correctas.$pea0$, $pea0$Se pide dentro de las fechas del calendario de trámites.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '14ec7822-8c5a-41e2-8350-b35bece746a1'::uuid and not public.pregunta_en_uso('14ec7822-8c5a-41e2-8350-b35bece746a1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '14ec7822-8c5a-41e2-8350-b35bece746a1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9dd810f4-fa17-4ecb-8ae3-91fc4c778f6d'::uuid, $pea0$Las condiciones de ingreso de la carrera y modalidad de destino.$pea0$, true, 1, null, null::int, null),
  ('b09cab47-af72-4fc8-8948-2411194ad6b8'::uuid, $pea0$No tener deuda administrativa.$pea0$, true, 2, null, null::int, null),
  ('506bdc9d-71b4-45e6-8db7-6d3a49a62a5d'::uuid, $pea0$No estar anotado a una mesa de final ni tener notas pendientes de carga.$pea0$, true, 3, null, null::int, null),
  ('bb265a9f-d356-4b39-89ca-ea08635ab85f'::uuid, $pea0$Tener presentada la documentación obligatoria del legajo.$pea0$, true, 4, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('14ec7822-8c5a-41e2-8350-b35bece746a1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0ebafcd5-2ff3-4dbf-81ca-3bdb23799cb3'::uuid, 'formulario', $pea0$Completá el ticket de cambio de carrera.$pea0$, $pea0$En el ticket queda registrado qué pasa con las Regulares y las condiciones de EFIP si corresponden.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Trámites","Gestiones N2","Equivalencias"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo máximo (días hábiles)"},{"id":"c3","tipo":"select","etiqueta":"Materias que acepta perder","opciones":["Las Cursando y Libre por Nota","Las Aprobadas","Las Regulares"]}]}$pea0$::jsonb, $pea0${"c1":["Trámites"],"c2":["5","cinco"],"c3":["Las Cursando y Libre por Nota"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0ebafcd5-2ff3-4dbf-81ca-3bdb23799cb3'::uuid and not public.pregunta_en_uso('0ebafcd5-2ff3-4dbf-81ca-3bdb23799cb3'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('27143a6a-2748-46ad-8435-becf2dfd5984'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere pasarse a un Ciclo de Complementación. ¿Qué no puede faltar?$pea0$, $pea0$Va a Trámites.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '27143a6a-2748-46ad-8435-becf2dfd5984'::uuid and not public.pregunta_en_uso('27143a6a-2748-46ad-8435-becf2dfd5984'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '27143a6a-2748-46ad-8435-becf2dfd5984'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1bd392a8-1f96-4cc0-83ee-015b9746dd50'::uuid, $pea0$Un turno en el CAU.$pea0$, false, 1, $pea0$No es lo central.$pea0$, null::int, null),
  ('d7f0eafc-6b2f-4f84-8e92-fdf0b106ae5a'::uuid, $pea0$La documentación requerida adjunta en el mismo ticket de HubSpot.$pea0$, true, 2, $pea0$Sin eso, no se hace el pase.$pea0$, null::int, null),
  ('a3269422-165a-4a11-86b5-6d8b176b0cd8'::uuid, $pea0$Una carta del director.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('27143a6a-2748-46ad-8435-becf2dfd5984'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('dccf2857-a42a-47a3-869a-e329700fbec1'::uuid, 'opcion_multiple', $pea0$Después de un pase, una materia quedó con una condición incorrecta. ¿Adónde va?$pea0$, $pea0$El Seminario Final mantiene la regularidad siempre: verificalo antes de reportar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'dccf2857-a42a-47a3-869a-e329700fbec1'::uuid and not public.pregunta_en_uso('dccf2857-a42a-47a3-869a-e329700fbec1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'dccf2857-a42a-47a3-869a-e329700fbec1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a17a2db3-be2e-4632-8e6a-1a108f61c99a'::uuid, $pea0$A Operativo SOA como reproceso.$pea0$, false, 1, $pea0$Hay una tipificación específica.$pea0$, null::int, null),
  ('f2cd1f42-41ef-459a-8971-a70ba4fb567b'::uuid, $pea0$A Trámites como "Revisión de condición de materias tras el pase".$pea0$, true, 2, $pea0$Es la derivación indicada.$pea0$, null::int, null),
  ('0ac17592-75c4-4f72-84e3-c644cab62cec'::uuid, $pea0$A SGEA.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('dccf2857-a42a-47a3-869a-e329700fbec1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('93f58ac0-2522-4253-84d5-3f082cd6cec0'::uuid, 'opcion_multiple', $pea0$Un estudiante hace un cambio de modalidad. ¿A qué plan puede quedar?$pea0$, $pea0$Si pide pasar a un plan más nuevo sin cambiar de modalidad, va a Trámites como "Cambio de plan de estudio".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '93f58ac0-2522-4253-84d5-3f082cd6cec0'::uuid and not public.pregunta_en_uso('93f58ac0-2522-4253-84d5-3f082cd6cec0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '93f58ac0-2522-4253-84d5-3f082cd6cec0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('469704a2-9d8c-4577-800c-c8f678d9d1fb'::uuid, $pea0$Al que elija.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('8247688a-0b10-4c29-8052-afee51b7e61e'::uuid, $pea0$Solo al plan vigente.$pea0$, true, 2, $pea0$Un cambio de modalidad puede pasarlo solo al plan vigente.$pea0$, null::int, null),
  ('3e2a8480-d68a-4b2a-80dd-447ac5d9afce'::uuid, $pea0$Siempre al plan de origen.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('93f58ac0-2522-4253-84d5-3f082cd6cec0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e03e2ccb-9d52-48f0-8d1e-07c0010729f0'::uuid, 'ordenar', $pea0$Un estudiante pide corregir su fecha de nacimiento en el legajo. Ordená.$pea0$, $pea0$Se corrigen todos los datos que figuran en el DNI.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e03e2ccb-9d52-48f0-8d1e-07c0010729f0'::uuid and not public.pregunta_en_uso('e03e2ccb-9d52-48f0-8d1e-07c0010729f0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e03e2ccb-9d52-48f0-8d1e-07c0010729f0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9d3561af-ed63-41a4-8567-9ad558b91513'::uuid, $pea0$Verificar si ya mandó la copia del DNI físico, frente y dorso$pea0$, false, 1, null, 1::int, null),
  ('7a29fcac-fdf6-41a7-872f-efc6e96994b3'::uuid, $pea0$Si no la mandó, pedírsela$pea0$, false, 2, null, 2::int, null),
  ('31a2f9fe-ad28-4736-8cb8-9ae4c00ba3b6'::uuid, $pea0$Derivar a Gestiones N2 como "Modificación de datos en el legajo"$pea0$, false, 3, null, 3::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e03e2ccb-9d52-48f0-8d1e-07c0010729f0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('140c9d1b-5154-48cb-8427-eb8ba0fcb262'::uuid, 'clasificar', $pea0$Baja de legajo a Gestiones N2. ¿Corresponde?$pea0$, $pea0$Si quiere dejar de estudiar, sigue el circuito de Riesgo de Baja.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Corresponde","No corresponde"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '140c9d1b-5154-48cb-8427-eb8ba0fcb262'::uuid and not public.pregunta_en_uso('140c9d1b-5154-48cb-8427-eb8ba0fcb262'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '140c9d1b-5154-48cb-8427-eb8ba0fcb262'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e18aa35d-789c-4685-8948-1870433dfaa5'::uuid, $pea0$Un legajo duplicado$pea0$, false, 1, null, null::int, $pea0$Corresponde$pea0$),
  ('43a564bc-cf95-48f5-87ac-cc5d49a7701e'::uuid, $pea0$Una preinscripción vencida de un período anterior$pea0$, false, 2, null, null::int, $pea0$Corresponde$pea0$),
  ('14a46102-2bec-45e0-8b2d-e89929596886'::uuid, $pea0$Un legajo inactivo$pea0$, false, 3, null, null::int, $pea0$Corresponde$pea0$),
  ('bfaac049-e4d3-4ea9-8720-a71d0ac2401a'::uuid, $pea0$El estudiante quiere dejar de estudiar$pea0$, false, 4, null, null::int, $pea0$No corresponde$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('140c9d1b-5154-48cb-8427-eb8ba0fcb262'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('31778c8b-895d-45fc-85d1-db6d32432f81'::uuid, 'opcion_multiple', $pea0$A un estudiante le anularon un pago y quedó en baja administrativa. Ya pagó la deuda. ¿Cómo se reactiva?$pea0$, $pea0$En otros casos, la reapertura va a Gestiones N2.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '31778c8b-895d-45fc-85d1-db6d32432f81'::uuid and not public.pregunta_en_uso('31778c8b-895d-45fc-85d1-db6d32432f81'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '31778c8b-895d-45fc-85d1-db6d32432f81'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4c7fc090-75e3-4b21-8729-86071cbfe52b'::uuid, $pea0$Pedís la reapertura directo a Gestiones N2.$pea0$, false, 1, $pea0$Hay un paso previo.$pea0$, null::int, null),
  ('124d5931-0c52-4ce0-88ce-96fddb70819c'::uuid, $pea0$Primero Cobranzas valida el pago y autoriza la reapertura.$pea0$, true, 2, $pea0$Si la baja fue por anulación de pago, no se pide directo.$pea0$, null::int, null),
  ('80feacc0-d8ec-49a1-847b-26e15bf9c926'::uuid, $pea0$Se reactiva solo al día siguiente.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('31778c8b-895d-45fc-85d1-db6d32432f81'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8e7c704e-327a-4b0b-8e3e-04ff0a4b625b'::uuid, 'opcion_multiple', $pea0$Dos estudiantes tienen el mismo número de DNI en el sistema. ¿Quién lo revisa?$pea0$, $pea0$Avisale que la corrección puede requerir un usuario nuevo o cambios en Canvas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8e7c704e-327a-4b0b-8e3e-04ff0a4b625b'::uuid and not public.pregunta_en_uso('8e7c704e-327a-4b0b-8e3e-04ff0a4b625b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8e7c704e-327a-4b0b-8e3e-04ff0a4b625b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7cfbf786-d6d6-4025-86ec-b2be3f501338'::uuid, $pea0$El asesor lo corrige.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('0ea938d8-c4a0-4266-884a-c3184b59e9ab'::uuid, $pea0$La segunda línea, con SITA.$pea0$, true, 2, $pea0$Así está indicado.$pea0$, null::int, null),
  ('8e94ae0d-f8b5-4c17-8b0e-a6942a73fdc2'::uuid, $pea0$Trámites.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8e7c704e-327a-4b0b-8e3e-04ff0a4b625b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('77cede22-4a47-411a-8aa4-a79b59e68d30'::uuid, 'formulario', $pea0$Ticket de modificación de datos. ¿Qué va en un campo que no cambia?$pea0$, $pea0$"S/D" significa sin dato.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Valor"},{"id":"c2","tipo":"select","etiqueta":"¿Se modifica ese campo?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["S/D","SD","sin dato"],"c2":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '77cede22-4a47-411a-8aa4-a79b59e68d30'::uuid and not public.pregunta_en_uso('77cede22-4a47-411a-8aa4-a79b59e68d30'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e037a5a1-2ca6-41a3-8561-0c19956f1198'::uuid, 'formulario', $pea0$Completá cómo es ED de un vistazo.$pea0$, $pea0$EDH es todo virtual, sin asistencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Plataforma","opciones":["Canvas","Klarway","Moodle"]},{"id":"c2","tipo":"texto","etiqueta":"Encuentros obligatorios por materia en el CAU"},{"id":"c3","tipo":"select","etiqueta":"Frecuencia aproximada","opciones":["Cada 15 días","Cada semana","Una vez por mes"]}]}$pea0$::jsonb, $pea0${"c1":["Canvas"],"c2":["4","cuatro"],"c3":["Cada 15 días"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e037a5a1-2ca6-41a3-8561-0c19956f1198'::uuid and not public.pregunta_en_uso('e037a5a1-2ca6-41a3-8561-0c19956f1198'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('12e932b0-94c8-4e24-8e33-5c6dc6154d65'::uuid, 'clasificar', $pea0$Exámenes por modalidad. ¿Cómo es el final?$pea0$, $pea0$El final se pide con 4 días corridos de anticipación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Solo escrito","Escrito online más instancia oral"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '12e932b0-94c8-4e24-8e33-5c6dc6154d65'::uuid and not public.pregunta_en_uso('12e932b0-94c8-4e24-8e33-5c6dc6154d65'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '12e932b0-94c8-4e24-8e33-5c6dc6154d65'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('72675d7f-59f1-437f-82ce-c28c7c6a38a5'::uuid, $pea0$ED$pea0$, false, 1, null, null::int, $pea0$Solo escrito$pea0$),
  ('9712c085-8426-4c8e-8709-59081745af30'::uuid, $pea0$EDH$pea0$, false, 2, null, null::int, $pea0$Solo escrito$pea0$),
  ('e2afe5c4-072c-40a2-8c54-dad6e7087780'::uuid, $pea0$PD$pea0$, false, 3, null, null::int, $pea0$Escrito online más instancia oral$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('12e932b0-94c8-4e24-8e33-5c6dc6154d65'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('25a9c5ba-5182-42aa-8813-feab33751d6c'::uuid, 'verdadero_falso', $pea0$Un estudiante de EDH con ajustes razonables puede rendir desde su casa.$pea0$, $pea0$Quienes necesitan ajustes rinden obligatoriamente en su sede o CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '25a9c5ba-5182-42aa-8813-feab33751d6c'::uuid and not public.pregunta_en_uso('25a9c5ba-5182-42aa-8813-feab33751d6c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '25a9c5ba-5182-42aa-8813-feab33751d6c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f3e24228-70e5-4f18-8998-f684941dc4e0'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('743b97b1-02b1-4e77-8c7a-ead5874f23b8'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('25a9c5ba-5182-42aa-8813-feab33751d6c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e51bdc59-fe94-45d0-8dd8-64769ed246ad'::uuid, 'opcion_multiple', $pea0$Un estudiante de grado en ED quiere cursar una materia 100 % virtual además de las de asistencia. ¿Puede?$pea0$, $pea0$Se cursan hasta 2 materias con asistencia por subperíodo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e51bdc59-fe94-45d0-8dd8-64769ed246ad'::uuid and not public.pregunta_en_uso('e51bdc59-fe94-45d0-8dd8-64769ed246ad'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e51bdc59-fe94-45d0-8dd8-64769ed246ad'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6a1aa6d0-8cd4-4fd3-83cd-8461374ba9a7'::uuid, $pea0$Sí, puede sumar 1 materia 100 % virtual, que se rige por las reglas de EDH.$pea0$, true, 1, $pea0$Es una opción de grado en ED.$pea0$, null::int, null),
  ('cf71a340-a80a-4796-844e-3e40ed8fe437'::uuid, $pea0$No, en ED todo es con asistencia.$pea0$, false, 2, $pea0$Hay esa opción.$pea0$, null::int, null),
  ('734445bb-1d55-45f5-879b-50397f029a23'::uuid, $pea0$Sí, hasta 3.$pea0$, false, 3, $pea0$Es 1.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e51bdc59-fe94-45d0-8dd8-64769ed246ad'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7912822c-679e-4407-8542-b429f7888e4c'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de PD? Marcá todas las correctas.$pea0$, $pea0$Exige 75 % de asistencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7912822c-679e-4407-8542-b429f7888e4c'::uuid and not public.pregunta_en_uso('7912822c-679e-4407-8542-b429f7888e4c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7912822c-679e-4407-8542-b429f7888e4c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a951011a-bbc9-4ed7-8c84-0e6fcf08b381'::uuid, $pea0$Es presencial, con telepresencia y tutores dinamizadores en el CAU.$pea0$, true, 1, null, null::int, null),
  ('b355c48c-d8a8-4a4f-8e61-5ebd4d35d200'::uuid, $pea0$Las materias se cursan cuatrimestralmente con actividades sincrónicas.$pea0$, true, 2, null, null::int, null),
  ('a6a876c3-7f2d-4279-8392-836b02123607'::uuid, $pea0$La asistencia se registra con la App Siglo 21.$pea0$, true, 3, null, null::int, null),
  ('966bde51-4d81-4d64-8bde-9286e2e15d71'::uuid, $pea0$Tiene EFIP después del Seminario Final.$pea0$, false, 4, $pea0$En PD sigue la Defensa Oral, sin EFIP.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7912822c-679e-4407-8542-b429f7888e4c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c2a665d2-99f1-4696-8b46-4a2a811535aa'::uuid, 'opcion_multiple', $pea0$¿Para quién está pensada Distancia (ED o EDH)?$pea0$, $pea0$En EDH no hay asistencia; en ED, encuentros periódicos en el CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c2a665d2-99f1-4696-8b46-4a2a811535aa'::uuid and not public.pregunta_en_uso('c2a665d2-99f1-4696-8b46-4a2a811535aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c2a665d2-99f1-4696-8b46-4a2a811535aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cfd21484-0c3b-4086-8de8-9bb33b059176'::uuid, $pea0$Para quien vive cerca del CAU.$pea0$, false, 1, $pea0$No es el criterio.$pea0$, null::int, null),
  ('654b4cf0-60d7-498e-859d-bcaa82282ad5'::uuid, $pea0$Para quien no puede asistir regularmente.$pea0$, true, 2, $pea0$Así se define.$pea0$, null::int, null),
  ('599042f2-4cfe-48cc-844e-147b7cdc2015'::uuid, $pea0$Solo para extranjeros.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c2a665d2-99f1-4696-8b46-4a2a811535aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('faf997b5-4a72-4cd9-8ee5-abc19997366b'::uuid, 'opcion_multiple', $pea0$Al pedir pasar a un plan más nuevo, ¿qué tiene que quedar en el ticket?$pea0$, $pea0$Va a Trámites como "Cambio de plan de estudio".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'faf997b5-4a72-4cd9-8ee5-abc19997366b'::uuid and not public.pregunta_en_uso('faf997b5-4a72-4cd9-8ee5-abc19997366b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'faf997b5-4a72-4cd9-8ee5-abc19997366b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c12da4ed-705d-44bb-8044-0111a6e9af96'::uuid, $pea0$Solo el número de legajo.$pea0$, false, 1, $pea0$Falta lo principal.$pea0$, null::int, null),
  ('557be390-ce14-4bf3-86b4-52e91e2ae8f9'::uuid, $pea0$Su aceptación, después de explicarle cómo quedan sus materias Regulares o Libre por Nota y que incorpora las del plan nuevo.$pea0$, true, 2, $pea0$La aceptación queda registrada.$pea0$, null::int, null),
  ('77a46bf1-0d67-4df6-8a24-42fff3b206f8'::uuid, $pea0$La firma del director.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('faf997b5-4a72-4cd9-8ee5-abc19997366b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid, 'opcion_multiple', $pea0$Un estudiante promocionó una materia pero tiene pendiente la correlativa anterior. ¿Qué pasa?$pea0$, $pea0$Con una correlativa pendiente, tiene 60 días para aprobarla; si no, la materia queda Regular.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere renunciar a la regularidad de una materia. ¿Qué es lo más importante que le decís?$pea0$, $pea0$La renuncia a la regularidad es autogestiva e irreversible.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid, 'opcion_multiple', $pea0$Un ingresante de grado a distancia quiere sumar una materia extra. ¿Qué le decís?$pea0$, $pea0$Los ingresantes no cursan materias extras.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid, 'verdadero_falso', $pea0$El Placement Test de Inglés se puede repetir si el estudiante no está conforme con el nivel.$pea0$, $pea0$Se hace una sola vez por licencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid and not public.pregunta_en_uso('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f31e8be8-6ac2-4eea-8e54-02d7bb4f8e5c'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('00a89880-b391-45b1-8c5f-2d2dabad5d3e'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid, 'opcion_multiple', $pea0$Un estudiante le escribió al docente por la mensajería del aula hace tres días y no tuvo respuesta. ¿Qué hacés?$pea0$, $pea0$Pasadas 48 horas sin respuesta por la mensajería del aula, se deriva a SGEA con la captura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a838845f-0ef2-472f-8a59-7a6577bf4645'::uuid, 'ordenar', $pea0$Una estudiante quiere renunciar a la regularidad de una materia. Ordená los pasos en el Portal.$pea0$, $pea0$Es 100 % autogestiva e irreversible: antes, contale que pierde la regularidad para siempre. Solo registrás la tipificación "Renuncia de Regularidad de Materia".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b45922cb-6364-41c2-8f3b-a992861775fc'::uuid, 'formulario', $pea0$Terminó el cursado y la condición de una materia no cambió. Completá cómo lo gestionás.$pea0$, $pea0$La condición se reprocesa sola a las 72 horas del fin del cursado: no se pide antes. El reproceso de Idioma va a SGEA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Horas que hay que esperar el reproceso automático"},{"id":"c2","tipo":"select","etiqueta":"Área a la que se deriva después","opciones":["Operativo SOA","SGEA","Gestiones N2","Trámites"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["72","72 horas"],"c2":["Operativo SOA"],"c3":["3","tres"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b45922cb-6364-41c2-8f3b-a992861775fc'::uuid and not public.pregunta_en_uso('b45922cb-6364-41c2-8f3b-a992861775fc'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f342e5b3-fd12-4816-8792-52fa5ef69496'::uuid, 'clasificar', $pea0$¿A qué área derivás cada reclamo?$pea0$, $pea0$Los reclamos al docente y las materias sin tutor van a SGEA; la inscripción por excepción a distancia, a Gestiones N2; la extensión de regularidad, a Operativo SOA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["SGEA","Gestiones N2","Operativo SOA"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('27370c29-e2b9-4a6e-8460-f0414018838c'::uuid, 'opcion_multiple', $pea0$Un estudiante de grado en EDH quiere inscribirse a una materia de cuarto cuatrimestre. ¿Qué necesita? Marcá todas las correctas.$pea0$, $pea0$Además, el legajo completo y hacerlo dentro del período del Calendario Académico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('90b3fa51-0b92-4bbc-8182-8f20d33a24fe'::uuid, 'clasificar', $pea0$¿Cuántas materias puede inscribir al inicio del semestre (sin extras)?$pea0$, $pea0$En grado se suman 2 extras; en pregrado, 2; Procurador, 5 + 2.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Hasta 6","Hasta 4","Hasta 8","Hasta 5"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '90b3fa51-0b92-4bbc-8182-8f20d33a24fe'::uuid and not public.pregunta_en_uso('90b3fa51-0b92-4bbc-8182-8f20d33a24fe'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '90b3fa51-0b92-4bbc-8182-8f20d33a24fe'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5d66ebdc-0277-4c7a-89c6-0c952003f102'::uuid, $pea0$Grado en ED o EDH$pea0$, false, 1, null, null::int, $pea0$Hasta 6$pea0$),
  ('737f3517-bfef-4ed7-85d2-41702cb71e11'::uuid, $pea0$Pregrado en ED o EDH$pea0$, false, 2, null, null::int, $pea0$Hasta 4$pea0$),
  ('d972f8b4-3245-4d62-8d78-ee1d11ac3d7e'::uuid, $pea0$PD$pea0$, false, 3, null, null::int, $pea0$Hasta 8$pea0$),
  ('5feee97d-1fbc-4171-8e50-ba956585fe1a'::uuid, $pea0$Procurador$pea0$, false, 4, null, null::int, $pea0$Hasta 5$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('90b3fa51-0b92-4bbc-8182-8f20d33a24fe'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('530e3e8b-cf34-4cad-8bc2-cc1defd31f14'::uuid, 'clasificar', $pea0$Correlativas: ¿qué condición necesita la correlativa?$pea0$, $pea0$Las correlativas se consultan en el Portal: Plan de Estudio, Ver Correlativas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Regular","Aprobada"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '530e3e8b-cf34-4cad-8bc2-cc1defd31f14'::uuid and not public.pregunta_en_uso('530e3e8b-cf34-4cad-8bc2-cc1defd31f14'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '530e3e8b-cf34-4cad-8bc2-cc1defd31f14'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('15538d4c-a955-4045-884a-754197f81ca9'::uuid, $pea0$Para inscribirse a la materia$pea0$, false, 1, null, null::int, $pea0$Regular$pea0$),
  ('dce918a7-3443-4c45-837b-77e0f1985d8d'::uuid, $pea0$Para aprobarla en un final$pea0$, false, 2, null, null::int, $pea0$Aprobada$pea0$),
  ('9a96e2e8-546f-477a-86b4-81924dea7e7b'::uuid, $pea0$Para promocionarla$pea0$, false, 3, null, null::int, $pea0$Aprobada$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('530e3e8b-cf34-4cad-8bc2-cc1defd31f14'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1ada08fd-ac60-4fa0-84d2-4aae394e6ced'::uuid, 'formulario', $pea0$Cumplió la promoción, pero la correlativa anterior sigue regular. Completá.$pea0$, $pea0$Si queda Regular, la rinde en un final.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días para aprobar la correlativa"},{"id":"c2","tipo":"select","etiqueta":"Desde cuándo se cuentan","opciones":["Desde que terminó la materia","Desde la inscripción","Desde el primer parcial"]},{"id":"c3","tipo":"select","etiqueta":"Si no la aprueba a tiempo, la materia queda","opciones":["Regular","Libre","Aprobada"]}]}$pea0$::jsonb, $pea0${"c1":["60","sesenta"],"c2":["Desde que terminó la materia"],"c3":["Regular"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1ada08fd-ac60-4fa0-84d2-4aae394e6ced'::uuid and not public.pregunta_en_uso('1ada08fd-ac60-4fa0-84d2-4aae394e6ced'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6437e0db-14f7-4d8b-8fcb-3fc39de683a3'::uuid, 'formulario', $pea0$Completá las fechas del calendario de Distancia.$pea0$, $pea0$La excepción es MIP, que es cuatrimestral: parciales en las semanas 1–8 y 10–17, y recuperatorio en la 18.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Semanas del primer parcial","opciones":["1 a 4","5 a 8","7 y 8"]},{"id":"c2","tipo":"select","etiqueta":"Semanas del segundo parcial","opciones":["5 a 8","1 a 4","14 y 15"]},{"id":"c3","tipo":"texto","etiqueta":"Semana de recuperatorios e integradores"}]}$pea0$::jsonb, $pea0${"c1":["1 a 4"],"c2":["5 a 8"],"c3":["9","nueve"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6437e0db-14f7-4d8b-8fcb-3fc39de683a3'::uuid and not public.pregunta_en_uso('6437e0db-14f7-4d8b-8fcb-3fc39de683a3'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9a37f612-dfc1-4bcf-87f6-b0d528deeb2b'::uuid, 'clasificar', $pea0$¿En qué semanas vencen los TP en Distancia?$pea0$, $pea0$Las fechas exactas, en el calendario vigente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Semanas 5 y 8","Semanas 4, 5, 7 y 8","Semanas 5, 9, 12 y 16"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9a37f612-dfc1-4bcf-87f6-b0d528deeb2b'::uuid and not public.pregunta_en_uso('9a37f612-dfc1-4bcf-87f6-b0d528deeb2b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9a37f612-dfc1-4bcf-87f6-b0d528deeb2b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('86b74653-fa96-4e2b-80f5-087bb016a85a'::uuid, $pea0$MEC$pea0$, false, 1, null, null::int, $pea0$Semanas 5 y 8$pea0$),
  ('9d5db214-1867-4ffd-8f50-7efab3eace48'::uuid, $pea0$MAP$pea0$, false, 2, null, null::int, $pea0$Semanas 5 y 8$pea0$),
  ('5ae7158d-4f90-4316-8a5a-92a773b0c16a'::uuid, $pea0$MIA$pea0$, false, 3, null, null::int, $pea0$Semanas 4, 5, 7 y 8$pea0$),
  ('7408a6c0-ee23-4d80-8b02-0ca6a1769e2d'::uuid, $pea0$MIP$pea0$, false, 4, null, null::int, $pea0$Semanas 5, 9, 12 y 16$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9a37f612-dfc1-4bcf-87f6-b0d528deeb2b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a8cce9f4-200d-4759-8b28-423334c62137'::uuid, 'formulario', $pea0$Materias de verano. Completá.$pea0$, $pea0$Se paga un arancel por materia antes de empezar y no aplican becas ni beneficios.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Mínimo de inscriptos para abrir una materia"},{"id":"c2","tipo":"texto","etiqueta":"Materias como máximo"},{"id":"c3","tipo":"select","etiqueta":"¿Pueden cursar los ingresantes?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["15","quince"],"c2":["4","cuatro"],"c3":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a8cce9f4-200d-4759-8b28-423334c62137'::uuid and not public.pregunta_en_uso('a8cce9f4-200d-4759-8b28-423334c62137'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d520fcbc-0b07-4d72-8f62-83e9ff917992'::uuid, 'clasificar', $pea0$Verano: ¿en qué condición queda cada estudiante? (correlativas aprobadas)$pea0$, $pea0$Para regularizar: 3 de 4 TP y 2 parciales con 5 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Promoción directa","Regular","No regulariza"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd520fcbc-0b07-4d72-8f62-83e9ff917992'::uuid and not public.pregunta_en_uso('d520fcbc-0b07-4d72-8f62-83e9ff917992'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd520fcbc-0b07-4d72-8f62-83e9ff917992'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fa2258b9-8fb9-4a62-82e6-dbce1d1f87f8'::uuid, $pea0$3 de 4 TP con 7 o más y 2 parciales con 7 o más$pea0$, false, 1, null, null::int, $pea0$Promoción directa$pea0$),
  ('a5eba397-38dc-4d5d-89f1-780a8f18bc47'::uuid, $pea0$3 de 4 TP con 5 o más y 2 parciales con 5 o más$pea0$, false, 2, null, null::int, $pea0$Regular$pea0$),
  ('3e84abd6-ae43-417b-833e-d37339877ac2'::uuid, $pea0$2 de 4 TP aprobados$pea0$, false, 3, null, null::int, $pea0$No regulariza$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d520fcbc-0b07-4d72-8f62-83e9ff917992'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f8ec5aa8-7a31-466b-8acd-9e9000a65d5f'::uuid, 'opcion_multiple', $pea0$Un estudiante de un plan viejo estuvo inactivo más de un período y no terminó en el plazo del plan. Al retomar, ¿qué pasa?$pea0$, $pea0$Un plan viejo se conserva por la duración teórica de la carrera más un año.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f8ec5aa8-7a31-466b-8acd-9e9000a65d5f'::uuid and not public.pregunta_en_uso('f8ec5aa8-7a31-466b-8acd-9e9000a65d5f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f8ec5aa8-7a31-466b-8acd-9e9000a65d5f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('547377de-ed41-4c38-87bd-c1b52c491e39'::uuid, $pea0$Sigue en su plan de origen.$pea0$, false, 1, $pea0$No puede seguir en su plan.$pea0$, null::int, null),
  ('8c01e41c-5a52-4673-8ad0-91b3e7a66af1'::uuid, $pea0$Es migrado al plan vigente.$pea0$, true, 2, $pea0$Así lo establece la norma.$pea0$, null::int, null),
  ('e009f6c6-f5b0-4328-872d-5ae7359067c4'::uuid, $pea0$Tiene que empezar la carrera de cero.$pea0$, false, 3, $pea0$Las materias comunes se reconocen.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f8ec5aa8-7a31-466b-8acd-9e9000a65d5f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f4a769d6-9547-4692-8bcc-b772d2842cf9'::uuid, 'clasificar', $pea0$Migración de plan: ¿qué pasa con cada materia?$pea0$, $pea0$Al migrar debe cursar todas las materias del plan nuevo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Equivalencia directa y automática","Puede tomarse como electiva","La tiene que cursar"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f4a769d6-9547-4692-8bcc-b772d2842cf9'::uuid and not public.pregunta_en_uso('f4a769d6-9547-4692-8bcc-b772d2842cf9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f4a769d6-9547-4692-8bcc-b772d2842cf9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('889c690f-f013-4694-8db2-64233b5f0a2d'::uuid, $pea0$Está en los dos planes$pea0$, false, 1, null, null::int, $pea0$Equivalencia directa y automática$pea0$),
  ('c07371c3-cfed-41ed-8c0e-8d6e6693f538'::uuid, $pea0$Aprobada en el plan viejo y no está en el nuevo$pea0$, false, 2, null, null::int, $pea0$Puede tomarse como electiva$pea0$),
  ('0aece691-e11f-44b5-81a8-ffef70ccf349'::uuid, $pea0$Está solo en el plan nuevo$pea0$, false, 3, null, null::int, $pea0$La tiene que cursar$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f4a769d6-9547-4692-8bcc-b772d2842cf9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('25d3d78e-219e-4e3e-8033-2896e3ae2be2'::uuid, 'ordenar', $pea0$Una estudiante quiere anular la inscripción a una materia. Ordená según el momento.$pea0$, $pea0$Un 0 o un ausente en un parcial no cuentan como actividad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '25d3d78e-219e-4e3e-8033-2896e3ae2be2'::uuid and not public.pregunta_en_uso('25d3d78e-219e-4e3e-8033-2896e3ae2be2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '25d3d78e-219e-4e3e-8033-2896e3ae2be2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8cd93341-db55-4e97-8c01-f7a853e3e9b4'::uuid, $pea0$Dentro del período de inscripción: la anula ella desde el Portal$pea0$, false, 1, null, 1::int, null),
  ('1fad07db-3e14-4e26-8ebe-951540e2a819'::uuid, $pea0$Después del período y sin actividad: Gestiones N2, "Anulación inscripción de materias"$pea0$, false, 2, null, 2::int, null),
  ('11f7fee5-e428-43a6-8fe7-994aacb9af72'::uuid, $pea0$Con actividad académica: solo lo pide SOPER, si tiene aplicada la garantía de adaptación$pea0$, false, 3, null, 3::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('25d3d78e-219e-4e3e-8033-2896e3ae2be2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('37a00c61-c290-4e03-82a6-b71e783bed15'::uuid, 'opcion_multiple', $pea0$Renuncia a la regularidad. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Si no cumple los requisitos, ve "No puede continuar con el proceso de baja regularidad".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '37a00c61-c290-4e03-82a6-b71e783bed15'::uuid and not public.pregunta_en_uso('37a00c61-c290-4e03-82a6-b71e783bed15'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '37a00c61-c290-4e03-82a6-b71e783bed15'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3c8505ce-360c-418a-87ac-a7513ca91d29'::uuid, $pea0$Es 100 % autogestiva y no se deriva.$pea0$, true, 1, null, null::int, null),
  ('a3d0db09-bf3c-4d28-8175-0cb4f060d394'::uuid, $pea0$Es irreversible.$pea0$, true, 2, null, null::int, null),
  ('8e5561c6-0aa7-41a3-85db-585a624a74b0'::uuid, $pea0$La baja se completa recién cuando se confirma la nueva inscripción.$pea0$, true, 3, null, null::int, null),
  ('ce2fe044-51b6-4952-8d2f-788b3437015e'::uuid, $pea0$El asesor la hace desde SGU.$pea0$, false, 4, $pea0$La hace el estudiante en el Portal.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('37a00c61-c290-4e03-82a6-b71e783bed15'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1c534cdc-f56a-4abc-8675-7dab7c6f0c9b'::uuid, 'clasificar', $pea0$¿Qué validás antes de pedir una revisión de condición?$pea0$, $pea0$También que no tenga sanciones. Las inconsistencias de asistencia no se derivan a SOA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["En todas las modalidades","En ED","En presencial"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1c534cdc-f56a-4abc-8675-7dab7c6f0c9b'::uuid and not public.pregunta_en_uso('1c534cdc-f56a-4abc-8675-7dab7c6f0c9b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1c534cdc-f56a-4abc-8675-7dab7c6f0c9b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('561ccaec-4606-43af-88ca-6294179a4389'::uuid, $pea0$Correlativas directas e indirectas$pea0$, false, 1, null, null::int, $pea0$En todas las modalidades$pea0$),
  ('9a915ade-98bd-463b-8166-7e094cc3341c'::uuid, $pea0$Pago del semestre hecho$pea0$, false, 2, null, null::int, $pea0$En todas las modalidades$pea0$),
  ('1498b44a-6901-40bc-8035-5c0e06bcbf3d'::uuid, $pea0$Asistencia a las open class$pea0$, false, 3, null, null::int, $pea0$En ED$pea0$),
  ('85fde922-91c7-4c1d-85b8-415d90093f13'::uuid, $pea0$75 % de asistencia y que no haya cátedras duplicadas$pea0$, false, 4, null, null::int, $pea0$En presencial$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1c534cdc-f56a-4abc-8675-7dab7c6f0c9b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2f0a2063-a519-4f54-83cc-70ccdbe1adce'::uuid, 'formulario', $pea0$Extensión de regularidad por fuerza mayor. Completá.$pea0$, $pea0$Va con legajo, materia, motivo y el certificado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Operativo SOA","SGEA","Gestiones N2"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo (días hábiles)"},{"id":"c3","tipo":"select","etiqueta":"Materia a la que no aplica","opciones":["Trabajo Final de Grado","Inglés","Práctica Solidaria"]}]}$pea0$::jsonb, $pea0${"c1":["Operativo SOA"],"c2":["5","cinco"],"c3":["Trabajo Final de Grado"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2f0a2063-a519-4f54-83cc-70ccdbe1adce'::uuid and not public.pregunta_en_uso('2f0a2063-a519-4f54-83cc-70ccdbe1adce'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('de76f2a7-a5aa-4b3c-8f69-327657f134d5'::uuid, 'clasificar', $pea0$Reclamos al docente. ¿Corresponde derivar?$pea0$, $pea0$Primero, que escriba por el canal oficial. Las cátedras se organizan mientras siguen abiertas las inscripciones.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'de76f2a7-a5aa-4b3c-8f69-327657f134d5'::uuid and not public.pregunta_en_uso('de76f2a7-a5aa-4b3c-8f69-327657f134d5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'de76f2a7-a5aa-4b3c-8f69-327657f134d5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8b178f84-f686-45dd-8801-6acd6f3cf4f2'::uuid, $pea0$Escribió por la mensajería del Aula hace 3 días hábiles sin respuesta$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('88147e2c-284d-44d3-84a7-da97ae189ba8'::uuid, $pea0$Le escribió por mail personal hace una semana$pea0$, false, 2, null, null::int, $pea0$No$pea0$),
  ('4688c459-fc7a-46a2-8172-e44acada1fa4'::uuid, $pea0$TP de MIA entregado sin nota a los 9 días corridos del vencimiento$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('37d48d33-fef5-4119-8fde-6eb95ad25748'::uuid, $pea0$Materia "SIN TUTORÍA" con las inscripciones todavía abiertas$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('de76f2a7-a5aa-4b3c-8f69-327657f134d5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('633a6ada-ffc9-4f21-8ece-a87f72ab5682'::uuid, 'formulario', $pea0$TP sin corregir en una materia MIP. Completá.$pea0$, $pea0$Va con el número de TP y el profesor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días corridos desde el vencimiento para reclamar"},{"id":"c2","tipo":"select","etiqueta":"Área","opciones":["SGEA","Operativo SOA","Contenido"]},{"id":"c3","tipo":"select","etiqueta":"Tipificación","opciones":["Demora en corrección de trabajo práctico","Carga de nota TP corrección automática","Materia sin tutor asignado"]}]}$pea0$::jsonb, $pea0${"c1":["7","siete"],"c2":["SGEA"],"c3":["Demora en corrección de trabajo práctico"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '633a6ada-ffc9-4f21-8ece-a87f72ab5682'::uuid and not public.pregunta_en_uso('633a6ada-ffc9-4f21-8ece-a87f72ab5682'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c7c1fda7-14aa-4a68-8070-a7bbc85b07f6'::uuid, 'formulario', $pea0$Inglés. Completá.$pea0$, $pea0$Se inscribe solo desde el Portal, después de pagar su segunda matrícula.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Niveles"},{"id":"c2","tipo":"texto","etiqueta":"Porcentaje para pasar de nivel (avance y Final Test)"},{"id":"c3","tipo":"select","etiqueta":"Duración de la plataforma","opciones":["Un año","Seis meses","Toda la carrera"]}]}$pea0$::jsonb, $pea0${"c1":["10","diez"],"c2":["70","70 %","70%"],"c3":["Un año"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c7c1fda7-14aa-4a68-8070-a7bbc85b07f6'::uuid and not public.pregunta_en_uso('c7c1fda7-14aa-4a68-8070-a7bbc85b07f6'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cb0eba80-ffa2-443d-875a-199676f3bf17'::uuid, 'formulario', $pea0$El examen final integrador de Inglés. Completá.$pea0$, $pea0$El progreso no se conserva: si vence el plazo o desaprueba las 3 oportunidades, empieza de cero.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Preguntas"},{"id":"c2","tipo":"texto","etiqueta":"Nota para aprobar"},{"id":"c3","tipo":"select","etiqueta":"Meses y oportunidades","opciones":["18 meses y 3 oportunidades","12 meses y 1 oportunidad","6 meses y 2 oportunidades"]}]}$pea0$::jsonb, $pea0${"c1":["50","cincuenta"],"c2":["4","cuatro"],"c3":["18 meses y 3 oportunidades"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cb0eba80-ffa2-443d-875a-199676f3bf17'::uuid and not public.pregunta_en_uso('cb0eba80-ffa2-443d-875a-199676f3bf17'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f28443f6-116e-41b8-8089-22494d0fd81c'::uuid, 'clasificar', $pea0$¿Cursa Inglés?$pea0$, $pea0$Lo cursan todas las carreras de grado salvo Abogacía, Contador Público, Diseño Gráfico y los Ciclos de Complementación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["No","Sí"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f28443f6-116e-41b8-8089-22494d0fd81c'::uuid and not public.pregunta_en_uso('f28443f6-116e-41b8-8089-22494d0fd81c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f28443f6-116e-41b8-8089-22494d0fd81c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('600d1298-15e0-4b6e-8f19-1a2808c9a0fa'::uuid, $pea0$Abogacía$pea0$, false, 1, null, null::int, $pea0$No$pea0$),
  ('7971bd56-a42c-4412-8b42-262bf1a50012'::uuid, $pea0$Contador Público$pea0$, false, 2, null, null::int, $pea0$No$pea0$),
  ('a86eb951-eca3-4c89-8427-e50aac21aaec'::uuid, $pea0$Diseño Gráfico$pea0$, false, 3, null, null::int, $pea0$No$pea0$),
  ('e0541530-b1b5-45ee-8086-3f4e43d6bbe8'::uuid, $pea0$Licenciatura en Administración$pea0$, false, 4, null, null::int, $pea0$Sí$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f28443f6-116e-41b8-8089-22494d0fd81c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('488dbf4b-0eac-4866-8271-a27575899a07'::uuid, 'clasificar', $pea0$Idioma: ¿a qué área va cada gestión?$pea0$, $pea0$Todas tardan 72 horas hábiles y, sin las capturas pedidas, no se reciben.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["SGEA","Operativo SOA","Gestiones N2"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '488dbf4b-0eac-4866-8271-a27575899a07'::uuid and not public.pregunta_en_uso('488dbf4b-0eac-4866-8271-a27575899a07'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '488dbf4b-0eac-4866-8271-a27575899a07'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cccc588b-8e30-451f-8207-51350c77d723'::uuid, $pea0$Rehabilitar el Placement Test por un corte de luz$pea0$, false, 1, null, null::int, $pea0$SGEA$pea0$),
  ('aad3732e-0b06-4f31-89db-c56029a51f7c'::uuid, $pea0$No puede inscribirse a Inglés desde el Portal$pea0$, false, 2, null, null::int, $pea0$Operativo SOA$pea0$),
  ('47ea5a42-2064-47c1-8cc9-a10092e4f467'::uuid, $pea0$Cumplió la regularidad y sigue "Cursando"$pea0$, false, 3, null, null::int, $pea0$Operativo SOA$pea0$),
  ('097f63b7-1495-4825-8729-5e818dc4fc16'::uuid, $pea0$Falla la plataforma de idioma$pea0$, false, 4, null, null::int, $pea0$Gestiones N2$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('488dbf4b-0eac-4866-8271-a27575899a07'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('286e0e7a-2ecb-4e5c-8fa9-a8cc7b3cd1a2'::uuid, 'opcion_multiple', $pea0$Un estudiante cerró la ventana de English Discoveries y perdió su avance. ¿Qué le recomendás para la próxima?$pea0$, $pea0$Si no puede entrar, primero que borre las cookies.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '286e0e7a-2ecb-4e5c-8fa9-a8cc7b3cd1a2'::uuid and not public.pregunta_en_uso('286e0e7a-2ecb-4e5c-8fa9-a8cc7b3cd1a2'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '286e0e7a-2ecb-4e5c-8fa9-a8cc7b3cd1a2'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ca29d661-2060-4dfa-85bc-090337de714e'::uuid, $pea0$Que guarde capturas.$pea0$, false, 1, $pea0$No guarda el progreso.$pea0$, null::int, null),
  ('135a4655-d45f-4d8a-8e49-d06c3041fed8'::uuid, $pea0$Que salga siempre con "log out".$pea0$, true, 2, $pea0$Así se guarda el progreso.$pea0$, null::int, null),
  ('fb01d0a4-c536-4a4d-8c84-1eb4a252cbbe'::uuid, $pea0$Que use el celular.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('286e0e7a-2ecb-4e5c-8fa9-a8cc7b3cd1a2'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('42d8c5a0-42d1-4ba4-83bf-5502318f4e9a'::uuid, 'clasificar', $pea0$Electivas: ¿cuántos créditos pide cada plan?$pea0$, $pea0$4 créditos son 1 electiva y 8 créditos, hasta 2.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["8 créditos","4 créditos","12 créditos","No tiene electivas"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '42d8c5a0-42d1-4ba4-83bf-5502318f4e9a'::uuid and not public.pregunta_en_uso('42d8c5a0-42d1-4ba4-83bf-5502318f4e9a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '42d8c5a0-42d1-4ba4-83bf-5502318f4e9a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f66bd079-ff4c-43c6-8718-973291dc220a'::uuid, $pea0$Abogacía plan 2018$pea0$, false, 1, null, null::int, $pea0$8 créditos$pea0$),
  ('07860450-0d3e-405d-806f-1a0f1e16dc43'::uuid, $pea0$Abogacía plan 2021/2022$pea0$, false, 2, null, null::int, $pea0$4 créditos$pea0$),
  ('3733379c-b5c2-4a45-8679-2b0e95e3e0c2'::uuid, $pea0$Contador plan 2018$pea0$, false, 3, null, null::int, $pea0$12 créditos$pea0$),
  ('0bf811d7-6262-46e3-8de0-f10abd86bfba'::uuid, $pea0$Contador plan 2021/2022$pea0$, false, 4, null, null::int, $pea0$8 créditos$pea0$),
  ('39f65926-33b2-405a-8c5d-0468296c93e8'::uuid, $pea0$Psicología$pea0$, false, 5, null, null::int, $pea0$No tiene electivas$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('42d8c5a0-42d1-4ba4-83bf-5502318f4e9a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('66cadc59-f192-401e-8835-ebec4562c39a'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de las electivas? Marcá todas las correctas.$pea0$, $pea0$La oferta vigente está en La Nube.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '66cadc59-f192-401e-8835-ebec4562c39a'::uuid and not public.pregunta_en_uso('66cadc59-f192-401e-8835-ebec4562c39a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '66cadc59-f192-401e-8835-ebec4562c39a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8a6ab77a-8baf-477e-8cf3-c08fee260925'::uuid, $pea0$Solo puede cursar las habilitadas para su carrera.$pea0$, true, 1, null, null::int, null),
  ('5430bff2-d17a-4235-876a-efbd69b979ac'::uuid, $pea0$En ED, las cursa solo en EDH.$pea0$, true, 2, null, null::int, null),
  ('7d347031-e021-4cec-8f35-6609ba0a0eec'::uuid, $pea0$Los idiomas y la Práctica Solidaria no sirven como electivas.$pea0$, true, 3, null, null::int, null),
  ('be96cfe5-cc84-4981-87af-057dc9877d4b'::uuid, $pea0$Puede cursar más electivas de las que pide su plan.$pea0$, false, 4, $pea0$No puede.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('66cadc59-f192-401e-8835-ebec4562c39a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e3d7bdd3-5883-47fb-8106-3feb00e37875'::uuid, 'opcion_multiple', $pea0$Inscripción por excepción: el estudiante tiene equivalencias pendientes. ¿Lo inscribís?$pea0$, $pea0$Tampoco se derivan pedidos de inscripción de ingresantes a Operativo SOA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e3d7bdd3-5883-47fb-8106-3feb00e37875'::uuid and not public.pregunta_en_uso('e3d7bdd3-5883-47fb-8106-3feb00e37875'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e3d7bdd3-5883-47fb-8106-3feb00e37875'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ec8f9add-fec1-4f54-8a9b-d83b7b9e190d'::uuid, $pea0$Sí, si las equivalencias van a salir.$pea0$, false, 1, $pea0$No se da por hecho.$pea0$, null::int, null),
  ('fa80c6f9-b93d-4220-8b1b-3773811ae19d'::uuid, $pea0$No: con equivalencias pendientes no es excepción; el trámite tiene que estar terminado.$pea0$, true, 2, $pea0$No se inscribe a nadie dando por hecho las equivalencias.$pea0$, null::int, null),
  ('5ab5595a-aeaa-4ce0-88b5-6b0bb9628398'::uuid, $pea0$Sí, con un ticket a SOPER.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e3d7bdd3-5883-47fb-8106-3feb00e37875'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('ea83e8fe-d00b-4001-8a2b-ab6a953e820f'::uuid, $pea0$Examen final: Egreso$pea0$, 'integrador', '392c63fd-382d-4643-8e37-96656a8b45e4'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('df9cbbd1-8cf7-45dd-8992-81a2ab259807'::uuid, 'ea83e8fe-d00b-4001-8a2b-ab6a953e820f'::uuid, '392c63fd-382d-4643-8e37-96656a8b45e4'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('848a60fa-4317-4041-82f7-23b315346a4e'::uuid, 'ea83e8fe-d00b-4001-8a2b-ab6a953e820f'::uuid, 'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('c29ce0e6-3596-4a76-8dca-d72c0ac03128'::uuid, $pea0$Examen del módulo: Trabajo final$pea0$, 'modulo', 'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('86310d80-183e-4686-831c-131cd345de7c'::uuid, 'ea83e8fe-d00b-4001-8a2b-ab6a953e820f'::uuid, '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('4875b94b-9025-4040-8c5e-56acbde3dd00'::uuid, $pea0$Examen del módulo: Título y colación$pea0$, 'modulo', '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid, 'opcion_multiple', $pea0$Un estudiante de Seminario Final quiere cambiar la temática después de la entrega 2. ¿Qué le decís?$pea0$, $pea0$La Línea Temática del TFG no se puede modificar una vez elegida.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid, 'opcion_multiple', $pea0$¿Cuánto tiempo tiene la CAE para evaluar el TFG?$pea0$, $pea0$La CAE tiene hasta 60 días corridos; la primera devolución, en los primeros 15.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid, 'opcion_multiple', $pea0$Una estudiante con la CAE aprobada vive en otra provincia y pide la Defensa Oral por Zoom. ¿Qué le decís?$pea0$, $pea0$La Defensa Oral es presencial, salvo residencia en el exterior o privación de la libertad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid, 'verdadero_falso', $pea0$Se puede extender la regularidad del Seminario Final para rendir el EFIP II.$pea0$, $pea0$La extensión necesita aprobación del Director y nunca es para el EFIP II.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e056f31b-2649-4a16-888a-e9e306595a6b'::uuid and not public.pregunta_en_uso('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e056f31b-2649-4a16-888a-e9e306595a6b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0a7fe758-c4a3-4a5c-80c3-830d43602600'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('c4a555f5-b2db-4794-813a-3bb41644026e'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('480af981-8bf2-432b-87e6-307c14a883e3'::uuid, 'opcion_multiple', $pea0$¿Cómo se compone la nota final del TFG?$pea0$, $pea0$La nota final pondera 60 % Seminario + CAE y 40 % Defensa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e8b92718-1f12-4262-80ea-aa48f39a9559'::uuid, 'ordenar', $pea0$Ordená las etapas del Trabajo Final de Graduación.$pea0$, $pea0$El TFG tiene 3 etapas. La CAE empieza cuando Seminario Final queda Regular, y la defensa se habilita cuando la CAE aprueba el trabajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d72b9472-815e-4087-8ec4-3c618285c953'::uuid, 'formulario', $pea0$La CAE habilitó la defensa de un estudiante de EDH. Completá.$pea0$, $pea0$Además necesita el visado académico del analítico. La defensa es virtual solo para privados de la libertad o residentes en el exterior, con documentación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días corridos que tiene para pedir la mesa"},{"id":"c2","tipo":"select","etiqueta":"Qué examen necesita aprobado antes, salvo en Licenciatura en Educación","opciones":["EFIP II","EFIP I","Universitarios 21"]},{"id":"c3","tipo":"select","etiqueta":"Dónde se rinde","opciones":["Presencial en el Campus","Virtual desde su casa","En su CAU"]}]}$pea0$::jsonb, $pea0${"c1":["30","treinta"],"c2":["EFIP II"],"c3":["Presencial en el Campus"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd72b9472-815e-4087-8ec4-3c618285c953'::uuid and not public.pregunta_en_uso('d72b9472-815e-4087-8ec4-3c618285c953'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b136f5ec-d66a-44c3-88e4-a7433c9d4d9f'::uuid, 'formulario', $pea0$Completá cómo se calcula la nota final del TFG.$pea0$, $pea0$Las dos instancias deben estar aprobadas, en una escala de 4 a 10.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Peso de Seminario Final + CAE (%)"},{"id":"c2","tipo":"texto","etiqueta":"Peso de la Defensa Oral (%)"},{"id":"c3","tipo":"select","etiqueta":"Si la nota final es menor a 4","opciones":["Recursa Seminario Final con un nuevo TFG","Repite solo la defensa","Rinde un recuperatorio"]}]}$pea0$::jsonb, $pea0${"c1":["60","60 %"],"c2":["40","40 %"],"c3":["Recursa Seminario Final con un nuevo TFG"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b136f5ec-d66a-44c3-88e4-a7433c9d4d9f'::uuid and not public.pregunta_en_uso('b136f5ec-d66a-44c3-88e4-a7433c9d4d9f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ca2f4ede-eb2d-4b85-8906-d044bce3464a'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de la defensa oral? Marcá todas las correctas.$pea0$, $pea0$La Tasa de Graduación incluye también el diploma, el analítico con legalización y la opción de envío del título al CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b1987d4a-baa3-4ade-8a1e-372476990ae6'::uuid, 'formulario', $pea0$Completá cómo regulariza Seminario Final.$pea0$, $pea0$Las entregas van por Canvas y el Profesor Director tiene hasta 10 días corridos para corregir.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Entregas parciales obligatorias"},{"id":"c2","tipo":"texto","etiqueta":"De las 3 primeras, cuántas tiene que aprobar como mínimo"},{"id":"c3","tipo":"texto","etiqueta":"Porcentaje mínimo para aprobar una entrega"},{"id":"c4","tipo":"select","etiqueta":"Entrega que es obligatoria aprobar","opciones":["Entrega 4","Entrega 1","Ninguna"]}]}$pea0$::jsonb, $pea0${"c1":["4","cuatro"],"c2":["2","dos"],"c3":["50","50 %","50%"],"c4":["Entrega 4"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b1987d4a-baa3-4ade-8a1e-372476990ae6'::uuid and not public.pregunta_en_uso('b1987d4a-baa3-4ade-8a1e-372476990ae6'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5031eec2-8205-40b5-819b-441ac3219560'::uuid, 'clasificar', $pea0$Un estudiante tiene estas notas en las entregas de Seminario Final. ¿Regulariza?$pea0$, $pea0$Necesita 2 de las 3 primeras con 50 % o más y la Entrega 4 aprobada con 50 %.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Regulariza","No regulariza"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5031eec2-8205-40b5-819b-441ac3219560'::uuid and not public.pregunta_en_uso('5031eec2-8205-40b5-819b-441ac3219560'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5031eec2-8205-40b5-819b-441ac3219560'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('269d7f1d-15ec-4155-8630-75b5b674af7d'::uuid, $pea0$E1 60 %, E2 40 %, E3 55 %, E4 50 %$pea0$, false, 1, null, null::int, $pea0$Regulariza$pea0$),
  ('e80440f5-b228-400e-893c-099d3f4e772d'::uuid, $pea0$E1 70 %, E2 80 %, E3 90 %, E4 45 %$pea0$, false, 2, null, null::int, $pea0$No regulariza$pea0$),
  ('50cd257b-cdc8-4f29-8ee1-dc4eacc5cc4f'::uuid, $pea0$E1 30 %, E2 40 %, E3 80 %, E4 70 %$pea0$, false, 3, null, null::int, $pea0$No regulariza$pea0$),
  ('3d4100cc-8472-42e4-8d7c-8efe3922c12f'::uuid, $pea0$E1 50 %, E2 50 %, E3 20 %, E4 60 %$pea0$, false, 4, null, null::int, $pea0$Regulariza$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5031eec2-8205-40b5-819b-441ac3219560'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c42abc10-e813-47e5-827b-5a3e4c2ef6a1'::uuid, 'opcion_multiple', $pea0$Un estudiante eligió su Producto y Línea Temática en Canvas y ahora quiere cambiarla. ¿Puede?$pea0$, $pea0$El Módulo 0 de la materia prepara el TFG con 4 módulos de lectura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c42abc10-e813-47e5-827b-5a3e4c2ef6a1'::uuid and not public.pregunta_en_uso('c42abc10-e813-47e5-827b-5a3e4c2ef6a1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c42abc10-e813-47e5-827b-5a3e4c2ef6a1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3cc89cab-e5c4-437a-85a1-f0f7a7a54879'::uuid, $pea0$Sí, hasta la Entrega 2.$pea0$, false, 1, $pea0$Una vez elegida no se cambia.$pea0$, null::int, null),
  ('316cec78-b075-4e46-81b9-ec8380ef9ac2'::uuid, $pea0$No: una vez elegida, no la puede cambiar.$pea0$, true, 2, $pea0$Así lo establece el cursado de Seminario Final.$pea0$, null::int, null),
  ('66b8a40b-4bb3-4807-8c1c-8de413e7cbee'::uuid, $pea0$Sí, con un ticket a TFG.$pea0$, false, 3, $pea0$No corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c42abc10-e813-47e5-827b-5a3e4c2ef6a1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1e705812-01ab-4458-8b79-76ab61e32d68'::uuid, 'formulario', $pea0$Completá los tiempos de la CAE.$pea0$, $pea0$Estados: Pendiente de revisión, Pendiente de reentrega o Aprobado. Se ven en el botón CAE del Portal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Duración máxima (días corridos)"},{"id":"c2","tipo":"texto","etiqueta":"La primera devolución llega dentro de los primeros (días)"},{"id":"c3","tipo":"select","etiqueta":"Cuándo empieza","opciones":["Cuando Seminario Final queda Regular","Cuando aprueba el EFIP II","Cuando paga la tasa"]}]}$pea0$::jsonb, $pea0${"c1":["60","sesenta"],"c2":["15","quince"],"c3":["Cuando Seminario Final queda Regular"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1e705812-01ab-4458-8b79-76ab61e32d68'::uuid and not public.pregunta_en_uso('1e705812-01ab-4458-8b79-76ab61e32d68'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6f0917ac-c202-42a2-826f-1e7ad9b7deea'::uuid, 'clasificar', $pea0$¿Qué puede resolver la CAE sobre un TFG?$pea0$, $pea0$La nota final pondera Seminario Final + CAE (60 %) y Defensa Oral (40 %).$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6f0917ac-c202-42a2-826f-1e7ad9b7deea'::uuid and not public.pregunta_en_uso('6f0917ac-c202-42a2-826f-1e7ad9b7deea'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6f0917ac-c202-42a2-826f-1e7ad9b7deea'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5ace1789-4be2-4a8a-881b-330a62b29c31'::uuid, $pea0$Habilitar la defensa$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('40eb9b9e-7b58-4acc-88b8-6a3caaecf5d9'::uuid, $pea0$Pedir ajustes con un plazo y un acta rúbrica$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('5345adda-b863-498b-8da7-1d0b170ab084'::uuid, $pea0$No aprobarlo$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('3764744f-e895-4933-8256-b83cf62c7549'::uuid, $pea0$Poner la nota final de la carrera$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6f0917ac-c202-42a2-826f-1e7ad9b7deea'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('40eb3427-e701-468b-8d5a-97e46eb13aa4'::uuid, 'opcion_multiple', $pea0$La CAE figura aprobada pero el visado todavía está pendiente. ¿Qué le decís?$pea0$, $pea0$Las demoras o problemas con el botón CAE van como "Estado de Evaluación CAE", con captura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '40eb3427-e701-468b-8d5a-97e46eb13aa4'::uuid and not public.pregunta_en_uso('40eb3427-e701-468b-8d5a-97e46eb13aa4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '40eb3427-e701-468b-8d5a-97e46eb13aa4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8179bd78-46c8-4c00-83bf-18a90d7c766d'::uuid, $pea0$Que espere al visado para pedir la defensa.$pea0$, false, 1, $pea0$Puede pedirla igual.$pea0$, null::int, null),
  ('f7fb99d7-5c28-427d-81ac-2d91a95fe82e'::uuid, $pea0$Que pida igual la Defensa Oral: TFG hace las validaciones internas.$pea0$, true, 2, $pea0$Así está indicado.$pea0$, null::int, null),
  ('b81a2fc3-c6a1-4770-88de-c84a7f38523a'::uuid, $pea0$Que derive un reclamo de visado.$pea0$, false, 3, $pea0$No hace falta.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('40eb3427-e701-468b-8d5a-97e46eb13aa4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8e42eec4-fba1-421c-8f19-6767df141f82'::uuid, 'ordenar', $pea0$Ordená el camino desde la habilitación hasta la nota de la defensa.$pea0$, $pea0$La mesa se coordina en hasta 10 días hábiles y la nota puede demorar hasta 5 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8e42eec4-fba1-421c-8f19-6767df141f82'::uuid and not public.pregunta_en_uso('8e42eec4-fba1-421c-8f19-6767df141f82'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8e42eec4-fba1-421c-8f19-6767df141f82'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e649ae29-a403-4c67-8c72-e9764edb1d3f'::uuid, $pea0$La CAE habilita la defensa$pea0$, false, 1, null, 1::int, null),
  ('b784bc42-6b8c-4e8d-807e-1a4b3edd9bba'::uuid, $pea0$Paga la Tasa de Graduación y arranca el visado$pea0$, false, 2, null, 2::int, null),
  ('8b362e97-a000-445e-8ae3-38d54f967f2f'::uuid, $pea0$Completa el formulario con el link al TFG final y envía la solicitud$pea0$, false, 3, null, 3::int, null),
  ('48d132ff-d87e-4dff-8772-f3ee4a69f616'::uuid, $pea0$TFG coordina la mesa$pea0$, false, 4, null, 4::int, null),
  ('83b8737e-d9b9-4243-8215-afc7af374771'::uuid, $pea0$Rinde la Defensa Oral presencial en el Campus$pea0$, false, 5, null, 5::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8e42eec4-fba1-421c-8f19-6767df141f82'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('210fb313-b9c5-4656-84f8-dfa3e9811cc2'::uuid, 'formulario', $pea0$La nota de la defensa no aparece. Completá.$pea0$, $pea0$La defensa tiene una presentación oral y una ronda de preguntas ante un tribunal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días hábiles que puede demorar"},{"id":"c2","tipo":"select","etiqueta":"Después, área a la que derivás","opciones":["SGEA","Operación Títulos","SAI","Correo"]},{"id":"c3","tipo":"select","etiqueta":"Tipificación","opciones":["Carga de nota defensa oral","Estado de Evaluación CAE","Corrección Seminario final"]}]}$pea0$::jsonb, $pea0${"c1":["5","cinco"],"c2":["SGEA"],"c3":["Carga de nota defensa oral"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '210fb313-b9c5-4656-84f8-dfa3e9811cc2'::uuid and not public.pregunta_en_uso('210fb313-b9c5-4656-84f8-dfa3e9811cc2'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1539670d-770e-4c2b-8496-261b667549c0'::uuid, 'opcion_multiple', $pea0$¿Qué necesita para pedir la Defensa Oral en ED o EDH? Marcá todas las correctas.$pea0$, $pea0$Pide la mesa dentro de los 30 días corridos de la habilitación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1539670d-770e-4c2b-8496-261b667549c0'::uuid and not public.pregunta_en_uso('1539670d-770e-4c2b-8496-261b667549c0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1539670d-770e-4c2b-8496-261b667549c0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2a351e3b-f7f4-441a-8765-b7ca852e6717'::uuid, $pea0$La habilitación de la CAE.$pea0$, true, 1, null, null::int, null),
  ('822651bd-431f-4229-8abc-06a0faedd1bf'::uuid, $pea0$El visado académico del analítico.$pea0$, true, 2, null, null::int, null),
  ('b855c8e0-6f6d-4c15-84ec-94c9d5dde50a'::uuid, $pea0$El EFIP II aprobado, salvo en Licenciatura en Educación.$pea0$, true, 3, null, null::int, null),
  ('699ea20d-53dc-45dd-893a-c1fef2fa4d69'::uuid, $pea0$Una nueva matrícula de Seminario Final.$pea0$, false, 4, $pea0$Solo paga la matrícula del semestre.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1539670d-770e-4c2b-8496-261b667549c0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3fd49b68-d330-4b06-8aa6-2e1434d177e5'::uuid, 'clasificar', $pea0$¿Quién puede rendir la defensa de forma virtual?$pea0$, $pea0$Todas las defensas son presenciales en el Campus, salvo esas dos excepciones.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Virtual","Presencial"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3fd49b68-d330-4b06-8aa6-2e1434d177e5'::uuid and not public.pregunta_en_uso('3fd49b68-d330-4b06-8aa6-2e1434d177e5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3fd49b68-d330-4b06-8aa6-2e1434d177e5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e7c98a96-6cdc-48e0-86e0-105db49941ec'::uuid, $pea0$Una persona privada de la libertad, con documentación$pea0$, false, 1, null, null::int, $pea0$Virtual$pea0$),
  ('c71eb9e1-0130-4bd3-8c85-d6214e13f0b9'::uuid, $pea0$Un residente en el exterior, con documentación$pea0$, false, 2, null, null::int, $pea0$Virtual$pea0$),
  ('8e9b038b-027e-40e5-8f4e-364df9833f08'::uuid, $pea0$Un estudiante de EDH que vive lejos del Campus$pea0$, false, 3, null, null::int, $pea0$Presencial$pea0$),
  ('54eb3c08-810f-41e3-82eb-e98072e8341c'::uuid, $pea0$Un estudiante que prefiere no viajar$pea0$, false, 4, null, null::int, $pea0$Presencial$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3fd49b68-d330-4b06-8aa6-2e1434d177e5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1accaeea-6d90-4286-881e-080c4785d8f8'::uuid, 'opcion_multiple', $pea0$Mientras Seminario Final está "Cursando", un estudiante no está de acuerdo con la nota de una entrega. ¿Adónde va?$pea0$, $pea0$Lleva DNI, legajo y captura de Canvas o del Portal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1accaeea-6d90-4286-881e-080c4785d8f8'::uuid and not public.pregunta_en_uso('1accaeea-6d90-4286-881e-080c4785d8f8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1accaeea-6d90-4286-881e-080c4785d8f8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cd7279f6-d668-435a-87a0-2eb623a98fe1'::uuid, $pea0$A SGEA como "Carga de nota TP con corrección docente".$pea0$, false, 1, $pea0$Seminario Final tiene su propia derivación.$pea0$, null::int, null),
  ('562547bc-5338-4c39-8387-06b2efebf4be'::uuid, $pea0$A "Trabajo Final de Grado - TFG" como "Corrección Seminario final", con captura.$pea0$, true, 2, $pea0$Es la derivación mientras la materia está cursando.$pea0$, null::int, null),
  ('214bf3cf-263a-459a-8580-d27e0cfc68ec'::uuid, $pea0$A Operativo SOA.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1accaeea-6d90-4286-881e-080c4785d8f8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f74b272d-630e-404d-895d-393d02fc2858'::uuid, 'clasificar', $pea0$Extensión de regularidad de Seminario Final: ¿aplica o no?$pea0$, $pea0$Requiere la aprobación previa del Director de Carrera y el plazo autorizado. Va a Operativo SOA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Aplica","No aplica"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f74b272d-630e-404d-895d-393d02fc2858'::uuid and not public.pregunta_en_uso('f74b272d-630e-404d-895d-393d02fc2858'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f74b272d-630e-404d-895d-393d02fc2858'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ebf60170-9cbd-49b5-8bd2-c027acd6c1f0'::uuid, $pea0$Pidió la Defensa Oral y la regularidad vence antes de la fecha$pea0$, false, 1, null, null::int, $pea0$Aplica$pea0$),
  ('f9d3ee92-0552-4b69-8756-be668ac7386a'::uuid, $pea0$Está en evaluación de CAE con evidencia de que sigue en curso$pea0$, false, 2, null, null::int, $pea0$Aplica$pea0$),
  ('90842061-ccfd-4138-8ab2-34557e9355a7'::uuid, $pea0$Quiere rendir el EFIP II$pea0$, false, 3, null, null::int, $pea0$No aplica$pea0$),
  ('536f8b4d-d59f-44a1-8661-d66a29029b75'::uuid, $pea0$Quiere seguir usando Canvas$pea0$, false, 4, null, null::int, $pea0$No aplica$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f74b272d-630e-404d-895d-393d02fc2858'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6887ad41-08f9-4c0a-83ab-75ecf3628c2f'::uuid, 'formulario', $pea0$Completá la nota final de un TFG.$pea0$, $pea0$8 × 0,6 + 6 × 0,4 = 4,8 + 2,4 = 7,2. Las dos instancias deben estar aprobadas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Seminario Final + CAE: 8 (60 %). Defensa Oral: 6 (40 %). Nota final"},{"id":"c2","tipo":"select","etiqueta":"Escala de la nota","opciones":["De 4 a 10","De 1 a 10","De 0 a 100"]}]}$pea0$::jsonb, $pea0${"c1":["7,2","7.2"],"c2":["De 4 a 10"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6887ad41-08f9-4c0a-83ab-75ecf3628c2f'::uuid and not public.pregunta_en_uso('6887ad41-08f9-4c0a-83ab-75ecf3628c2f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8e9e5c4a-ee7e-4544-87ec-513b45dd39eb'::uuid, 'opcion_multiple', $pea0$En pregrado, ¿cuál es la evaluación integral para egresar?$pea0$, $pea0$En grado, la evaluación integral es el TFG con defensa oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8e9e5c4a-ee7e-4544-87ec-513b45dd39eb'::uuid and not public.pregunta_en_uso('8e9e5c4a-ee7e-4544-87ec-513b45dd39eb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8e9e5c4a-ee7e-4544-87ec-513b45dd39eb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('484c97d2-c2c2-4edf-8153-d3a783a74738'::uuid, $pea0$El TFG con defensa oral.$pea0$, false, 1, $pea0$Eso es en grado.$pea0$, null::int, null),
  ('a69e78af-e8ed-48dc-8b62-8a27ae184eed'::uuid, $pea0$La materia Integración Profesional - Estudio del Caso.$pea0$, true, 2, $pea0$Es la evaluación integral de pregrado.$pea0$, null::int, null),
  ('3bd0d7e8-4a22-489f-80a4-ed65c48f77ed'::uuid, $pea0$El EFIP II.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8e9e5c4a-ee7e-4544-87ec-513b45dd39eb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c438545f-1254-4caf-8b2b-3f7aa7e01458'::uuid, 'verdadero_falso', $pea0$El TFG puede hacerse en grupo si el tutor lo aprueba.$pea0$, $pea0$El TFG es individual.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c438545f-1254-4caf-8b2b-3f7aa7e01458'::uuid and not public.pregunta_en_uso('c438545f-1254-4caf-8b2b-3f7aa7e01458'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c438545f-1254-4caf-8b2b-3f7aa7e01458'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e29d616c-f0b9-4db1-88b2-cbc9aef404ac'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('2f412707-a386-4fab-84fd-695e809a4fcf'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c438545f-1254-4caf-8b2b-3f7aa7e01458'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0cfd20ec-f17b-4392-8178-847fa3394e6f'::uuid, 'opcion_multiple', $pea0$Un TFG con citas sin normas APA. ¿Cómo se considera?$pea0$, $pea0$Las citas van siempre con normas APA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0cfd20ec-f17b-4392-8178-847fa3394e6f'::uuid and not public.pregunta_en_uso('0cfd20ec-f17b-4392-8178-847fa3394e6f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0cfd20ec-f17b-4392-8178-847fa3394e6f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('feb65744-f700-41c4-8454-19c89eae5677'::uuid, $pea0$Un error de formato que se corrige en la entrega siguiente.$pea0$, false, 1, $pea0$No es solo formato.$pea0$, null::int, null),
  ('7c7531ef-fae1-430a-8217-74d1c953e09f'::uuid, $pea0$Una falta por plagio.$pea0$, true, 2, $pea0$Omitir las citas APA es plagio.$pea0$, null::int, null),
  ('a91f5a71-d581-4031-8fa8-0468a5f47a96'::uuid, $pea0$No tiene consecuencias si el contenido es bueno.$pea0$, false, 3, $pea0$Sí las tiene.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0cfd20ec-f17b-4392-8178-847fa3394e6f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e933fbbd-30ab-4b7b-842f-4cd7819f0481'::uuid, 'opcion_multiple', $pea0$¿Qué constata el visado que arranca al pagar la Tasa de Graduación? Marcá todas las correctas.$pea0$, $pea0$El visado puede tardar hasta 10 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e933fbbd-30ab-4b7b-842f-4cd7819f0481'::uuid and not public.pregunta_en_uso('e933fbbd-30ab-4b7b-842f-4cd7819f0481'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e933fbbd-30ab-4b7b-842f-4cd7819f0481'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d422d182-fe08-45e2-8d4f-7b5c93351702'::uuid, $pea0$Que no adeuda materias.$pea0$, true, 1, null, null::int, null),
  ('aeb9528a-0490-44fd-8087-aca906770871'::uuid, $pea0$Que la documentación y la situación administrativa están al día.$pea0$, true, 2, null, null::int, null),
  ('c9ffbabf-53ab-4eec-87a0-ef672bc09531'::uuid, $pea0$Que biblioteca y la CAE están al día.$pea0$, true, 3, null, null::int, null),
  ('0ae133f3-3a43-45db-8cd3-34c3fef204fe'::uuid, $pea0$Que asistió a la colación.$pea0$, false, 4, $pea0$La colación es posterior.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e933fbbd-30ab-4b7b-842f-4cd7819f0481'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('527c3cae-040f-429b-8131-825e37ccf655'::uuid, 'opcion_multiple', $pea0$¿Qué incluye la Tasa de Graduación?$pea0$, $pea0$La matrícula del semestre tiene que estar paga al iniciar el visado y al rendir.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '527c3cae-040f-429b-8131-825e37ccf655'::uuid and not public.pregunta_en_uso('527c3cae-040f-429b-8131-825e37ccf655'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '527c3cae-040f-429b-8131-825e37ccf655'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('95f4340f-6770-4244-8a8c-c15e748da253'::uuid, $pea0$Solo la defensa oral.$pea0$, false, 1, $pea0$Incluye más.$pea0$, null::int, null),
  ('48242a6b-3c5a-48d1-8def-cb85a4aee7b5'::uuid, $pea0$El diploma, el analítico con legalización, la opción de envío del título al CAU y la invitación a la colación.$pea0$, true, 2, $pea0$Por eso se paga una sola vez.$pea0$, null::int, null),
  ('20231b42-2a2d-4edd-869a-4d49f40c0d38'::uuid, $pea0$La matrícula del semestre.$pea0$, false, 3, $pea0$La matrícula se paga aparte.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('527c3cae-040f-429b-8131-825e37ccf655'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('bcf0bc9d-8556-4e5c-8be8-b750ce9ca9d0'::uuid, 'verdadero_falso', $pea0$Si la nota final del TFG es menor a 4, alcanza con repetir la defensa.$pea0$, $pea0$Recursa Seminario Final con un nuevo TFG.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'bcf0bc9d-8556-4e5c-8be8-b750ce9ca9d0'::uuid and not public.pregunta_en_uso('bcf0bc9d-8556-4e5c-8be8-b750ce9ca9d0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'bcf0bc9d-8556-4e5c-8be8-b750ce9ca9d0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a02be949-cffa-41db-81fd-a89147d01be1'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('fbd9e76e-8791-463c-8500-f483b39435a5'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('bcf0bc9d-8556-4e5c-8be8-b750ce9ca9d0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('83b226f6-71b8-4f61-8853-303aa4af4664'::uuid, 'opcion_multiple', $pea0$¿Cuántos días tiene el Profesor Director para corregir una entrega de Seminario Final?$pea0$, $pea0$Seminario Final dura un cuatrimestre en todas las modalidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83b226f6-71b8-4f61-8853-303aa4af4664'::uuid and not public.pregunta_en_uso('83b226f6-71b8-4f61-8853-303aa4af4664'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '83b226f6-71b8-4f61-8853-303aa4af4664'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c722f8cc-8508-4431-8df9-ffb25df815f2'::uuid, $pea0$48 horas hábiles.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('38f52ba4-bb17-42cc-874c-19ce31487954'::uuid, $pea0$Hasta 10 días corridos, con una grilla de evaluación.$pea0$, true, 2, $pea0$Corrige y publica la nota en ese plazo.$pea0$, null::int, null),
  ('297a83f1-213b-42bb-8b22-0cc2ac1b3b93'::uuid, $pea0$30 días corridos.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('83b226f6-71b8-4f61-8853-303aa4af4664'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8accfcd1-2a53-4142-8559-e18647c9b586'::uuid, 'opcion_multiple', $pea0$Un estudiante de Licenciatura en Educación (ciclo de complementación) en EDH pide la defensa sin el EFIP II. ¿Puede?$pea0$, $pea0$Necesita igual la habilitación de la CAE y el visado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8accfcd1-2a53-4142-8559-e18647c9b586'::uuid and not public.pregunta_en_uso('8accfcd1-2a53-4142-8559-e18647c9b586'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '8accfcd1-2a53-4142-8559-e18647c9b586'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b0a39ac1-8d44-472e-8671-80ebf53752b0'::uuid, $pea0$Sí, Licenciatura en Educación es la excepción.$pea0$, true, 1, $pea0$No le piden el EFIP II.$pea0$, null::int, null),
  ('0e0a756b-a418-4016-82c1-d6d527bd49b0'::uuid, $pea0$No, todos los de ED y EDH necesitan el EFIP II.$pea0$, false, 2, $pea0$Hay una excepción.$pea0$, null::int, null),
  ('bd9d2622-5631-4aa3-8db0-833e86c6ded3'::uuid, $pea0$Solo si rinde el EFIP I.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('8accfcd1-2a53-4142-8559-e18647c9b586'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a00421da-0da1-4739-882f-2f0494aa6cb0'::uuid, 'opcion_multiple', $pea0$¿Qué pasa si no aprueba el TFG dentro de los 18 meses desde que regularizó Seminario Final?$pea0$, $pea0$Las extensiones solo se gestionan en los casos previstos y con aprobación del Director de Carrera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a00421da-0da1-4739-882f-2f0494aa6cb0'::uuid and not public.pregunta_en_uso('a00421da-0da1-4739-882f-2f0494aa6cb0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a00421da-0da1-4739-882f-2f0494aa6cb0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('60970250-c85b-42a0-8dce-f0b302f20345'::uuid, $pea0$Se le extiende automáticamente.$pea0$, false, 1, $pea0$No es automático.$pea0$, null::int, null),
  ('ea151f69-8bfd-427e-853c-14c3e3660622'::uuid, $pea0$Queda Libre en Seminario Final y tiene que recursarla.$pea0$, true, 2, $pea0$Es el plazo máximo.$pea0$, null::int, null),
  ('80f6a969-e3a6-4441-800f-3b0466b152d1'::uuid, $pea0$Puede rendir un final libre.$pea0$, false, 3, $pea0$Seminario Final no se rinde libre.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a00421da-0da1-4739-882f-2f0494aa6cb0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a11aacbf-5a32-4839-8eaa-b1acf602ca17'::uuid, 'formulario', $pea0$Completá la derivación de una demora en la CAE.$pea0$, $pea0$El estado se consulta en el botón CAE del Portal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Tipificación","opciones":["Estado de Evaluación CAE","Corrección Seminario final","Estado de Títulos"]},{"id":"c2","tipo":"select","etiqueta":"Qué adjuntás","opciones":["Una captura","El DNI","Nada"]}]}$pea0$::jsonb, $pea0${"c1":["Estado de Evaluación CAE"],"c2":["Una captura"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a11aacbf-5a32-4839-8eaa-b1acf602ca17'::uuid and not public.pregunta_en_uso('a11aacbf-5a32-4839-8eaa-b1acf602ca17'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid, 'opcion_multiple', $pea0$Un egresado pregunta cuándo le llega el título. ¿Qué le decís?$pea0$, $pea0$El título está "en proceso": tarda unos 120 días; no se comprometen plazos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid, 'opcion_multiple', $pea0$Un certificado con firma digital le figura Finalizado al estudiante, pero dice que no le llegó. ¿Qué hacés?$pea0$, $pea0$Los trámites finalizados o no recibidos se reenvían desde la plataforma, sin derivar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e99988e3-067f-4ea8-8040-a5651279a878'::uuid, 'verdadero_falso', $pea0$Un documento con firma digital impreso conserva su validez como original.$pea0$, $pea0$Vale como original solo en formato digital.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e99988e3-067f-4ea8-8040-a5651279a878'::uuid and not public.pregunta_en_uso('e99988e3-067f-4ea8-8040-a5651279a878'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e99988e3-067f-4ea8-8040-a5651279a878'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('97ff0f45-bb90-4cc4-8c8b-b043e1e11eae'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d43b4a16-06aa-4724-80a2-090dc50aa8d1'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e99988e3-067f-4ea8-8040-a5651279a878'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid, 'opcion_multiple', $pea0$El check de visado no aparece en el legajo de un estudiante. ¿Qué hacés?$pea0$, $pea0$Si el visado no aparece, se esperan 72 horas y después se deriva a Operación Títulos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid, 'opcion_multiple', $pea0$Para enviar un título al CAU, ¿qué tiene que figurar?$pea0$, $pea0$Para el envío: SIDCer finalizado y SGU "Disponible para Retirar/Enviar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('328d4f82-4f8d-4d92-8d36-5108a2cbb046'::uuid, 'ordenar', $pea0$Ordená las etapas del título que muestra el Portal.$pea0$, $pea0$Validación tarda unos 75 días, legalización unos 40 y despacho unos 5. Desde la legalización lo sigue en SIDCer; si no coincide con el Portal, vale SIDCer.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1cc05a3e-7be9-461e-8760-062e46e68889'::uuid, 'clasificar', $pea0$¿Con qué visado se relaciona cada requisito?$pea0$, $pea0$A Operación Títulos ("Visado Analítico") solo van los reclamos del visado documental; los otros, a su área.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Documental","Administrativo","Biblioteca","Proceso CAE"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('13fb7ed7-533d-4f48-8e31-fbef17898a45'::uuid, 'formulario', $pea0$Un egresado pregunta por qué no arrancó su trámite de titulación. Completá.$pea0$, $pea0$No se pide por ticket: empieza automáticamente. El título y el analítico definitivo tardan unos 120 días.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días hábiles desde el egreso en que empieza solo"},{"id":"c2","tipo":"select","etiqueta":"Si pasó ese plazo y no se ve el inicio, área a la que derivás","opciones":["Operación Títulos","Correo","SGEA","Trámites"]},{"id":"c3","tipo":"select","etiqueta":"Tipificación","opciones":["Inicio de trámite de titulación","Estado de Títulos","Envío de Título"]}]}$pea0$::jsonb, $pea0${"c1":["15","quince"],"c2":["Operación Títulos"],"c3":["Inicio de trámite de titulación"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '13fb7ed7-533d-4f48-8e31-fbef17898a45'::uuid and not public.pregunta_en_uso('13fb7ed7-533d-4f48-8e31-fbef17898a45'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('eac4b632-6ff3-44ff-858a-5eaab2a4e4fb'::uuid, 'opcion_multiple', $pea0$Un estudiante pide el título intermedio. ¿Qué necesita? Marcá todas las correctas.$pea0$, $pea0$Además, la carrera tiene que tener título intermedio. Va a Operación Títulos como "Título Intermedio".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a110a717-1028-4498-8358-e5546ea7cc45'::uuid, 'clasificar', $pea0$En SIDCer, ¿qué le explicás de cada estado?$pea0$, $pea0$Para pedir el envío, en SGU el título tiene que figurar "Título Disponible para Retirar/Enviar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["La Universidad rectifica lo observado","Todavía no se pide el envío"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a110a717-1028-4498-8358-e5546ea7cc45'::uuid and not public.pregunta_en_uso('a110a717-1028-4498-8358-e5546ea7cc45'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a110a717-1028-4498-8358-e5546ea7cc45'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('62efa094-8263-4057-8d58-c71dee41ee45'::uuid, $pea0$"Rechazado"$pea0$, false, 1, null, null::int, $pea0$La Universidad rectifica lo observado$pea0$),
  ('1ae98efb-41bc-4d94-8d5a-9689625d6386'::uuid, $pea0$"Observado"$pea0$, false, 2, null, null::int, $pea0$La Universidad rectifica lo observado$pea0$),
  ('336d2b90-707d-4321-8a81-35486f768013'::uuid, $pea0$"Anulado"$pea0$, false, 3, null, null::int, $pea0$La Universidad rectifica lo observado$pea0$),
  ('231c3a8a-4004-4cfe-8fb5-36d69922de97'::uuid, $pea0$"Trámite Finalizado", pero en SGU no figura disponible$pea0$, false, 4, null, null::int, $pea0$Todavía no se pide el envío$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a110a717-1028-4498-8358-e5546ea7cc45'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('05ddcbe9-1aac-4d8f-830e-4fe4bebe089b'::uuid, 'formulario', $pea0$El título de un egresado figura disponible en SGU desde hace 4 días. Completá el pedido de envío.$pea0$, $pea0$Si se finalizó hace menos de 72 horas, espera el correo de finalización.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Correo","Operación Títulos","Trámites"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Envío de Título","Estado de Títulos","Duplicado/Reimpresión/Rectificación de Título"]},{"id":"c3","tipo":"select","etiqueta":"Qué datos van","opciones":["El legajo y el código del CAU asociado en SGU","Solo el DNI","La dirección de su casa"]}]}$pea0$::jsonb, $pea0${"c1":["Correo"],"c2":["Envío de Título"],"c3":["El legajo y el código del CAU asociado en SGU"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '05ddcbe9-1aac-4d8f-830e-4fe4bebe089b'::uuid and not public.pregunta_en_uso('05ddcbe9-1aac-4d8f-830e-4fe4bebe089b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ee03f952-6f47-404f-8f0e-55f938b975ac'::uuid, 'clasificar', $pea0$¿A qué área va cada pedido de un egresado?$pea0$, $pea0$El certificado de horas va a Trámites e indica si son horas cátedra o reloj.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Operación Títulos","Correo","Trámites"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ee03f952-6f47-404f-8f0e-55f938b975ac'::uuid and not public.pregunta_en_uso('ee03f952-6f47-404f-8f0e-55f938b975ac'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ee03f952-6f47-404f-8f0e-55f938b975ac'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9ee5bc4b-d20d-4526-8d57-bb34c67ed05b'::uuid, $pea0$Pasaron 15 días hábiles del egreso y no arrancó la titulación$pea0$, false, 1, null, null::int, $pea0$Operación Títulos$pea0$),
  ('70a03e98-c915-4ce5-8894-83230db81c97'::uuid, $pea0$"Error al recuperar datos de BPM" en el estado del título$pea0$, false, 2, null, null::int, $pea0$Operación Títulos$pea0$),
  ('638430be-ac86-47a0-8eb4-b4dc299cba22'::uuid, $pea0$El título está disponible y quiere recibirlo en su CAU$pea0$, false, 3, null, null::int, $pea0$Correo$pea0$),
  ('ff986fef-d931-4bfe-8f40-bf192d10def5'::uuid, $pea0$Certificado de horas cátedra$pea0$, false, 4, null, null::int, $pea0$Trámites$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ee03f952-6f47-404f-8f0e-55f938b975ac'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3b347b1b-d981-43e4-8fbd-6ff4df8d4c70'::uuid, 'formulario', $pea0$Un egresado perdió su título. Completá.$pea0$, $pea0$Antes, que verifique el arancel vigente. Se indica si es el título, el analítico o ambos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Operación Títulos","Correo","SGEA"]},{"id":"c2","tipo":"select","etiqueta":"Qué presenta si fue extravío o robo","opciones":["Denuncia policial","Nada","Un certificado médico"]},{"id":"c3","tipo":"select","etiqueta":"Además","opciones":["Nota a la Rectora, DNI y la tasa","Solo el DNI","Un formulario de La Nube"]}]}$pea0$::jsonb, $pea0${"c1":["Operación Títulos"],"c2":["Denuncia policial"],"c3":["Nota a la Rectora, DNI y la tasa"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3b347b1b-d981-43e4-8fbd-6ff4df8d4c70'::uuid and not public.pregunta_en_uso('3b347b1b-d981-43e4-8fbd-6ff4df8d4c70'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b308dfc6-2d3c-447e-8c09-254402fe93b1'::uuid, 'opcion_multiple', $pea0$¿Quién puede retirar un título en Sede Campus, Córdoba? Marcá todas las correctas.$pea0$, $pea0$Desde otros CAU puede retirarlo en Córdoba o pedir el envío al CAU de su legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b308dfc6-2d3c-447e-8c09-254402fe93b1'::uuid and not public.pregunta_en_uso('b308dfc6-2d3c-447e-8c09-254402fe93b1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b308dfc6-2d3c-447e-8c09-254402fe93b1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7e936a34-2238-4a5a-8a67-818a6093037a'::uuid, $pea0$El egresado, con turno.$pea0$, true, 1, null, null::int, null),
  ('4327faf3-4cc9-4d6c-884d-5c0230b28dbe'::uuid, $pea0$Un tercero autorizado, con el DNI de los dos.$pea0$, true, 2, null, null::int, null),
  ('22fe98be-b66b-4470-844b-a85209aa59ff'::uuid, $pea0$La autorización del tercero certificada ante juez de paz o policía.$pea0$, true, 3, null, null::int, null),
  ('33f2b45b-08f9-4993-82db-25a734eadc6d'::uuid, $pea0$Cualquier familiar sin autorización.$pea0$, false, 4, $pea0$Necesita la autorización certificada.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b308dfc6-2d3c-447e-8c09-254402fe93b1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1cd53622-a079-4080-86f9-b8497d91b490'::uuid, 'formulario', $pea0$Completá los datos del título intermedio.$pea0$, $pea0$La gestión del título tarda unos 120 días.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Semestres que tiene que tener aprobados","opciones":["Del 1.° al 6.°","Del 1.° al 4.°","Todos"]},{"id":"c2","tipo":"select","etiqueta":"Área a la que va","opciones":["Operación Títulos","Trámites","Secretaría Académica"]},{"id":"c3","tipo":"texto","etiqueta":"Días hábiles que tarda el visado"}]}$pea0$::jsonb, $pea0${"c1":["Del 1.° al 6.°"],"c2":["Operación Títulos"],"c3":["7","siete"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1cd53622-a079-4080-86f9-b8497d91b490'::uuid and not public.pregunta_en_uso('1cd53622-a079-4080-86f9-b8497d91b490'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a397bd30-4a83-4502-81d7-9f020fc2a4a8'::uuid, 'opcion_multiple', $pea0$Pagó la tasa de Titulación Intermedia hace 4 meses y el arancel aumentó. ¿Qué tiene que hacer?$pea0$, $pea0$Pasados los 3 meses, si el arancel cambió, paga la diferencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a397bd30-4a83-4502-81d7-9f020fc2a4a8'::uuid and not public.pregunta_en_uso('a397bd30-4a83-4502-81d7-9f020fc2a4a8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a397bd30-4a83-4502-81d7-9f020fc2a4a8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0dd6d7e5-16ab-4c13-8368-88879b2623ef'::uuid, $pea0$Nada, el pago vale para siempre.$pea0$, false, 1, $pea0$Vale 3 meses.$pea0$, null::int, null),
  ('61cc85f8-85b7-4415-8129-812731c47753'::uuid, $pea0$Pagar la diferencia para seguir con la gestión.$pea0$, true, 2, $pea0$El pago de la tasa vale 3 meses.$pea0$, null::int, null),
  ('7e1abe25-7f2a-46fc-8972-ee09586e62c9'::uuid, $pea0$Pedir un reintegro y volver a pagar.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a397bd30-4a83-4502-81d7-9f020fc2a4a8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('972fd61e-3cb9-4eee-8f49-e3d8214e1b4a'::uuid, 'opcion_multiple', $pea0$Antes de derivar un título intermedio, ¿qué validás? Marcá todas las correctas.$pea0$, $pea0$Va a Operación Títulos como "Título Intermedio", con DNI y legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '972fd61e-3cb9-4eee-8f49-e3d8214e1b4a'::uuid and not public.pregunta_en_uso('972fd61e-3cb9-4eee-8f49-e3d8214e1b4a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '972fd61e-3cb9-4eee-8f49-e3d8214e1b4a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('36544961-80a7-42c1-8dee-5b08a2c90105'::uuid, $pea0$Que la carrera tenga título intermedio en el listado vigente.$pea0$, true, 1, null, null::int, null),
  ('5c2e18b0-d28c-4b45-8fe2-a5a51b4a2b1b'::uuid, $pea0$Los requisitos académicos.$pea0$, true, 2, null, null::int, null),
  ('29721f7a-7605-4fc6-89a1-e795179f6a72'::uuid, $pea0$El pago de la tasa y el legajo completo.$pea0$, true, 3, null, null::int, null),
  ('8318ebb4-3302-4c96-82ec-d35ab3080ec7'::uuid, $pea0$Que tenga el check de validación académica.$pea0$, false, 4, $pea0$No está entre los requisitos del título intermedio.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('972fd61e-3cb9-4eee-8f49-e3d8214e1b4a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c8d9f1ec-8150-447c-8e2b-b203ef1669a8'::uuid, 'opcion_multiple', $pea0$El Portal muestra "Tu legajo está incompleto" a un egresado. ¿Cómo manda lo que falta?$pea0$, $pea0$Un egresado con el título frenado por documentación también puede enviarla por Consulta Alumnos o el chat.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c8d9f1ec-8150-447c-8e2b-b203ef1669a8'::uuid and not public.pregunta_en_uso('c8d9f1ec-8150-447c-8e2b-b203ef1669a8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c8d9f1ec-8150-447c-8e2b-b203ef1669a8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6c5a84f5-a643-4baf-83bc-daa19e991913'::uuid, $pea0$Por Digital Admin.$pea0$, false, 1, $pea0$En este caso no.$pea0$, null::int, null),
  ('ef4ade8a-d837-4f83-87bf-a5147cdab406'::uuid, $pea0$Por HubSpot a Operación Títulos, como "Digitalización de documentación para proceso de titulación".$pea0$, true, 2, $pea0$Así se completa en el proceso de titulación.$pea0$, null::int, null),
  ('a6455f3e-5dcf-4656-8a2c-6d596a8544dc'::uuid, $pea0$Por correo a la Rectora.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c8d9f1ec-8150-447c-8e2b-b203ef1669a8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0db5acf2-69d0-4a58-8d8b-ae003ef23608'::uuid, 'formulario', $pea0$Completá los requisitos del check de validación académica (ED y EDH).$pea0$, $pea0$Si pasado ese plazo no tiene el check, va a Operación Títulos como "Carga de validación académica" (7 días hábiles).$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Seminario Final en condición","opciones":["Regular","Aprobado","Cursando"]},{"id":"c2","tipo":"select","etiqueta":"Única materia que puede adeudar","opciones":["EFIP II","EFIP I","Práctica Profesional"]},{"id":"c3","tipo":"texto","etiqueta":"Horas a esperar después de aprobar la última materia"}]}$pea0$::jsonb, $pea0${"c1":["Regular"],"c2":["EFIP II"],"c3":["72","setenta y dos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0db5acf2-69d0-4a58-8d8b-ae003ef23608'::uuid and not public.pregunta_en_uso('0db5acf2-69d0-4a58-8d8b-ae003ef23608'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9cd3dc00-777e-46d7-8835-60e850295a28'::uuid, 'opcion_multiple', $pea0$¿Para qué sirve el check de validación académica? Marcá todas las correctas.$pea0$, $pea0$Necesita todas las materias aprobadas, el Seminario Final Regular, las electivas y adeudar solo el EFIP II.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9cd3dc00-777e-46d7-8835-60e850295a28'::uuid and not public.pregunta_en_uso('9cd3dc00-777e-46d7-8835-60e850295a28'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9cd3dc00-777e-46d7-8835-60e850295a28'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('53d056f7-e95c-4d20-8283-996753d46570'::uuid, $pea0$Para inscribirse al EFIP II.$pea0$, true, 1, null, null::int, null),
  ('38ee22fd-eb3b-4717-8ba8-d784115f1fe1'::uuid, $pea0$Para acceder al 50 % de beneficio de persistencia en la matrícula.$pea0$, true, 2, null, null::int, null),
  ('643e2848-3494-4ad0-80e7-52ee9f33a45a'::uuid, $pea0$Para pedir el título intermedio.$pea0$, false, 3, $pea0$No es un requisito del título intermedio.$pea0$, null::int, null),
  ('091c2b97-e3d4-456b-8cc0-f13bffec7709'::uuid, $pea0$Para cursar Seminario Final.$pea0$, false, 4, $pea0$Lo que pide Seminario Final es el EFIP I.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9cd3dc00-777e-46d7-8835-60e850295a28'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('27a30a28-a4ec-47a6-888c-ffa66ae2933a'::uuid, 'opcion_multiple', $pea0$Un estudiante cursó con Beca CAU Social 100 % y le aparece la tasa de graduación. ¿Qué hacés?$pea0$, $pea0$Lo mismo si participó de "Presente 21" o "La Universidad es Posible".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '27a30a28-a4ec-47a6-888c-ffa66ae2933a'::uuid and not public.pregunta_en_uso('27a30a28-a4ec-47a6-888c-ffa66ae2933a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '27a30a28-a4ec-47a6-888c-ffa66ae2933a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('40d67aef-f4ee-4a6e-8c57-3458bdcb23e0'::uuid, $pea0$Le decís que la pague.$pea0$, false, 1, $pea0$En su caso no la paga.$pea0$, null::int, null),
  ('e4d2aca1-ae3d-440f-8ff2-d072e384c7bd'::uuid, $pea0$Derivás a SOPER como "NC Excepcional" para que se facture bien.$pea0$, true, 2, $pea0$No paga la tasa de graduación.$pea0$, null::int, null),
  ('48bf4369-2fb5-4a39-8ab3-5676bca774c9'::uuid, $pea0$La anulás desde la botonera.$pea0$, false, 3, $pea0$Se gestiona con SOPER.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('27a30a28-a4ec-47a6-888c-ffa66ae2933a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9655576a-3f75-4bc3-8b11-0e33ec7af189'::uuid, 'verdadero_falso', $pea0$Una vez que el visado analítico figura "Completado", vence a los 6 meses.$pea0$, $pea0$El visado no vence: una vez completado, no pierde validez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9655576a-3f75-4bc3-8b11-0e33ec7af189'::uuid and not public.pregunta_en_uso('9655576a-3f75-4bc3-8b11-0e33ec7af189'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9655576a-3f75-4bc3-8b11-0e33ec7af189'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('59d7c865-b6c3-4945-8dd2-9d23250b1e4e'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('a0378e4d-2448-41c0-8ba3-3a08071fec31'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9655576a-3f75-4bc3-8b11-0e33ec7af189'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('292e09ba-2bec-4857-8840-d06c0893504a'::uuid, 'opcion_multiple', $pea0$Un estudiante con doble titulación pide el visado del analítico. ¿Qué tipificación usás?$pea0$, $pea0$Si egresó por articulación o doble titulación, el título empieza al terminar el reconocimiento de estudios.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '292e09ba-2bec-4857-8840-d06c0893504a'::uuid and not public.pregunta_en_uso('292e09ba-2bec-4857-8840-d06c0893504a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '292e09ba-2bec-4857-8840-d06c0893504a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('35b1ced7-ae54-4ccc-8d6f-b2de5b59e75d'::uuid, $pea0$Visado Analítico.$pea0$, false, 1, $pea0$La doble titulación tiene su propio visado.$pea0$, null::int, null),
  ('355c10c3-f0b1-43a5-86ae-80e908102017'::uuid, $pea0$Visado de Analítico Doble Titulación, a Operación Títulos.$pea0$, true, 2, $pea0$Es la tipificación específica.$pea0$, null::int, null),
  ('e96eed24-dfa6-46ee-8209-5b3a496985c8'::uuid, $pea0$Título Intermedio.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('292e09ba-2bec-4857-8840-d06c0893504a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1ccb7a8c-66fa-4cbe-867f-b2cfbea50125'::uuid, 'opcion_multiple', $pea0$Un egresado pregunta cuánto falta para su título. ¿Qué le respondés?$pea0$, $pea0$El título y el analítico definitivo tardan unos 120 días.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1ccb7a8c-66fa-4cbe-867f-b2cfbea50125'::uuid and not public.pregunta_en_uso('1ccb7a8c-66fa-4cbe-867f-b2cfbea50125'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1ccb7a8c-66fa-4cbe-867f-b2cfbea50125'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c8470502-14ae-458d-835b-9bf658b9144d'::uuid, $pea0$Una fecha exacta según tu experiencia.$pea0$, false, 1, $pea0$No se comprometen plazos.$pea0$, null::int, null),
  ('1c7820fb-a30c-42c7-857e-8857ab7dfc18'::uuid, $pea0$Que está en proceso, sin comprometer plazos; si ya miró SIDCer y pregunta por un estado, se lo explicás.$pea0$, true, 2, $pea0$Es la respuesta indicada.$pea0$, null::int, null),
  ('b71019cd-b82f-4bae-807f-f81f3b753295'::uuid, $pea0$Que llame a la Rectora.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1ccb7a8c-66fa-4cbe-867f-b2cfbea50125'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e0ad88a9-5b94-4ba4-8077-a91a7b59fcce'::uuid, 'formulario', $pea0$Un documento con firma digital. Completá.$pea0$, $pea0$Quien lo recibe verifica la firma en el sitio de validación de la Universidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Cuántas veces puede compartirlo","opciones":["Todas las que quiera, por medios digitales","Una sola vez","Tres veces"]},{"id":"c2","tipo":"select","etiqueta":"Si lo imprime","opciones":["Pierde su validez como original","Gana validez","No cambia nada"]}]}$pea0$::jsonb, $pea0${"c1":["Todas las que quiera, por medios digitales"],"c2":["Pierde su validez como original"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e0ad88a9-5b94-4ba4-8077-a91a7b59fcce'::uuid and not public.pregunta_en_uso('e0ad88a9-5b94-4ba4-8077-a91a7b59fcce'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ab205342-663b-4d6e-8bb0-c06651b8c00a'::uuid, 'opcion_multiple', $pea0$No le llegó a un estudiante su certificado de alumno regular digital y el trámite figura Finalizado en el CRM. ¿Qué hacés?$pea0$, $pea0$Los datos de acceso a esa plataforma son internos: nunca se comparten.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ab205342-663b-4d6e-8bb0-c06651b8c00a'::uuid and not public.pregunta_en_uso('ab205342-663b-4d6e-8bb0-c06651b8c00a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ab205342-663b-4d6e-8bb0-c06651b8c00a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('af6d925a-e306-4372-82ca-136602e6825f'::uuid, $pea0$Derivás a SOA.$pea0$, false, 1, $pea0$No se deriva.$pea0$, null::int, null),
  ('5a2ebf5b-a7bb-4328-8392-76e8c6437e81'::uuid, $pea0$Lo buscás en la plataforma de trámites digitales y se lo reenviás o le pasás el enlace en el momento.$pea0$, true, 2, $pea0$Se resuelve sin derivar.$pea0$, null::int, null),
  ('ede29e73-09f3-4345-835f-6fa4793867e4'::uuid, $pea0$Le pedís que lo vuelva a tramitar.$pea0$, false, 3, $pea0$No hace falta.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ab205342-663b-4d6e-8bb0-c06651b8c00a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fb8707a6-a2da-4b9d-88bc-e7b9b8d014f0'::uuid, 'opcion_multiple', $pea0$Un egresado tiene dos títulos en proceso y el estado no se ve bien. ¿Adónde va?$pea0$, $pea0$SIDCer prevalece sobre el Portal cuando no coinciden.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fb8707a6-a2da-4b9d-88bc-e7b9b8d014f0'::uuid and not public.pregunta_en_uso('fb8707a6-a2da-4b9d-88bc-e7b9b8d014f0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fb8707a6-a2da-4b9d-88bc-e7b9b8d014f0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6f8ed230-bfd1-4f4c-813f-bcd72f20e34a'::uuid, $pea0$A Correo.$pea0$, false, 1, $pea0$No es un envío.$pea0$, null::int, null),
  ('a1fdaaf3-294d-4e5d-80d9-c3dd06471e86'::uuid, $pea0$A Operación Títulos como "Estado de Títulos", con DNI y legajo.$pea0$, true, 2, $pea0$También para el error de BPM.$pea0$, null::int, null),
  ('441e6bba-ef4d-483c-891c-4789584ae28b'::uuid, $pea0$A Trámites.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fb8707a6-a2da-4b9d-88bc-e7b9b8d014f0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7f292dff-bafb-4280-8804-e9239b8351f9'::uuid, 'opcion_multiple', $pea0$¿Cuándo empieza el trámite del título de quien egresó por articulación?$pea0$, $pea0$Lo mismo para la doble titulación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7f292dff-bafb-4280-8804-e9239b8351f9'::uuid and not public.pregunta_en_uso('7f292dff-bafb-4280-8804-e9239b8351f9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7f292dff-bafb-4280-8804-e9239b8351f9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('58d1ad38-c3c6-4f92-8abf-b2b814ad943f'::uuid, $pea0$A los 15 días hábiles del último examen.$pea0$, false, 1, $pea0$En su caso hay un paso previo.$pea0$, null::int, null),
  ('7d512375-1ce1-407f-88ef-82e6ad6d9f66'::uuid, $pea0$Al terminar el reconocimiento de estudios.$pea0$, true, 2, $pea0$No antes.$pea0$, null::int, null),
  ('699996e6-a443-4f3e-8a7a-2eb9011636c6'::uuid, $pea0$Cuando pide el envío.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7f292dff-bafb-4280-8804-e9239b8351f9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('118d7a7c-d7e6-48d5-822f-58d28ef5fbce'::uuid, 'clasificar', $pea0$¿En qué etapa del Portal está cada mensaje?$pea0$, $pea0$Validación lleva unos 75 días, legalización unos 40 y despacho unos 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Validación","Legalización","Despacho"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '118d7a7c-d7e6-48d5-822f-58d28ef5fbce'::uuid and not public.pregunta_en_uso('118d7a7c-d7e6-48d5-822f-58d28ef5fbce'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '118d7a7c-d7e6-48d5-822f-58d28ef5fbce'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('bf97383a-ded3-4ca4-87b0-049b8ddb4914'::uuid, $pea0$"Tu trámite de titulación está en curso"$pea0$, false, 1, null, null::int, $pea0$Validación$pea0$),
  ('22835516-3fe9-4692-8ac0-65bdc472474d'::uuid, $pea0$"Tu título está en proceso de legalización"$pea0$, false, 2, null, null::int, $pea0$Legalización$pea0$),
  ('e60f90b9-414b-4669-8b5a-f8ea942d9509'::uuid, $pea0$"Título disponible para enviar/retirar"$pea0$, false, 3, null, null::int, $pea0$Despacho$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('118d7a7c-d7e6-48d5-822f-58d28ef5fbce'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('69dfa4dd-9af4-445b-8029-f534d0677fba'::uuid, 'opcion_multiple', $pea0$Un egresado que solo tiene legajo de CAU Virtual quiere que le envíen el título. ¿Qué opciones tiene?$pea0$, $pea0$Después del envío coordina el retiro con el lugar de destino.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '69dfa4dd-9af4-445b-8029-f534d0677fba'::uuid and not public.pregunta_en_uso('69dfa4dd-9af4-445b-8029-f534d0677fba'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '69dfa4dd-9af4-445b-8029-f534d0677fba'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e24865b8-56b1-4c90-8b4e-857def0534e7'::uuid, $pea0$Ninguna: tiene que ir a Córdoba.$pea0$, false, 1, $pea0$Hay alternativas.$pea0$, null::int, null),
  ('48dac065-57f7-49e0-8158-988728befdc3'::uuid, $pea0$El envío a las sedes habilitadas o, si no puede ir a ninguna, se consulta al CAU que pida si puede recibirlo.$pea0$, true, 2, $pea0$Así se resuelve en ese caso.$pea0$, null::int, null),
  ('de96c93b-4b33-496a-8fb7-5308018de348'::uuid, $pea0$Que se lo manden por correo postal a su casa.$pea0$, false, 3, $pea0$No figura esa opción.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('69dfa4dd-9af4-445b-8029-f534d0677fba'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b1ef6c9d-ba6d-41e8-8c79-d3cb7f2b50a1'::uuid, 'verdadero_falso', $pea0$La rectificación de un error en el título se carga en un formulario con el DNI.$pea0$, $pea0$El duplicado, en cambio, lleva nota a la Rectora, denuncia si corresponde, DNI y tasa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b1ef6c9d-ba6d-41e8-8c79-d3cb7f2b50a1'::uuid and not public.pregunta_en_uso('b1ef6c9d-ba6d-41e8-8c79-d3cb7f2b50a1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b1ef6c9d-ba6d-41e8-8c79-d3cb7f2b50a1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('de83ae2f-6d37-459b-8eab-e19fb75dde0c'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('04bd3ff0-cbaf-4d8a-85f6-64de498b36e2'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b1ef6c9d-ba6d-41e8-8c79-d3cb7f2b50a1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('885ede38-984d-433c-8fb7-160aa6cd6b68'::uuid, 'opcion_multiple', $pea0$¿La Práctica Solidaria es requisito del título intermedio?$pea0$, $pea0$A distancia, además, el EFIP I aprobado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '885ede38-984d-433c-8fb7-160aa6cd6b68'::uuid and not public.pregunta_en_uso('885ede38-984d-433c-8fb7-160aa6cd6b68'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '885ede38-984d-433c-8fb7-160aa6cd6b68'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8ea69eb4-bceb-4d8e-8884-ca544a500f34'::uuid, $pea0$Sí, siempre.$pea0$, false, 1, $pea0$No lo es.$pea0$, null::int, null),
  ('8695c5a0-bdd0-4608-8b3b-ba1510b6ffa6'::uuid, $pea0$No, no es requisito.$pea0$, true, 2, $pea0$Sí lo son las materias del 1.° al 6.° semestre con Inglés.$pea0$, null::int, null),
  ('bf72d294-9bef-4bad-8915-6c148d183833'::uuid, $pea0$Solo en ED.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('885ede38-984d-433c-8fb7-160aa6cd6b68'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, $pea0$Examen final: Evaluación (EVA 21)$pea0$, 'integrador', 'b2496c9c-792e-4395-8fa5-cd575aa2d644'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('a7009137-5a65-4c61-8a5a-699f2b6c6919'::uuid, 'a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, 'b2496c9c-792e-4395-8fa5-cd575aa2d644'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('a940606d-b9dc-45f0-867d-acfaefc4d145'::uuid, 'a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 16)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('0fcdcb1f-7466-414c-8704-66de45ac9f43'::uuid, $pea0$Examen del módulo: Trabajos y exámenes$pea0$, 'modulo', '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('0240dbca-402d-43cf-87b1-0806c934765c'::uuid, 'a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, 'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 16)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('2dff77c7-5ebe-4897-8e61-801036ccf6c6'::uuid, $pea0$Examen del módulo: Aprobación$pea0$, 'modulo', 'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('ce9cd1fe-8e51-4634-866e-fc630ab69b42'::uuid, 'a4ba7669-c7ab-48e2-8960-e5a0fe736f18'::uuid, '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 16)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('b9d82194-a8b8-410f-8b21-dc12c5d74400'::uuid, $pea0$Examen del módulo: Materias especiales$pea0$, 'modulo', '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid, 'opcion_multiple', $pea0$Una estudiante sacó 7 en el primer parcial y 4 en el segundo. ¿Qué puede recuperar?$pea0$, $pea0$Se recupera con menos de 5, ausente, o para llegar a 7; un 7 nunca se recupera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid, 'opcion_multiple', $pea0$Un estudiante entregó tarde un TP de una materia MEC. ¿Qué pasa con la nota?$pea0$, $pea0$En MEC y MAP, la entrega tarde descuenta 5 puntos por día, sin bajar de 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere anular la inscripción a un final que es en 5 días. ¿Puede?$pea0$, $pea0$El final se pide con 4 días corridos y se anula hasta 8 días antes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid, 'opcion_multiple', $pea0$Un estudiante empezó el final, Klarway se cerró y le quedó un 2. ¿Qué corresponde?$pea0$, $pea0$Si empezó y Klarway lo cortó, se pide la anulación; si no pudo entrar, se reprograma.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid, 'verdadero_falso', $pea0$En PD los finales se pueden reprogramar por formulario.$pea0$, $pea0$En PD los finales no se reprograman; el resto, por formulario del supervisor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid and not public.pregunta_en_uso('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e322a5da-42d6-46b4-826a-1e3f122cbc81'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('affc4c51-58ef-475e-8fbc-1e866c011fd7'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('06cc1906-9e12-41b1-8340-d7cd21fe4bfa'::uuid, 'clasificar', $pea0$¿Qué instancia rinde cada estudiante?$pea0$, $pea0$El recuperatorio es para un parcial con menos de 5, un ausente o para llevar a 7 un parcial si el otro ya es 7 o más. El integrador, para quien desaprobó o faltó a ambos, o los aprobó con 5 o 6.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Recuperatorio","Integrador"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('78288803-c940-4c3e-891b-b8149433f287'::uuid, 'formulario', $pea0$Completá los datos del integrador.$pea0$, $pea0$Toma los dos parciales, aprueba con 5 y su nota reemplaza a la de los parciales, aunque sea menor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Cantidad de preguntas"},{"id":"c2","tipo":"texto","etiqueta":"Duración (minutos)"},{"id":"c3","tipo":"texto","etiqueta":"Nota para promocionar"}]}$pea0$::jsonb, $pea0${"c1":["30","treinta"],"c2":["60","sesenta"],"c3":["7","siete"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '78288803-c940-4c3e-891b-b8149433f287'::uuid and not public.pregunta_en_uso('78288803-c940-4c3e-891b-b8149433f287'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('66efc45a-4673-47a0-8b83-ff33d63b383d'::uuid, 'formulario', $pea0$Un estudiante de ED no puede rendir en la fecha que le asignaron porque se cortó la luz en el CAU. Completá.$pea0$, $pea0$En la nota interna van DNI, legajo, materia, instancia, motivo, captura con fecha y hora, y la fecha nueva que pide. Sistema Q resuelve en 72 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área a la que va el pedido","opciones":["Sistema Q","SGEA","Operativo SOA","SAI"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Reprogramación de exámenes","Anulación por excepción","Disponibilidad de mesas de examen"]},{"id":"c3","tipo":"texto","etiqueta":"Máximo de reprogramaciones por examen"}]}$pea0$::jsonb, $pea0${"c1":["Sistema Q"],"c2":["Reprogramación de exámenes"],"c3":["4","cuatro"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '66efc45a-4673-47a0-8b83-ff33d63b383d'::uuid and not public.pregunta_en_uso('66efc45a-4673-47a0-8b83-ff33d63b383d'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5a22ecd0-e9b2-4241-8b24-4677db8e7e9f'::uuid, 'clasificar', $pea0$¿Qué corresponde en cada caso?$pea0$, $pea0$La anulación por excepción es solo por un error durante el examen ya iniciado; si no pudo ingresar, es reprogramación. Los motivos personales no justifican ninguna de las dos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Anulación por excepción","Reprogramación"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0b1f9d27-ce39-4fe0-8156-808d5068a0a6'::uuid, 'formulario', $pea0$Un estudiante de MEC entregó el TP3 tres días tarde y la corrección le dio 10. Completá.$pea0$, $pea0$10 − 15 daría negativo, pero la demora nunca baja la nota de 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Puntos que se descuentan por día"},{"id":"c2","tipo":"texto","etiqueta":"Nota final del TP"}]}$pea0$::jsonb, $pea0${"c1":["5","cinco"],"c2":["5","cinco"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0b1f9d27-ce39-4fe0-8156-808d5068a0a6'::uuid and not public.pregunta_en_uso('0b1f9d27-ce39-4fe0-8156-808d5068a0a6'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('08c0d846-87cc-41bc-8ef8-e281ebe67e57'::uuid, 'clasificar', $pea0$¿Cómo funciona cada tipo de materia?$pea0$, $pea0$En MIA y MIP, si no entrega un TP, es 0 y promedia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["TP rehechos sin límite, vale la última nota","Una sola entrega por TP"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '08c0d846-87cc-41bc-8ef8-e281ebe67e57'::uuid and not public.pregunta_en_uso('08c0d846-87cc-41bc-8ef8-e281ebe67e57'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '08c0d846-87cc-41bc-8ef8-e281ebe67e57'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('be093480-9169-4a1c-8a76-cd7195a38062'::uuid, $pea0$MEC$pea0$, false, 1, null, null::int, $pea0$TP rehechos sin límite, vale la última nota$pea0$),
  ('c7d2da14-c3e3-42e0-865b-0ddd308e5e4f'::uuid, $pea0$MAP$pea0$, false, 2, null, null::int, $pea0$TP rehechos sin límite, vale la última nota$pea0$),
  ('61678410-1794-4ce1-8a24-8a3654b2809e'::uuid, $pea0$MIA$pea0$, false, 3, null, null::int, $pea0$Una sola entrega por TP$pea0$),
  ('a4afccda-4103-4ae7-8576-aece23f69f0b'::uuid, $pea0$MIP$pea0$, false, 4, null, null::int, $pea0$Una sola entrega por TP$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('08c0d846-87cc-41bc-8ef8-e281ebe67e57'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9f795827-ae80-481c-8fc2-fad6d6700c39'::uuid, 'clasificar', $pea0$¿En qué TP tiene foros grupales obligatorios?$pea0$, $pea0$MIA en TP2 y TP3; MIP en TP1 y TP3. El TP sigue siendo individual.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9f795827-ae80-481c-8fc2-fad6d6700c39'::uuid and not public.pregunta_en_uso('9f795827-ae80-481c-8fc2-fad6d6700c39'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9f795827-ae80-481c-8fc2-fad6d6700c39'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('65d04253-3114-4d0a-8482-4b7243888d30'::uuid, $pea0$MIA, TP2$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('972a6e63-be27-4281-850d-da53230ffcbc'::uuid, $pea0$MIA, TP3$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('fa6cef59-b843-4885-844d-527d38c13bc1'::uuid, $pea0$MIP, TP1$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('354ab739-ba29-434d-8c92-856baa5e13e9'::uuid, $pea0$MIP, TP2$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9f795827-ae80-481c-8fc2-fad6d6700c39'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4434a575-3a5a-4548-847c-07830e319d91'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de los TP? Marcá todas las correctas.$pea0$, $pea0$Conviene verificar en el SAM que las notas de los TP queden registradas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4434a575-3a5a-4548-847c-07830e319d91'::uuid and not public.pregunta_en_uso('4434a575-3a5a-4548-847c-07830e319d91'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4434a575-3a5a-4548-847c-07830e319d91'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b71a9972-e7d0-4a5d-8453-71d4cf0e7867'::uuid, $pea0$Cada materia tiene 4 TP obligatorios.$pea0$, true, 1, null, null::int, null),
  ('3ae1325d-e1b2-46e4-8c8a-6796c8673fff'::uuid, $pea0$Para regularizar aprueba al menos 3 con 5 o más.$pea0$, true, 2, null, null::int, null),
  ('c5ff7e45-465b-48d1-8e53-5b717066575b'::uuid, $pea0$En MIP es obligatorio aprobar el TP4 con 5 o más.$pea0$, true, 3, null, null::int, null),
  ('dbc4f43d-b516-4ec9-84ed-27b6a5e09214'::uuid, $pea0$Las Actividades Prácticas son obligatorias.$pea0$, false, 4, $pea0$Son opcionales: sirven para autoevaluarse.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4434a575-3a5a-4548-847c-07830e319d91'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c25d9cee-1ccb-4e94-850a-1911716f341d'::uuid, 'formulario', $pea0$Completá los datos del parcial.$pea0$, $pea0$El 1.º toma los módulos 1 y 2; el 2.º, los 3 y 4.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Preguntas"},{"id":"c2","tipo":"texto","etiqueta":"Correctas para aprobar con 5"},{"id":"c3","tipo":"texto","etiqueta":"Duración (minutos)"}]}$pea0$::jsonb, $pea0${"c1":["20","veinte"],"c2":["9","nueve"],"c3":["40","cuarenta"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c25d9cee-1ccb-4e94-850a-1911716f341d'::uuid and not public.pregunta_en_uso('c25d9cee-1ccb-4e94-850a-1911716f341d'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4742e481-7f49-4ea0-8337-0fe968d46d3a'::uuid, 'clasificar', $pea0$¿Puede rendir recuperatorio?$pea0$, $pea0$Un parcial con 7 o más no se recupera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4742e481-7f49-4ea0-8337-0fe968d46d3a'::uuid and not public.pregunta_en_uso('4742e481-7f49-4ea0-8337-0fe968d46d3a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4742e481-7f49-4ea0-8337-0fe968d46d3a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('081fe60e-72aa-4ef4-8ff6-5d1ada32052a'::uuid, $pea0$Sacó 4 en un parcial$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('85ef3917-cce1-47c6-8011-38487287ec17'::uuid, $pea0$Faltó a un parcial$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('39af114c-6341-4110-84fc-7c77df5a648c'::uuid, $pea0$Sacó 7 y 5, y quiere promocionar$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('7a905e58-c3fd-43e1-8e39-3deca05d7433'::uuid, $pea0$Sacó 8 en un parcial y quiere subirlo$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4742e481-7f49-4ea0-8337-0fe968d46d3a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c4554b20-93f6-487a-875c-b9e51f0edecf'::uuid, 'opcion_multiple', $pea0$Un estudiante rindió el recuperatorio para subir un 5 a 7 y sacó 3. ¿Qué nota queda?$pea0$, $pea0$Lo mismo pasa con el integrador.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c4554b20-93f6-487a-875c-b9e51f0edecf'::uuid and not public.pregunta_en_uso('c4554b20-93f6-487a-875c-b9e51f0edecf'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c4554b20-93f6-487a-875c-b9e51f0edecf'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a1b7d431-3aa6-4069-87f7-07c214d98dfd'::uuid, $pea0$El 5, porque era mejor.$pea0$, false, 1, $pea0$La nota nueva reemplaza a la anterior.$pea0$, null::int, null),
  ('ef3b4298-2aa1-4049-88b7-d6f92d0a82f7'::uuid, $pea0$El 3: la nota del recuperatorio reemplaza a la anterior, sea mayor o menor.$pea0$, true, 2, $pea0$Así funciona el recuperatorio.$pea0$, null::int, null),
  ('8e54d035-3bec-4245-8000-fdf17f593b6d'::uuid, $pea0$El promedio entre las dos.$pea0$, false, 3, $pea0$No se promedia.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c4554b20-93f6-487a-875c-b9e51f0edecf'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a68dbb41-aca7-4615-8301-1f67c5857aeb'::uuid, 'opcion_multiple', $pea0$Se inscribió a un integrador y no se presentó. ¿Qué pasa?$pea0$, $pea0$El recuperatorio y el integrador se anulan hasta 48 horas antes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a68dbb41-aca7-4615-8301-1f67c5857aeb'::uuid and not public.pregunta_en_uso('a68dbb41-aca7-4615-8301-1f67c5857aeb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a68dbb41-aca7-4615-8301-1f67c5857aeb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('106bffe5-a8a0-4386-8873-7e7cc1a7b210'::uuid, $pea0$Queda Ausente sin consecuencias.$pea0$, false, 1, $pea0$Sí tiene consecuencias.$pea0$, null::int, null),
  ('a46f2587-ae49-4c08-8b0d-51816ac4e5c7'::uuid, $pea0$La nota es 0 y cuenta para la materia.$pea0$, true, 2, $pea0$Por eso tiene que anular a tiempo.$pea0$, null::int, null),
  ('cc885f17-216f-4433-8a31-a351444e9250'::uuid, $pea0$Se reprograma automáticamente.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a68dbb41-aca7-4615-8301-1f67c5857aeb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d6a47420-89d3-473e-84cf-24d74936b258'::uuid, 'formulario', $pea0$Completá los plazos del EFIP.$pea0$, $pea0$El EFIP se rinde presencial, ante un tribunal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Inscripción hasta (días corridos antes)"},{"id":"c2","tipo":"texto","etiqueta":"Anulación hasta (días antes)"},{"id":"c3","tipo":"select","etiqueta":"Dónde salen las fechas","opciones":["Cartelera del Portal","Canvas","La Nube"]}]}$pea0$::jsonb, $pea0${"c1":["6","seis"],"c2":["7","siete"],"c3":["Cartelera del Portal"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd6a47420-89d3-473e-84cf-24d74936b258'::uuid and not public.pregunta_en_uso('d6a47420-89d3-473e-84cf-24d74936b258'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1c083e70-1be2-42d6-8721-ec0ace1bf34f'::uuid, 'opcion_multiple', $pea0$¿Qué necesita para rendir? Marcá todas las correctas.$pea0$, $pea0$La tolerancia es de 15 minutos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1c083e70-1be2-42d6-8721-ec0ace1bf34f'::uuid and not public.pregunta_en_uso('1c083e70-1be2-42d6-8721-ec0ace1bf34f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1c083e70-1be2-42d6-8721-ec0ace1bf34f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('be3ea474-026a-493b-835c-ac69537369b3'::uuid, $pea0$DNI vigente.$pea0$, true, 1, null, null::int, null),
  ('ca4ce74d-8708-423d-8012-574c810d7e48'::uuid, $pea0$Matrícula paga.$pea0$, true, 2, null, null::int, null),
  ('84cad242-2633-4ee8-85cb-ab82d492461d'::uuid, $pea0$Estar inscripto.$pea0$, true, 3, null, null::int, null),
  ('40cb06ee-946a-4da2-8485-ed2c7a6b1b86'::uuid, $pea0$Si corresponde, una notebook con el navegador institucional.$pea0$, true, 4, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1c083e70-1be2-42d6-8721-ec0ace1bf34f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e035cdb7-3bd4-490a-8235-168824c00f8b'::uuid, 'ordenar', $pea0$Un estudiante de ED no puede rendir en la fecha asignada porque se cayó Internet en el CAU. Ordená la reprogramación.$pea0$, $pea0$En la nota interna: DNI, legajo, materia, instancia, motivo, captura y la nueva fecha y hora aproximada.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e035cdb7-3bd4-490a-8235-168824c00f8b'::uuid and not public.pregunta_en_uso('e035cdb7-3bd4-490a-8235-168824c00f8b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e035cdb7-3bd4-490a-8235-168824c00f8b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('54d4e25d-e3ab-453b-8828-fa471159ca82'::uuid, $pea0$Verificar que esté dentro del período y que no haya iniciado el examen$pea0$, false, 1, null, 1::int, null),
  ('8a1e10ea-fa2e-4b7c-8324-d6f2f2328361'::uuid, $pea0$Sacar una captura del inconveniente con fecha y hora$pea0$, false, 2, null, 2::int, null),
  ('3bf9566f-04b7-4a5e-86ab-25def26c3fc4'::uuid, $pea0$Cargar el ticket a Sistema Q como "Reprogramación de exámenes"$pea0$, false, 3, null, 3::int, null),
  ('7cb911ef-5de7-48ef-8728-374d7a01bf20'::uuid, $pea0$Sistema Q resuelve en 72 horas hábiles$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e035cdb7-3bd4-490a-8235-168824c00f8b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('05044d91-af0d-4450-8230-b2d2bb7a03cd'::uuid, 'clasificar', $pea0$¿Es motivo de reprogramación en ED o EDH?$pea0$, $pea0$Si inició y Klarway lo cortó, es anulación por excepción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '05044d91-af0d-4450-8230-b2d2bb7a03cd'::uuid and not public.pregunta_en_uso('05044d91-af0d-4450-8230-b2d2bb7a03cd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '05044d91-af0d-4450-8230-b2d2bb7a03cd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b57b926e-32f3-4698-806a-8f9398632198'::uuid, $pea0$No está de acuerdo con la inscripción automática$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('46801adf-54e7-4d88-8abf-ba677081fbc0'::uuid, $pea0$Corte de luz en el CAU$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('5a5f9394-e45d-4c6b-89a0-4ecbd574f58b'::uuid, $pea0$Se fue de viaje$pea0$, false, 3, null, null::int, $pea0$No$pea0$),
  ('4647b1a7-06ec-4a72-87fa-a3ae93014c1e'::uuid, $pea0$Klarway lo cortó después de iniciar$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('05044d91-af0d-4450-8230-b2d2bb7a03cd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e9c1ffdb-4c01-4734-8fa0-cbb5d8248e86'::uuid, 'clasificar', $pea0$PD: ¿se puede reprogramar?$pea0$, $pea0$En PD se reprograma por un formulario que carga el supervisor, no por HubSpot.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["No","Sí"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e9c1ffdb-4c01-4734-8fa0-cbb5d8248e86'::uuid and not public.pregunta_en_uso('e9c1ffdb-4c01-4734-8fa0-cbb5d8248e86'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e9c1ffdb-4c01-4734-8fa0-cbb5d8248e86'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5d9d0b91-6886-481b-86be-77dea42b1c35'::uuid, $pea0$Final$pea0$, false, 1, null, null::int, $pea0$No$pea0$),
  ('483773b5-88b7-47c3-80ad-3121f8c09732'::uuid, $pea0$Parcial de un deportista federado$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('7959ba00-087c-4b0c-8a8b-539b231583ce'::uuid, $pea0$Recuperatorio por error de Klarway$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('e4dd23e7-7b5a-42ce-8513-d6309a592d19'::uuid, $pea0$Integrador por falta de luz en la sede$pea0$, false, 4, null, null::int, $pea0$Sí$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e9c1ffdb-4c01-4734-8fa0-cbb5d8248e86'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('124edbd8-3232-4898-8c34-c616f74ab742'::uuid, 'opcion_multiple', $pea0$Un estudiante no ve mesas en el horario que prefiere. ¿Qué hacés?$pea0$, $pea0$El problema de publicación va a Sistema Q como "Disponibilidad de mesas de examen".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '124edbd8-3232-4898-8c34-c616f74ab742'::uuid and not public.pregunta_en_uso('124edbd8-3232-4898-8c34-c616f74ab742'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '124edbd8-3232-4898-8c34-c616f74ab742'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('604f385d-bbb8-4fab-8ea3-b485dc895d15'::uuid, $pea0$Pedís cupo en ese horario a Sistema Q.$pea0$, false, 1, $pea0$No se piden cupos por preferencia.$pea0$, null::int, null),
  ('a842219a-8be3-48ad-89eb-7a0df2002e79'::uuid, $pea0$Revisás otros días, otras mesas del CAU y que la inscripción siga abierta.$pea0$, true, 2, $pea0$Solo si es un problema de publicación se deriva.$pea0$, null::int, null),
  ('d602d6d7-dd30-4935-80fa-6e7088e969fb'::uuid, $pea0$Lo inscribís en otro CAU.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('124edbd8-3232-4898-8c34-c616f74ab742'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cdc7bd82-fc35-4f51-8551-a46cb549babb'::uuid, 'formulario', $pea0$Revisión de preguntas en Klarway. Completá.$pea0$, $pea0$Es la única instancia para revisar preguntas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Minutos para pedirla en un parcial"},{"id":"c2","tipo":"texto","etiqueta":"Minutos para pedirla en un final"},{"id":"c3","tipo":"select","etiqueta":"Cuándo se deriva a Sistema Q","opciones":["Si la pidió en plazo, le respondieron y sigue en desacuerdo","Siempre","Nunca"]}]}$pea0$::jsonb, $pea0${"c1":["10","diez"],"c2":["15","quince"],"c3":["Si la pidió en plazo, le respondieron y sigue en desacuerdo"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cdc7bd82-fc35-4f51-8551-a46cb549babb'::uuid and not public.pregunta_en_uso('cdc7bd82-fc35-4f51-8551-a46cb549babb'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b195eeba-0e43-448f-886a-d99a7e8effc6'::uuid, 'clasificar', $pea0$La nota no aparece. ¿Qué hacés?$pea0$, $pea0$En PD la nota definitiva es la del oral y la carga el docente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Pedís la carga a Sistema Q","Esperás 24 horas","Derivás","No derivás"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b195eeba-0e43-448f-886a-d99a7e8effc6'::uuid and not public.pregunta_en_uso('b195eeba-0e43-448f-886a-d99a7e8effc6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b195eeba-0e43-448f-886a-d99a7e8effc6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d2229022-a560-4f25-8ce7-0aaa7c3e09ed'::uuid, $pea0$ED o EDH, no está en el historial$pea0$, false, 1, null, null::int, $pea0$Pedís la carga a Sistema Q$pea0$),
  ('a240f8db-9900-4fc8-85b9-9fa7630af5f9'::uuid, $pea0$PD, final de hace 3 horas$pea0$, false, 2, null, null::int, $pea0$Esperás 24 horas$pea0$),
  ('9a70187e-4508-4cf9-8120-8830b0ffacc5'::uuid, $pea0$PD, final de hace 2 días sin nota$pea0$, false, 3, null, null::int, $pea0$Derivás$pea0$),
  ('e0560a58-c1bb-4f00-8d80-f321915b96e8'::uuid, $pea0$EFIP II ya figura en el Historial Académico de SGU$pea0$, false, 4, null, null::int, $pea0$No derivás$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b195eeba-0e43-448f-886a-d99a7e8effc6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('83492c4c-b8df-4868-8921-c6a02463dd30'::uuid, 'opcion_multiple', $pea0$Un estudiante faltó a un parcial porque estaba enfermo. ¿Pide anulación por excepción?$pea0$, $pea0$Si faltó, queda Ausente; puede ir al recuperatorio.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83492c4c-b8df-4868-8921-c6a02463dd30'::uuid and not public.pregunta_en_uso('83492c4c-b8df-4868-8921-c6a02463dd30'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '83492c4c-b8df-4868-8921-c6a02463dd30'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6b5c4051-b18b-4929-8239-b3fc4eb49f75'::uuid, $pea0$Sí, con el certificado médico.$pea0$, false, 1, $pea0$La anulación es por un error durante el examen.$pea0$, null::int, null),
  ('e295aeac-43f0-4552-8773-68aa37dd0099'::uuid, $pea0$No: la anulación no corresponde por motivos personales.$pea0$, true, 2, $pea0$Tampoco si no pudo ingresar.$pea0$, null::int, null),
  ('8fb2b5e7-3c3b-4956-84b3-2c735a0640b3'::uuid, $pea0$Sí, si lo pide en 72 horas.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('83492c4c-b8df-4868-8921-c6a02463dd30'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('60ea0a6b-5392-4bb5-8930-2c9eb731fc7c'::uuid, 'formulario', $pea0$Inscripción a un final. Completá.$pea0$, $pea0$En PD rigen los mismos plazos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Anticipación mínima (días corridos)"},{"id":"c2","tipo":"texto","etiqueta":"Anulación antes de ser aceptada, hasta (días corridos antes)"}]}$pea0$::jsonb, $pea0${"c1":["4","cuatro"],"c2":["8","ocho"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '60ea0a6b-5392-4bb5-8930-2c9eb731fc7c'::uuid and not public.pregunta_en_uso('60ea0a6b-5392-4bb5-8930-2c9eb731fc7c'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ca6db99c-aa6d-47fe-8453-cdab25070725'::uuid, 'opcion_multiple', $pea0$En materias virtuales, ¿cuándo se pide la mesa de final?$pea0$, $pea0$Los turnos dependen de la disponibilidad de la sede o CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ca6db99c-aa6d-47fe-8453-cdab25070725'::uuid and not public.pregunta_en_uso('ca6db99c-aa6d-47fe-8453-cdab25070725'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ca6db99c-aa6d-47fe-8453-cdab25070725'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6662dacf-9ef7-42e4-8060-91f20e69d760'::uuid, $pea0$Desde el primer día de cursado.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('0b9313e0-e0dd-4d00-813c-8c73bea70fef'::uuid, $pea0$Cuando está cargada la condición al terminar el bimestre.$pea0$, true, 2, $pea0$Recién ahí.$pea0$, null::int, null),
  ('cfd3b6cc-e7c8-4de8-8b8f-c9c9999070e1'::uuid, $pea0$Antes del segundo parcial.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ca6db99c-aa6d-47fe-8453-cdab25070725'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a956badf-7151-42eb-8a1d-5d3126236317'::uuid, 'verdadero_falso', $pea0$En MEC y MAP, entregar un TP tarde puede dejarlo con nota menor a 5.$pea0$, $pea0$Se resta 5 por día, pero la demora nunca baja la nota de 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a956badf-7151-42eb-8a1d-5d3126236317'::uuid and not public.pregunta_en_uso('a956badf-7151-42eb-8a1d-5d3126236317'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a956badf-7151-42eb-8a1d-5d3126236317'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7fe9350e-d03e-4575-8a69-72c8c0b4d5e2'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('4fc468f8-69e7-4a06-8f33-2b0ef558185f'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a956badf-7151-42eb-8a1d-5d3126236317'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2227cd9b-7f28-46ea-81fa-9a28998b349d'::uuid, 'verdadero_falso', $pea0$La bibliografía obligatoria la entrega la Universidad impresa.$pea0$, $pea0$La bibliografía obligatoria la consigue cada estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2227cd9b-7f28-46ea-81fa-9a28998b349d'::uuid and not public.pregunta_en_uso('2227cd9b-7f28-46ea-81fa-9a28998b349d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2227cd9b-7f28-46ea-81fa-9a28998b349d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('fc3da7df-8acc-4822-870b-fbbcfecad10d'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('6bc4ab56-86b9-467c-8c0f-745c3ea71c26'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2227cd9b-7f28-46ea-81fa-9a28998b349d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7bd1ca6d-3258-4927-8347-f0c26ddd5d68'::uuid, 'opcion_multiple', $pea0$Un estudiante faltó a los dos parciales. ¿Qué puede rendir?$pea0$, $pea0$El integrador tiene 30 preguntas de los dos parciales y dura 60 minutos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7bd1ca6d-3258-4927-8347-f0c26ddd5d68'::uuid and not public.pregunta_en_uso('7bd1ca6d-3258-4927-8347-f0c26ddd5d68'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7bd1ca6d-3258-4927-8347-f0c26ddd5d68'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('71e37b69-8ce8-4666-84c7-ce124623935d'::uuid, $pea0$Dos recuperatorios.$pea0$, false, 1, $pea0$Rinde el integrador.$pea0$, null::int, null),
  ('500d3c1d-0156-4b14-813b-73e986d2a7bd'::uuid, $pea0$El integrador.$pea0$, true, 2, $pea0$Es para quien desaprobó o faltó a ambos.$pea0$, null::int, null),
  ('70d822c2-d451-4774-84a3-023d377d91b8'::uuid, $pea0$Nada: queda libre.$pea0$, false, 3, $pea0$Tiene el integrador.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7bd1ca6d-3258-4927-8347-f0c26ddd5d68'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b1034b37-7051-4a3e-895d-72061955a18b'::uuid, 'formulario', $pea0$Anulación por excepción. Completá.$pea0$, $pea0$Corresponde cuando inició el examen, lo cortaron antes de tiempo y quedó una nota.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Sistema Q","SGEA","SAI"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo (horas hábiles)"},{"id":"c3","tipo":"select","etiqueta":"Qué adjunta","opciones":["Capturas, si las hay","El DNI","Nada"]}]}$pea0$::jsonb, $pea0${"c1":["Sistema Q"],"c2":["72","setenta y dos"],"c3":["Capturas, si las hay"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b1034b37-7051-4a3e-895d-72061955a18b'::uuid and not public.pregunta_en_uso('b1034b37-7051-4a3e-895d-72061955a18b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('077960fb-f933-4db8-8945-de5c510f524b'::uuid, 'opcion_multiple', $pea0$¿Cuántas oportunidades tiene un estudiante con una materia Regular?$pea0$, $pea0$Regular: final de 30 preguntas, 18 meses y 3 oportunidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid, 'opcion_multiple', $pea0$Un estudiante quedó Libre por nota. ¿Cómo es su final?$pea0$, $pea0$Libre por nota: 50 preguntas, 3 meses y una oportunidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid, 'opcion_multiple', $pea0$¿Qué es la promoción directa?$pea0$, $pea0$Promoción directa: todo con 7 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid, 'verdadero_falso', $pea0$Con 5 o 6 en los dos parciales, el estudiante puede ir al integrador para promocionar.$pea0$, $pea0$Si saca 7 en el integrador, promociona; su nota reemplaza aunque baje.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid and not public.pregunta_en_uso('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9068b4c5-504a-44aa-864e-c4153e477e35'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('8c242470-8856-4f2c-81b1-b574831395fc'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid, 'opcion_multiple', $pea0$El final de una materia Regular se aprueba con:$pea0$, $pea0$El final regular se aprueba con 4.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9b2b2cb0-f231-4631-8899-d875db6ed5aa'::uuid, 'clasificar', $pea0$¿En qué condición queda cada estudiante? (correlativas aprobadas)$pea0$, $pea0$Las dos promociones aprueban sin final; regular rinde final.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Promoción directa","Promoción indirecta","Regular"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6e08784a-6eed-4479-8380-d3023368d2e5'::uuid, 'formulario', $pea0$Completá las condiciones del final.$pea0$, $pea0$La regularidad da 3 oportunidades. Libre por nota tiene 3 meses y una sola oportunidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Correctas para aprobar el final regular (de 30)"},{"id":"c2","tipo":"texto","etiqueta":"Meses que dura la regularidad"},{"id":"c3","tipo":"texto","etiqueta":"Correctas para aprobar el final libre por nota (de 50)"}]}$pea0$::jsonb, $pea0${"c1":["14","catorce"],"c2":["18","dieciocho"],"c3":["24","veinticuatro"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6e08784a-6eed-4479-8380-d3023368d2e5'::uuid and not public.pregunta_en_uso('6e08784a-6eed-4479-8380-d3023368d2e5'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('30f843a7-c741-4772-8fbf-9be116d23d96'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de la asistencia y del final? Marcá todas las correctas.$pea0$, $pea0$En MIP de PD el final no suma oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('46b56695-802a-4f5a-8c1d-7db98c2a0e61'::uuid, 'clasificar', $pea0$Correlativas aprobadas. ¿En qué condición queda cada estudiante?$pea0$, $pea0$Promoción directa: 3 de 4 TP y 2 parciales con 7 o más. Indirecta: 4 de 4 TP con 7 o más y parciales con 5 o 6. Regular: 3 de 4 TP y 2 parciales con 5 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Promoción directa","Promoción indirecta","Regular","No regulariza"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '46b56695-802a-4f5a-8c1d-7db98c2a0e61'::uuid and not public.pregunta_en_uso('46b56695-802a-4f5a-8c1d-7db98c2a0e61'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '46b56695-802a-4f5a-8c1d-7db98c2a0e61'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2cb44fbd-7fab-4f7f-8451-2100016edf0b'::uuid, $pea0$TP: 7, 8, 9 y 4. Parciales: 8 y 7$pea0$, false, 1, null, null::int, $pea0$Promoción directa$pea0$),
  ('6ae5fb19-4b53-4f9f-89d3-1d540a0d3cff'::uuid, $pea0$TP: 7, 7, 8 y 9. Parciales: 6 y 5$pea0$, false, 2, null, null::int, $pea0$Promoción indirecta$pea0$),
  ('a7805cdb-5933-4b43-8fa3-32178a96409e'::uuid, $pea0$TP: 5, 6, 5 y 3. Parciales: 5 y 6$pea0$, false, 3, null, null::int, $pea0$Regular$pea0$),
  ('abfcc8c3-3ee2-4831-805f-ddc8df2cd331'::uuid, $pea0$TP: 4, 3, 6 y 5. Parciales: 8 y 9$pea0$, false, 4, null, null::int, $pea0$No regulariza$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('46b56695-802a-4f5a-8c1d-7db98c2a0e61'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('82f34383-3d42-489d-851a-21c926a6f0ff'::uuid, 'clasificar', $pea0$Tiene 3 de 4 TP con 7 o más y los dos parciales con 8. ¿En qué condición queda según sus correlativas?$pea0$, $pea0$Tiene 60 días desde que terminó la materia para aprobar la correlativa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Promoción directa","Regular"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '82f34383-3d42-489d-851a-21c926a6f0ff'::uuid and not public.pregunta_en_uso('82f34383-3d42-489d-851a-21c926a6f0ff'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '82f34383-3d42-489d-851a-21c926a6f0ff'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('89b0d53d-af13-4eec-8b02-94c8a24745f8'::uuid, $pea0$Correlativas aprobadas$pea0$, false, 1, null, null::int, $pea0$Promoción directa$pea0$),
  ('e962c0bc-eff5-4a05-8d2c-35dc8b80a10f'::uuid, $pea0$Correlativa anterior regular, y la aprueba en 40 días$pea0$, false, 2, null, null::int, $pea0$Promoción directa$pea0$),
  ('79cf6981-2717-4a30-8d09-804f4c4a5d96'::uuid, $pea0$Correlativa anterior regular, y no la aprueba en 60 días$pea0$, false, 3, null, null::int, $pea0$Regular$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('82f34383-3d42-489d-851a-21c926a6f0ff'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c24260f0-3268-4dbd-8061-81dff22ae4b9'::uuid, 'formulario', $pea0$Final regular. Completá.$pea0$, $pea0$La regularidad dura 18 meses y da 3 oportunidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Preguntas"},{"id":"c2","tipo":"texto","etiqueta":"Nota para aprobar"},{"id":"c3","tipo":"texto","etiqueta":"Correctas necesarias"}]}$pea0$::jsonb, $pea0${"c1":["30","treinta"],"c2":["4","cuatro"],"c3":["14","catorce"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c24260f0-3268-4dbd-8061-81dff22ae4b9'::uuid and not public.pregunta_en_uso('c24260f0-3268-4dbd-8061-81dff22ae4b9'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8277fe8d-0ea2-4b3c-8b71-62599f1a3f2a'::uuid, 'formulario', $pea0$Libre por nota. Completá.$pea0$, $pea0$Aprueba con 24 correctas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Meses que tiene para rendir"},{"id":"c2","tipo":"texto","etiqueta":"Oportunidades"},{"id":"c3","tipo":"texto","etiqueta":"Preguntas del final"}]}$pea0$::jsonb, $pea0${"c1":["3","tres"],"c2":["1","una"],"c3":["50","cincuenta"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8277fe8d-0ea2-4b3c-8b71-62599f1a3f2a'::uuid and not public.pregunta_en_uso('8277fe8d-0ea2-4b3c-8b71-62599f1a3f2a'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('19f9d2da-79a0-4bac-82d6-7b22b751933c'::uuid, 'opcion_multiple', $pea0$Un estudiante regular rindió el final dos veces y desaprobó. ¿Qué le queda?$pea0$, $pea0$Si falta a un final, también pierde una oportunidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '19f9d2da-79a0-4bac-82d6-7b22b751933c'::uuid and not public.pregunta_en_uso('19f9d2da-79a0-4bac-82d6-7b22b751933c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '19f9d2da-79a0-4bac-82d6-7b22b751933c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9cb29216-91b0-4184-8915-ee131d5529d6'::uuid, $pea0$Ninguna oportunidad más.$pea0$, false, 1, $pea0$Tiene 3.$pea0$, null::int, null),
  ('04a2360a-7f33-4e96-81c6-c59868dd2b60'::uuid, $pea0$Una oportunidad más, dentro de los 18 meses de regularidad.$pea0$, true, 2, $pea0$La regularidad da 3 oportunidades.$pea0$, null::int, null),
  ('837b5ce4-d908-4ea0-846d-4d30292e4c55'::uuid, $pea0$Rendir libre.$pea0$, false, 3, $pea0$Todavía tiene una oportunidad como regular.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('19f9d2da-79a0-4bac-82d6-7b22b751933c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('48fe1ea9-9ce4-4be8-81e2-d5b8b8b76f32'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene 4 de 4 TP con 9 y parciales con 5 y 6, pero una correlativa solo regular. ¿Qué pasa?$pea0$, $pea0$Si queda Regular, rinde final.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '48fe1ea9-9ce4-4be8-81e2-d5b8b8b76f32'::uuid and not public.pregunta_en_uso('48fe1ea9-9ce4-4be8-81e2-d5b8b8b76f32'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '48fe1ea9-9ce4-4be8-81e2-d5b8b8b76f32'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8e45ac46-a0d0-4db1-8611-cc58a44c0b8a'::uuid, $pea0$Promociona igual.$pea0$, false, 1, $pea0$La promoción pide correlativas aprobadas.$pea0$, null::int, null),
  ('4fc0bf56-9243-4498-874f-fbed63f610be'::uuid, $pea0$Tiene 60 días desde el fin de la materia para aprobar la correlativa; si no, queda Regular.$pea0$, true, 2, $pea0$Así no pierde la promoción indirecta.$pea0$, null::int, null),
  ('dd20929b-f214-4027-83b1-625dddacf6dd'::uuid, $pea0$Queda libre.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('48fe1ea9-9ce4-4be8-81e2-d5b8b8b76f32'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('85a58953-ce96-4f10-8a23-9071e48fbadb'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de las promociones? Marcá todas las correctas.$pea0$, $pea0$La promoción directa pide 3 de 4 TP y los dos parciales con 7 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '85a58953-ce96-4f10-8a23-9071e48fbadb'::uuid and not public.pregunta_en_uso('85a58953-ce96-4f10-8a23-9071e48fbadb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '85a58953-ce96-4f10-8a23-9071e48fbadb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9acdce39-4ce4-4d4c-8a1a-97cd1fb35922'::uuid, $pea0$Las dos aprueban la materia sin final.$pea0$, true, 1, null, null::int, null),
  ('efe91716-6828-4283-826c-c53ea0136484'::uuid, $pea0$Las dos piden correlativas aprobadas.$pea0$, true, 2, null, null::int, null),
  ('2b22990c-c0fa-4998-8dc0-c094d03fccef'::uuid, $pea0$Idiomas no tiene promoción indirecta.$pea0$, true, 3, null, null::int, null),
  ('44a86a28-0ad5-4fa3-889e-1924e0fa5254'::uuid, $pea0$La promoción indirecta pide parciales con 7 o más.$pea0$, false, 4, $pea0$Pide parciales con 5 o 6 y los 4 TP con 7 o más.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('85a58953-ce96-4f10-8a23-9071e48fbadb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('369fd510-2d94-4b86-86d5-6ed6f9d66e17'::uuid, 'clasificar', $pea0$Final en PD. ¿Suma instancia oral si aprueba el escrito?$pea0$, $pea0$En ED y EDH el final es solo escrito.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '369fd510-2d94-4b86-86d5-6ed6f9d66e17'::uuid and not public.pregunta_en_uso('369fd510-2d94-4b86-86d5-6ed6f9d66e17'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '369fd510-2d94-4b86-86d5-6ed6f9d66e17'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('76055ca1-782d-4b46-8bde-841cd554a8eb'::uuid, $pea0$MEC$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('cca47029-a094-42e2-805a-8339dab2d0da'::uuid, $pea0$MIA$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('be74ef19-b743-42b7-8ec4-e23738fa24d3'::uuid, $pea0$MAP$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('5ba1de06-470b-4b23-855a-9aa5cffe9f63'::uuid, $pea0$MIP$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('369fd510-2d94-4b86-86d5-6ed6f9d66e17'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7e00a8b5-3050-4e91-8361-928844699d5d'::uuid, 'clasificar', $pea0$Asistencia del 75 %. ¿Se pide?$pea0$, $pea0$Es parte de las condiciones de aprobación en esas modalidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7e00a8b5-3050-4e91-8361-928844699d5d'::uuid and not public.pregunta_en_uso('7e00a8b5-3050-4e91-8361-928844699d5d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7e00a8b5-3050-4e91-8361-928844699d5d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('507e5df3-59ce-448b-85d2-2c2b72353754'::uuid, $pea0$ED$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('71c0225f-24e3-46ef-8fbd-0654f68b71ff'::uuid, $pea0$PD$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('e3e70c98-3460-4007-802b-c1ec56e38e9c'::uuid, $pea0$EDH$pea0$, false, 3, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7e00a8b5-3050-4e91-8361-928844699d5d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ea38390f-78bc-473a-8692-4e2e644ac3da'::uuid, 'opcion_multiple', $pea0$En una materia de proceso, un estudiante no cumplió las condiciones. ¿Puede rendirla libre?$pea0$, $pea0$Por ejemplo, las prácticas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ea38390f-78bc-473a-8692-4e2e644ac3da'::uuid and not public.pregunta_en_uso('ea38390f-78bc-473a-8692-4e2e644ac3da'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ea38390f-78bc-473a-8692-4e2e644ac3da'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8d632f5b-4583-495e-8492-9696592783be'::uuid, $pea0$Sí, con un final de 50 preguntas.$pea0$, false, 1, $pea0$Las materias de proceso no se rinden libres.$pea0$, null::int, null),
  ('329bdee9-7cac-4ff7-82f9-840ff9a3454c'::uuid, $pea0$No: queda Libre y tiene que recursarla.$pea0$, true, 2, $pea0$No se promocionan ni se rinden libres.$pea0$, null::int, null),
  ('8b35a53a-2adc-405c-89db-94d590e4e73e'::uuid, $pea0$Sí, con el EFIP.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ea38390f-78bc-473a-8692-4e2e644ac3da'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7b34aadb-d055-4910-8cf0-61f6b05baa65'::uuid, 'formulario', $pea0$Práctica Solidaria. Completá.$pea0$, $pea0$La nota es el promedio de los TP.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Nota mínima de la organización"},{"id":"c2","tipo":"select","etiqueta":"TP que tiene que aprobar","opciones":["3 de 4, con el TP4 aprobado","Los 4","2 de 4"]},{"id":"c3","tipo":"select","etiqueta":"¿Tiene final?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["5","cinco"],"c2":["3 de 4, con el TP4 aprobado"],"c3":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7b34aadb-d055-4910-8cf0-61f6b05baa65'::uuid and not public.pregunta_en_uso('7b34aadb-d055-4910-8cf0-61f6b05baa65'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3931f248-0691-4e08-83d3-5460c98e8ac1'::uuid, 'formulario', $pea0$Práctica Profesional. Le falta una correlativa al terminar. Completá.$pea0$, $pea0$Si no la aprueba en ese plazo, queda libre y recursa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Condición en la que queda","opciones":["Regular","Libre","Aprobada"]},{"id":"c2","tipo":"texto","etiqueta":"Meses como máximo para aprobar la correlativa"}]}$pea0$::jsonb, $pea0${"c1":["Regular"],"c2":["18","dieciocho"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3931f248-0691-4e08-83d3-5460c98e8ac1'::uuid and not public.pregunta_en_uso('3931f248-0691-4e08-83d3-5460c98e8ac1'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4bbe2980-bd35-4c91-8a8d-49b58b282dc2'::uuid, 'formulario', $pea0$Los TP de las prácticas. Completá.$pea0$, $pea0$Las materias de proceso tienen su propio cronograma.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Semanas en que vencen","opciones":["6, 8, 12 y 15","4, 5, 7 y 8","5 y 8"]},{"id":"c2","tipo":"select","etiqueta":"Día y hora del vencimiento","opciones":["Domingo a las 23:59","Viernes a las 18","Lunes a las 9"]}]}$pea0$::jsonb, $pea0${"c1":["6, 8, 12 y 15"],"c2":["Domingo a las 23:59"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4bbe2980-bd35-4c91-8a8d-49b58b282dc2'::uuid and not public.pregunta_en_uso('4bbe2980-bd35-4c91-8a8d-49b58b282dc2'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('181915f8-841c-4b55-835f-3310506f1d33'::uuid, 'clasificar', $pea0$Idiomas: ¿queda regular?$pea0$, $pea0$Si no alcanza la regularidad en el año, pierde el avance y reinicia la materia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '181915f8-841c-4b55-835f-3310506f1d33'::uuid and not public.pregunta_en_uso('181915f8-841c-4b55-835f-3310506f1d33'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '181915f8-841c-4b55-835f-3310506f1d33'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7419f11b-fd9b-4ce3-8d21-b77280391a74'::uuid, $pea0$Hizo 6 niveles seguidos al 70 %$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('26c6e325-7d5a-4fbb-8ce4-7efaf13101ac'::uuid, $pea0$Llegó a Avanzado 3$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('76e5d4bb-adee-42c7-8fff-671c2cbd3502'::uuid, $pea0$Hizo 4 niveles y se terminó el año de cursado$pea0$, false, 3, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('181915f8-841c-4b55-835f-3310506f1d33'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('dbd50cc9-5f6e-4bbe-8511-041a1951c734'::uuid, 'opcion_multiple', $pea0$Integrador de idiomas. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Para cursar el último semestre necesita todos los niveles de idioma aprobados.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'dbd50cc9-5f6e-4bbe-8511-041a1951c734'::uuid and not public.pregunta_en_uso('dbd50cc9-5f6e-4bbe-8511-041a1951c734'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'dbd50cc9-5f6e-4bbe-8511-041a1951c734'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('277943db-8f52-4940-8f73-18afe4d79ab9'::uuid, $pea0$Tiene 50 preguntas.$pea0$, true, 1, null, null::int, null),
  ('3e9b9de4-d6b6-4fdf-8d74-7a3f7a8255b9'::uuid, $pea0$Se aprueba con 4.$pea0$, true, 2, null, null::int, null),
  ('09c23966-6969-42a1-8bb7-30bfdb533db4'::uuid, $pea0$No se permiten diccionarios, glosarios ni listas de verbos.$pea0$, true, 3, null, null::int, null),
  ('4dbc8ce8-c5bd-46fa-8428-f511cfd57ff8'::uuid, $pea0$Se puede rendir sin estar regular.$pea0$, false, 4, $pea0$Primero tiene que quedar regular.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('dbd50cc9-5f6e-4bbe-8511-041a1951c734'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cc7647d2-3401-4b7c-8d6e-1b0f230d111b'::uuid, 'opcion_multiple', $pea0$En distancia, ¿cuál es la nota del Seminario de Práctica?$pea0$, $pea0$Aprobar el Seminario de Práctica no aprueba el EFIP I.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cc7647d2-3401-4b7c-8d6e-1b0f230d111b'::uuid and not public.pregunta_en_uso('cc7647d2-3401-4b7c-8d6e-1b0f230d111b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cc7647d2-3401-4b7c-8d6e-1b0f230d111b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b05ec954-8e93-4819-8949-b97b01ad1ec3'::uuid, $pea0$El promedio de los TP.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('2686210e-a635-423e-85e9-6dbf2ae41787'::uuid, $pea0$La del EFIP I.$pea0$, true, 2, $pea0$El Seminario de Práctica queda Regular y su nota es la del EFIP I.$pea0$, null::int, null),
  ('2e8df2bc-e5f7-4703-8209-16815363b527'::uuid, $pea0$Un final escrito.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cc7647d2-3401-4b7c-8d6e-1b0f230d111b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('619cac87-f7cb-4bbe-8b04-403132fea4a8'::uuid, 'opcion_multiple', $pea0$Un estudiante regularizó una materia hace 19 meses y no la rindió. ¿Puede rendir como regular?$pea0$, $pea0$Por fuerza mayor se puede pedir una extensión de regularidad con certificado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '619cac87-f7cb-4bbe-8b04-403132fea4a8'::uuid and not public.pregunta_en_uso('619cac87-f7cb-4bbe-8b04-403132fea4a8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '619cac87-f7cb-4bbe-8b04-403132fea4a8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('25a620e4-1cdd-477c-8673-c301b7f206d0'::uuid, $pea0$Sí, la regularidad no vence.$pea0$, false, 1, $pea0$Vence a los 18 meses.$pea0$, null::int, null),
  ('6175d40f-11c3-43f8-8967-614fde89f5a7'::uuid, $pea0$No: la regularidad dura 18 meses.$pea0$, true, 2, $pea0$Se le venció.$pea0$, null::int, null),
  ('cb8e8c90-8d40-46b2-839c-0e2ed18db1f3'::uuid, $pea0$Sí, si tiene oportunidades.$pea0$, false, 3, $pea0$El plazo ya pasó.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('619cac87-f7cb-4bbe-8b04-403132fea4a8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('96ea60ea-21f7-4f70-8f98-cd31ba8246bf'::uuid, 'formulario', $pea0$Un estudiante sacó en el final regular 16 correctas de 30. Completá.$pea0$, $pea0$Con 14 correctas llega a 4.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"¿Aprobó?","opciones":["Sí","No"]},{"id":"c2","tipo":"texto","etiqueta":"Correctas mínimas"}]}$pea0$::jsonb, $pea0${"c1":["Sí"],"c2":["14","catorce"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '96ea60ea-21f7-4f70-8f98-cd31ba8246bf'::uuid and not public.pregunta_en_uso('96ea60ea-21f7-4f70-8f98-cd31ba8246bf'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8196ddf4-4078-481b-8048-c838f109efb3'::uuid, 'formulario', $pea0$Un estudiante libre por nota sacó 22 correctas de 50. Completá.$pea0$, $pea0$Libre por nota tiene una sola oportunidad en 3 meses.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"¿Aprobó?","opciones":["No","Sí"]},{"id":"c2","tipo":"texto","etiqueta":"Correctas que necesitaba"}]}$pea0$::jsonb, $pea0${"c1":["No"],"c2":["24","veinticuatro"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '8196ddf4-4078-481b-8048-c838f109efb3'::uuid and not public.pregunta_en_uso('8196ddf4-4078-481b-8048-c838f109efb3'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('22e0417c-05c0-4f93-8f1e-00f670301ee3'::uuid, 'verdadero_falso', $pea0$La promoción indirecta es posible en Idiomas.$pea0$, $pea0$Idiomas no tiene promoción indirecta.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '22e0417c-05c0-4f93-8f1e-00f670301ee3'::uuid and not public.pregunta_en_uso('22e0417c-05c0-4f93-8f1e-00f670301ee3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '22e0417c-05c0-4f93-8f1e-00f670301ee3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b888e65d-4499-4299-86e9-5fc9456a251d'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('ea2fda65-c966-49e7-8477-1b2f3f3c54f0'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('22e0417c-05c0-4f93-8f1e-00f670301ee3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6c6141ae-6570-4edb-8067-95c13552deaf'::uuid, 'opcion_multiple', $pea0$Un estudiante de EDH pregunta si necesita asistencia para regularizar. ¿Qué le decís?$pea0$, $pea0$Sí necesita los TP y los parciales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6c6141ae-6570-4edb-8067-95c13552deaf'::uuid and not public.pregunta_en_uso('6c6141ae-6570-4edb-8067-95c13552deaf'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6c6141ae-6570-4edb-8067-95c13552deaf'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('bc5c6bbc-48ef-44ba-8f98-0a2b90b3a0dc'::uuid, $pea0$Que sí, el 75 %.$pea0$, false, 1, $pea0$En EDH no aplica.$pea0$, null::int, null),
  ('4ac1580a-e155-4432-8bcf-de86fb681c0c'::uuid, $pea0$Que en EDH el 75 % de asistencia no aplica.$pea0$, true, 2, $pea0$Se pide en ED y PD.$pea0$, null::int, null),
  ('1e9971fc-b696-4bf8-8280-17bc70f4c978'::uuid, $pea0$Que necesita el 50 %.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6c6141ae-6570-4edb-8067-95c13552deaf'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3f76917e-3868-48fe-80a2-407eeaa67b6d'::uuid, 'opcion_multiple', $pea0$Un estudiante sacó 5 y 6 en los parciales. ¿Qué instancia puede rendir para mejorar?$pea0$, $pea0$Si en el integrador saca menos, igual reemplaza.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3f76917e-3868-48fe-80a2-407eeaa67b6d'::uuid and not public.pregunta_en_uso('3f76917e-3868-48fe-80a2-407eeaa67b6d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3f76917e-3868-48fe-80a2-407eeaa67b6d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('29a556ad-9ff2-4a78-8ce1-20659b84aa75'::uuid, $pea0$Dos recuperatorios.$pea0$, false, 1, $pea0$El integrador es para quien aprobó los dos con 5 o 6.$pea0$, null::int, null),
  ('6804eb28-6137-44e2-8ae6-1616835cee43'::uuid, $pea0$El integrador.$pea0$, true, 2, $pea0$Aprueba con 5 y promociona con 7, y su nota reemplaza a la de los parciales.$pea0$, null::int, null),
  ('e5771e1f-f4a7-42b2-8999-5221f9267050'::uuid, $pea0$Ninguna: ya está regular.$pea0$, false, 3, $pea0$Puede rendir el integrador.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3f76917e-3868-48fe-80a2-407eeaa67b6d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c90b8eae-21df-44d6-820b-5feac1da2dd7'::uuid, 'opcion_multiple', $pea0$Práctica Profesional: el estudiante tiene 3 TP aprobados pero el TP4 desaprobado. ¿Aprueba?$pea0$, $pea0$Además necesita 250 horas con nota 7 o más de la organización.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c90b8eae-21df-44d6-820b-5feac1da2dd7'::uuid and not public.pregunta_en_uso('c90b8eae-21df-44d6-820b-5feac1da2dd7'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c90b8eae-21df-44d6-820b-5feac1da2dd7'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f5e982f3-e8a1-4a77-80e0-453e21172f86'::uuid, $pea0$Sí, con 3 alcanza.$pea0$, false, 1, $pea0$El TP4 es obligatorio.$pea0$, null::int, null),
  ('1c151a9d-fc71-4c8c-8a3c-3e5bce08f406'::uuid, $pea0$No: el TP4 tiene que estar aprobado.$pea0$, true, 2, $pea0$Es requisito de las dos prácticas.$pea0$, null::int, null),
  ('9f163624-b27f-4584-8b6a-d76b2233f48a'::uuid, $pea0$Sí, si la organización le puso 9.$pea0$, false, 3, $pea0$No reemplaza al TP4.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c90b8eae-21df-44d6-820b-5feac1da2dd7'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e9adeea2-a571-4a95-8bce-0de15c6e2254'::uuid, 'opcion_multiple', $pea0$Práctica Profesional: la organización le puso 6. ¿Aprueba?$pea0$, $pea0$En Solidaria alcanza con 5 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e9adeea2-a571-4a95-8bce-0de15c6e2254'::uuid and not public.pregunta_en_uso('e9adeea2-a571-4a95-8bce-0de15c6e2254'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e9adeea2-a571-4a95-8bce-0de15c6e2254'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9714f7d0-5a09-4f70-8cb6-14267662e0b1'::uuid, $pea0$Sí, con 5 alcanza.$pea0$, false, 1, $pea0$Eso es en Práctica Solidaria.$pea0$, null::int, null),
  ('12bf5d57-9136-4036-89d1-4efd00fb79fb'::uuid, $pea0$No: en Práctica Profesional necesita 7 o más de la organización.$pea0$, true, 2, $pea0$Es uno de los requisitos.$pea0$, null::int, null),
  ('8bf2e84e-8e08-43c8-80ac-6851307c2683'::uuid, $pea0$Depende de los TP.$pea0$, false, 3, $pea0$El requisito de la organización es independiente.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e9adeea2-a571-4a95-8bce-0de15c6e2254'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid, 'opcion_multiple', $pea0$Un estudiante de Práctica Profesional pidió organización y en Soy Siglo le figura "Aprobado". ¿Ya tiene organización?$pea0$, $pea0$En el pedido de asignación, "Aprobado" no es asignación: se confirma con los datos en "Revisar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid, 'opcion_multiple', $pea0$Una estudiante quiere hacer la Práctica Solidaria en una protectora de animales. ¿Qué le decís?$pea0$, $pea0$La organización tiene que trabajar en forma directa con personas, en derechos humanos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid, 'verdadero_falso', $pea0$Las materias de proceso se pueden rendir libres si el estudiante no cumple.$pea0$, $pea0$No se promocionan ni se rinden libres: si no cumple, recursa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid and not public.pregunta_en_uso('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('41006d2d-6a15-42f8-84af-a4149dd34fba'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('9ee6679e-b45b-49f4-8316-da4253d7cde5'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid, 'opcion_multiple', $pea0$¿Quiénes rinden el EFIP?$pea0$, $pea0$El EFIP es solo para grado a distancia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid, 'opcion_multiple', $pea0$La organización le pide al estudiante que firme el convenio de la Práctica Profesional. ¿Qué le decís?$pea0$, $pea0$El estudiante no firma ni presenta convenios: se firman de forma digital en Soy Siglo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6294448a-c232-4098-8211-9a809261a666'::uuid, 'formulario', $pea0$Completá los requisitos de Práctica Profesional.$pea0$, $pea0$Además, 3 de 4 TP aprobados y las correlativas aprobadas. Si le falta una correlativa, queda Regular hasta 18 meses.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Horas en la organización"},{"id":"c2","tipo":"texto","etiqueta":"Nota mínima de la organización"},{"id":"c3","tipo":"select","etiqueta":"TP obligatorio","opciones":["TP4","TP1","TP2","TP3"]}]}$pea0$::jsonb, $pea0${"c1":["250","doscientas cincuenta"],"c2":["7","siete"],"c3":["TP4"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6294448a-c232-4098-8211-9a809261a666'::uuid and not public.pregunta_en_uso('6294448a-c232-4098-8211-9a809261a666'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('dfc17238-78c1-403f-8389-4a5b1ec88e86'::uuid, 'ordenar', $pea0$Un estudiante inscripto en Práctica Profesional pide que la Universidad le asigne la organización. Ordená.$pea0$, $pea0$El estado "Aprobado" no significa asignación. Las carreras de Ciencias de la Salud no usan Soy Siglo: todo lo gestiona su coordinador.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3bb632f1-0dc1-4192-845e-a33cac7a9c75'::uuid, 'clasificar', $pea0$¿Qué EFIP pide cada requisito?$pea0$, $pea0$El EFIP es solo para grado en ED y EDH. Sin EFIP I aprobado no puede cursar Seminario Final; el EFIP II es requisito para la defensa del TFG.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["EFIP I","EFIP II"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f71eeb6c-72a8-4d90-8832-a346fcc32cd2'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto de la Práctica Solidaria? Marcá todas las correctas.$pea0$, $pea0$La organización tiene que tener acción directa en derechos humanos, estructura mínima, 3 años de trayectoria y un tutor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('22e94293-6c9f-4957-8315-9f8ff47161bc'::uuid, 'formulario', $pea0$Práctica Profesional: la instancia organizacional. Completá.$pea0$, $pea0$Es obligatoria y cuatrimestral en todas las carreras de grado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Horas totales"},{"id":"c2","tipo":"select","etiqueta":"Horas semanales como máximo","opciones":["20 a 25","10","40"]},{"id":"c3","tipo":"select","etiqueta":"Quién supervisa","opciones":["Un tutor","El asesor del CAU","Nadie"]}]}$pea0$::jsonb, $pea0${"c1":["250","doscientas cincuenta"],"c2":["20 a 25"],"c3":["Un tutor"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '22e94293-6c9f-4957-8315-9f8ff47161bc'::uuid and not public.pregunta_en_uso('22e94293-6c9f-4957-8315-9f8ff47161bc'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('25f318f5-7d5f-4c41-88fd-cef2f16e96cd'::uuid, 'clasificar', $pea0$Práctica Profesional: ¿quién se ocupa de cada cosa?$pea0$, $pea0$Los dos tickets de la organización y del formulario tardan 3 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["El docente","SGEA","Inconveniente con organización Práctica Profesional","Problema con carga de formulario"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '25f318f5-7d5f-4c41-88fd-cef2f16e96cd'::uuid and not public.pregunta_en_uso('25f318f5-7d5f-4c41-88fd-cef2f16e96cd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '25f318f5-7d5f-4c41-88fd-cef2f16e96cd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dbed2669-187a-4438-8448-30a5894472a3'::uuid, $pea0$Dudas sobre un TP$pea0$, false, 1, null, null::int, $pea0$El docente$pea0$),
  ('e5694d48-8737-4762-8b4b-325458e8b5ac'::uuid, $pea0$Demora en la corrección o la nota$pea0$, false, 2, null, null::int, $pea0$SGEA$pea0$),
  ('03ee7530-13d6-4227-8f5d-6352c5a67a90'::uuid, $pea0$La organización no responde$pea0$, false, 3, null, null::int, $pea0$Inconveniente con organización Práctica Profesional$pea0$),
  ('7da637b7-fff1-4850-8710-ac31247fd738'::uuid, $pea0$Error al cargar un formulario en Soy Siglo$pea0$, false, 4, null, null::int, $pea0$Problema con carga de formulario$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('25f318f5-7d5f-4c41-88fd-cef2f16e96cd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7d89f766-aba9-46e3-831d-aded757abc94'::uuid, 'clasificar', $pea0$¿Usa Soy Siglo y va a los talleres?$pea0$, $pea0$Ciencias de la Salud (Nutrición, Psicología, Terapia Ocupacional y Kinesiología) lo gestiona todo con su coordinador de práctica.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7d89f766-aba9-46e3-831d-aded757abc94'::uuid and not public.pregunta_en_uso('7d89f766-aba9-46e3-831d-aded757abc94'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7d89f766-aba9-46e3-831d-aded757abc94'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4f492a94-1e45-42eb-891e-78638c38a038'::uuid, $pea0$Abogacía$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('d79e95ba-e915-4505-8aa5-70c3255e519c'::uuid, $pea0$Contador Público$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('cf95ab0b-423d-46e2-8315-3707f07d95c8'::uuid, $pea0$Nutrición$pea0$, false, 3, null, null::int, $pea0$No$pea0$),
  ('bd01ea48-ca89-494d-89fb-80fe23a713d8'::uuid, $pea0$Psicología$pea0$, false, 4, null, null::int, $pea0$No$pea0$),
  ('7647f62c-89e2-44a7-88b6-ff0d3b64f4f6'::uuid, $pea0$Kinesiología$pea0$, false, 5, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7d89f766-aba9-46e3-831d-aded757abc94'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b3587dc2-0200-4a1e-8c2f-9175d1d80e76'::uuid, 'formulario', $pea0$Pedir organización a la Universidad para Práctica Profesional. Completá.$pea0$, $pea0$Si rechaza la preasignada, tiene que proponer una propia aprobada antes del inicio, sin nuevas asignaciones.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Horas que tiene para completar el formulario después de inscribirse"},{"id":"c2","tipo":"select","etiqueta":"Si no lo completa","opciones":["La Universidad puede preasignarle una organización","Pierde la materia","Nada"]},{"id":"c3","tipo":"select","etiqueta":"Según qué se asigna","opciones":["La localidad del CAU","Su promedio","Su preferencia"]}]}$pea0$::jsonb, $pea0${"c1":["72","setenta y dos"],"c2":["La Universidad puede preasignarle una organización"],"c3":["La localidad del CAU"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b3587dc2-0200-4a1e-8c2f-9175d1d80e76'::uuid and not public.pregunta_en_uso('b3587dc2-0200-4a1e-8c2f-9175d1d80e76'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2cba48cf-e8b6-4250-8fea-69ae2e31ebe5'::uuid, 'opcion_multiple', $pea0$¿Qué organización puede proponer para Práctica Profesional? Marcá todas las correctas.$pea0$, $pea0$Tiene que estar registrada en ARCA y dar espacio y recursos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2cba48cf-e8b6-4250-8fea-69ae2e31ebe5'::uuid and not public.pregunta_en_uso('2cba48cf-e8b6-4250-8fea-69ae2e31ebe5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2cba48cf-e8b6-4250-8fea-69ae2e31ebe5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('48e3ad56-5864-46c2-8a4c-acd78639ac37'::uuid, $pea0$Donde trabaja, en un área distinta de la suya.$pea0$, true, 1, null, null::int, null),
  ('a04d1d59-0a3a-4df5-8ed5-63147bcb986f'::uuid, $pea0$Una organización propia o familiar, si el tutor no es familiar directo ni su superior.$pea0$, true, 2, null, null::int, null),
  ('bd72018c-7276-44da-8bf9-33fc5bd9ff75'::uuid, $pea0$Un profesional independiente registrado en ARCA.$pea0$, true, 3, null, null::int, null),
  ('d84a2a3e-9c3f-475c-8162-96b044331afa'::uuid, $pea0$Una organización sin tareas vinculadas con su carrera.$pea0$, false, 4, $pea0$Tiene que ofrecer tareas vinculadas con la carrera.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2cba48cf-e8b6-4250-8fea-69ae2e31ebe5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d63060ee-6675-4ea6-8c29-5f3cac118543'::uuid, 'clasificar', $pea0$Incompatibilidad de concurrencia en Práctica Profesional. ¿Aplica?$pea0$, $pea0$Si se aprueba, el docente le da en Canvas actividades simuladas equivalentes a 250 horas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Aplica","No aplica"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd63060ee-6675-4ea6-8c29-5f3cac118543'::uuid and not public.pregunta_en_uso('d63060ee-6675-4ea6-8c29-5f3cac118543'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd63060ee-6675-4ea6-8c29-5f3cac118543'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0879e6f3-48ca-41e2-819f-a4e45fb4be19'::uuid, $pea0$Empleado público con prohibición de trabajar fuera de su ámbito$pea0$, false, 1, null, null::int, $pea0$Aplica$pea0$),
  ('a1bd779a-691b-41c7-86fb-1c05468d5f2d'::uuid, $pea0$Persona privada de la libertad$pea0$, false, 2, null, null::int, $pea0$Aplica$pea0$),
  ('49a6feeb-de21-43fc-81a8-f85817decebc'::uuid, $pea0$Su horario laboral no le deja tiempo$pea0$, false, 3, null, null::int, $pea0$No aplica$pea0$),
  ('262e945b-3cfb-4d3e-8116-93dc9188edaf'::uuid, $pea0$Vive lejos de las organizaciones$pea0$, false, 4, null, null::int, $pea0$No aplica$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d63060ee-6675-4ea6-8c29-5f3cac118543'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5869cb9a-ebdf-46d6-8140-fe798ccdb029'::uuid, 'formulario', $pea0$Tutor de Práctica Profesional en Informática. Completá.$pea0$, $pea0$En Abogacía y Contador, el tutor tiene título de grado de la carrera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué título tiene que tener","opciones":["De grado de la carrera, o Ingeniero en Sistemas","Cualquier título","Ninguno"]},{"id":"c2","tipo":"select","etiqueta":"¿Lo adjunta?","opciones":["Sí","No"]}]}$pea0$::jsonb, $pea0${"c1":["De grado de la carrera, o Ingeniero en Sistemas"],"c2":["Sí"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5869cb9a-ebdf-46d6-8140-fe798ccdb029'::uuid and not public.pregunta_en_uso('5869cb9a-ebdf-46d6-8140-fe798ccdb029'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ee410e0c-862b-4ff9-8d74-466f80124d49'::uuid, 'opcion_multiple', $pea0$Un estudiante de Abogacía vive en el exterior. ¿Cómo hace la Práctica Profesional?$pea0$, $pea0$Otras carreras pueden pedir una organización virtual.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ee410e0c-862b-4ff9-8d74-466f80124d49'::uuid and not public.pregunta_en_uso('ee410e0c-862b-4ff9-8d74-466f80124d49'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ee410e0c-862b-4ff9-8d74-466f80124d49'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8215d89b-408a-48be-80a0-08d18b462a7e'::uuid, $pea0$Virtual, como cualquier extranjero.$pea0$, false, 1, $pea0$Abogacía y Contador la hacen presencial.$pea0$, null::int, null),
  ('d0cbea4e-36d8-487f-8a43-628b43f699fa'::uuid, $pea0$Presencial, sin excepción, en una organización de su país.$pea0$, true, 2, $pea0$Desde el extranjero también tiene que hacerla.$pea0$, null::int, null),
  ('ce694685-99df-4d9b-83e8-39e20350b7a4'::uuid, $pea0$Está eximido.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ee410e0c-862b-4ff9-8d74-466f80124d49'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e8a4f1a2-c409-47dc-8d69-d2d0aba60517'::uuid, 'opcion_multiple', $pea0$Un estudiante tuvo un accidente yendo a la organización de su práctica. ¿Qué hace?$pea0$, $pea0$El seguro rige desde el primer día de clases hasta el último del período.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e8a4f1a2-c409-47dc-8d69-d2d0aba60517'::uuid and not public.pregunta_en_uso('e8a4f1a2-c409-47dc-8d69-d2d0aba60517'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e8a4f1a2-c409-47dc-8d69-d2d0aba60517'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a2170641-1c0a-421e-8123-898c3fa6fd6a'::uuid, $pea0$Espera a que lo llame la aseguradora.$pea0$, false, 1, $pea0$Tiene que actuar él.$pea0$, null::int, null),
  ('62020b87-964b-452b-8a5e-32f14a295cf2'::uuid, $pea0$Va al centro médico más cercano y, dentro de las 72 horas, completa el formulario de reporte con los comprobantes de gastos.$pea0$, true, 2, $pea0$Está asegurado como inscripto.$pea0$, null::int, null),
  ('5a1ef458-bd01-4f31-8561-405f44bb2c8f'::uuid, $pea0$Carga un ticket a SGEA.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e8a4f1a2-c409-47dc-8d69-d2d0aba60517'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e9f4f849-1203-454e-8b0c-1f9115b0072f'::uuid, 'formulario', $pea0$Póliza del seguro de la práctica. Completá.$pea0$, $pea0$Si se demora más de 5 días hábiles, es un "Inconveniente con organización Práctica Profesional".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Quién la pide","opciones":["El estudiante, a la aseguradora","El asesor","La organización"]},{"id":"c2","tipo":"select","etiqueta":"Por dónde","opciones":["El formulario de La Nube","HubSpot","Canvas"]},{"id":"c3","tipo":"texto","etiqueta":"Días hábiles que tarda"}]}$pea0$::jsonb, $pea0${"c1":["El estudiante, a la aseguradora"],"c2":["El formulario de La Nube"],"c3":["5","cinco"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e9f4f849-1203-454e-8b0c-1f9115b0072f'::uuid and not public.pregunta_en_uso('e9f4f849-1203-454e-8b0c-1f9115b0072f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('157e690b-da09-43e0-8b3f-64e04218a358'::uuid, 'opcion_multiple', $pea0$Convenios de la práctica. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Si cambian datos de la organización o del tutor, los modifica la organización en su perfil.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '157e690b-da09-43e0-8b3f-64e04218a358'::uuid and not public.pregunta_en_uso('157e690b-da09-43e0-8b3f-64e04218a358'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '157e690b-da09-43e0-8b3f-64e04218a358'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('686d5f02-f02d-4521-84dd-3b2f1157d7b7'::uuid, $pea0$Se firman de forma digital en Soy Siglo.$pea0$, true, 1, null, null::int, null),
  ('96c08482-a2cd-41e4-88c1-819fb87afae3'::uuid, $pea0$El estudiante no firma ni presenta convenios.$pea0$, true, 2, null, null::int, null),
  ('fe528178-a2d5-4aa1-87c6-0f3bd22694fe'::uuid, $pea0$Desde 1-2026 no se aceptan PDF con firma manuscrita.$pea0$, true, 3, null, null::int, null),
  ('19977e65-98df-4a30-882b-b388e4350111'::uuid, $pea0$El estudiante descarga y firma el convenio anexo.$pea0$, false, 4, $pea0$Puede verlo en "Revisar", pero no lo firma.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('157e690b-da09-43e0-8b3f-64e04218a358'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2c706073-3d47-44c0-8037-78492dcef80d'::uuid, 'clasificar', $pea0$Soy Siglo: ¿qué significa cada estado de una propuesta?$pea0$, $pea0$La asignación se confirma con los datos de organización y tutor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["La Universidad aprobó y falta el tutor (50 %)","Aprobaron los dos (100 %)","Solo indica que se recibió","Más de 3 días sin revisión"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2c706073-3d47-44c0-8037-78492dcef80d'::uuid and not public.pregunta_en_uso('2c706073-3d47-44c0-8037-78492dcef80d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2c706073-3d47-44c0-8037-78492dcef80d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0dfc830f-a216-436b-8fc5-1ae06d9da8d5'::uuid, $pea0$"Aprobación pendiente"$pea0$, false, 1, null, null::int, $pea0$La Universidad aprobó y falta el tutor (50 %)$pea0$),
  ('83dc7217-199f-406a-8044-de860118bd99'::uuid, $pea0$"Aprobado" en una propuesta propia$pea0$, false, 2, null, null::int, $pea0$Aprobaron los dos (100 %)$pea0$),
  ('0f64f6d2-8dd7-476e-8d32-d3b0f696d2ea'::uuid, $pea0$"Aprobado" en un pedido de asignación$pea0$, false, 3, null, null::int, $pea0$Solo indica que se recibió$pea0$),
  ('b6d2fdae-df61-46af-8ab8-1f070300bb96'::uuid, $pea0$"Plazo vencido" en rojo$pea0$, false, 4, null, null::int, $pea0$Más de 3 días sin revisión$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2c706073-3d47-44c0-8037-78492dcef80d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('75c5ee45-aba8-442b-809b-cbae83685d14'::uuid, 'opcion_multiple', $pea0$¿Qué formularios ve el asesor en Soy Siglo?$pea0$, $pea0$Cada CAU ve a los inscriptos de su CAU; CASA ve a todos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '75c5ee45-aba8-442b-809b-cbae83685d14'::uuid and not public.pregunta_en_uso('75c5ee45-aba8-442b-809b-cbae83685d14'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '75c5ee45-aba8-442b-809b-cbae83685d14'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('54256817-67bc-4ceb-8b3a-711a592d7736'::uuid, $pea0$Todos, incluidos borradores y rechazados.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('3a54ce01-1af7-40e5-884b-4759a92a2ee4'::uuid, $pea0$Solo los Pendientes o Aprobados.$pea0$, true, 2, $pea0$No ve los rechazados ni los borradores.$pea0$, null::int, null),
  ('336efb26-d33d-42a4-8233-1d3fe9cb3743'::uuid, $pea0$Solo los aprobados.$pea0$, false, 3, $pea0$También los pendientes.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('75c5ee45-aba8-442b-809b-cbae83685d14'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('83bc330a-4306-4db8-8af3-d3dd718cb1fa'::uuid, 'formulario', $pea0$Organización para Práctica Solidaria. Completá.$pea0$, $pea0$Además, estructura mínima y un tutor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Años de trayectoria mínimos"},{"id":"c2","tipo":"select","etiqueta":"Tipo de acción","opciones":["Directa en derechos humanos","Comercial","Política"]},{"id":"c3","tipo":"select","etiqueta":"Si no tiene personería jurídica","opciones":["Se evalúa e informa el CUIL del referente","Se rechaza","Se acepta sin más"]}]}$pea0$::jsonb, $pea0${"c1":["3","tres"],"c2":["Directa en derechos humanos"],"c3":["Se evalúa e informa el CUIL del referente"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83bc330a-4306-4db8-8af3-d3dd718cb1fa'::uuid and not public.pregunta_en_uso('83bc330a-4306-4db8-8af3-d3dd718cb1fa'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ce089d3b-10dd-4e57-8214-97356794ead8'::uuid, 'clasificar', $pea0$Práctica Solidaria: ¿se aprueba la organización?$pea0$, $pea0$Donde trabaja solo sirve si la empresa tiene un área o proyecto de responsabilidad social o con grupos vulnerados.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Se aprueba","Se rechaza"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ce089d3b-10dd-4e57-8214-97356794ead8'::uuid and not public.pregunta_en_uso('ce089d3b-10dd-4e57-8214-97356794ead8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ce089d3b-10dd-4e57-8214-97356794ead8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('eeac66a6-6cff-4bfe-83ec-725d4e9064eb'::uuid, $pea0$Un comedor comunitario en actividad con 5 años$pea0$, false, 1, null, null::int, $pea0$Se aprueba$pea0$),
  ('cb6368ac-67c8-4d1e-8374-ac0724dc2382'::uuid, $pea0$Una protectora de animales$pea0$, false, 2, null, null::int, $pea0$Se rechaza$pea0$),
  ('429c7d50-a63a-4788-8bc8-30635cac3a3d'::uuid, $pea0$Una agrupación que busca influir en ideas políticas$pea0$, false, 3, null, null::int, $pea0$Se rechaza$pea0$),
  ('eec5efa0-1aca-4ad4-8bed-5cf939824889'::uuid, $pea0$Un centro de apoyo escolar con tutor y estructura mínima$pea0$, false, 4, null, null::int, $pea0$Se aprueba$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ce089d3b-10dd-4e57-8214-97356794ead8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ed153944-0a50-4579-8230-d00b8688c88d'::uuid, 'formulario', $pea0$Práctica Solidaria: pedido de asignación. Completá.$pea0$, $pea0$La asignación respeta la localidad del legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días hábiles sin asignación para cargar ticket"},{"id":"c2","tipo":"select","etiqueta":"¿Puede rechazar la organización asignada?","opciones":["No","Sí"]},{"id":"c3","tipo":"select","etiqueta":"Qué puede hacer en cambio","opciones":["Proponer una con \"Quiero proponer una Organización\"","Pedir otra asignación","Darse de baja"]}]}$pea0$::jsonb, $pea0${"c1":["10","diez"],"c2":["No"],"c3":["Proponer una con \"Quiero proponer una Organización\""]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ed153944-0a50-4579-8230-d00b8688c88d'::uuid and not public.pregunta_en_uso('ed153944-0a50-4579-8230-d00b8688c88d'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f9fbe32d-17e4-42e1-80d9-e5b929933dae'::uuid, 'clasificar', $pea0$Diferencias entre las dos prácticas.$pea0$, $pea0$En Solidaria la evaluación de desempeño va con el TP4 y no hay planilla de asistencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Solo Solidaria es sin costo","Solo Profesional","Solo Solidaria"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f9fbe32d-17e4-42e1-80d9-e5b929933dae'::uuid and not public.pregunta_en_uso('f9fbe32d-17e4-42e1-80d9-e5b929933dae'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f9fbe32d-17e4-42e1-80d9-e5b929933dae'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e4a8533d-92f3-4396-8075-3e791b33a6e2'::uuid, $pea0$Costo$pea0$, false, 1, null, null::int, $pea0$Solo Solidaria es sin costo$pea0$),
  ('b3dfd589-cdf6-45f5-86be-9a7d440e5123'::uuid, $pea0$Planilla de asistencia con el TP4$pea0$, false, 2, null, null::int, $pea0$Solo Profesional$pea0$),
  ('e3f37e2a-a649-4a0d-8a87-e65db7d8d2b0'::uuid, $pea0$250 horas$pea0$, false, 3, null, null::int, $pea0$Solo Profesional$pea0$),
  ('dfc8e96d-cf2c-451c-8909-df5a00cc997b'::uuid, $pea0$Encuentros por Teams en semanas 3, 6, 10 y 13$pea0$, false, 4, null, null::int, $pea0$Solo Solidaria$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f9fbe32d-17e4-42e1-80d9-e5b929933dae'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('246bb04b-bbb3-434d-87c2-b00c2fa55afa'::uuid, 'formulario', $pea0$EFIP I. Completá.$pea0$, $pea0$Las dos partes se aprueban en el mismo turno.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Veces que se puede rendir"},{"id":"c2","tipo":"select","etiqueta":"Partes si la carrera tiene idiomas","opciones":["Integración curricular y producción en idioma","Solo oral","Solo escrito"]},{"id":"c3","tipo":"select","etiqueta":"Si no aprueba","opciones":["Recursa el Módulo EFIP I o el Seminario de Práctica","Queda libre de la carrera","Rinde el EFIP II"]}]}$pea0$::jsonb, $pea0${"c1":["3","tres"],"c2":["Integración curricular y producción en idioma"],"c3":["Recursa el Módulo EFIP I o el Seminario de Práctica"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '246bb04b-bbb3-434d-87c2-b00c2fa55afa'::uuid and not public.pregunta_en_uso('246bb04b-bbb3-434d-87c2-b00c2fa55afa'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3bf2d845-9219-454d-8acc-93719bf01c65'::uuid, 'formulario', $pea0$Gestiones de EFIP. Completá.$pea0$, $pea0$Solo se deriva la inscripción si hay plan desactualizado, un error o no se puede ni por el estudiante ni con el botón del asesor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área de las derivaciones","opciones":["SAI","Sistema Q","SGEA"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo (días hábiles)"},{"id":"c3","tipo":"texto","etiqueta":"Anulación por excepción con al menos (días corridos antes)"}]}$pea0$::jsonb, $pea0${"c1":["SAI"],"c2":["3","tres"],"c3":["7","siete"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3bf2d845-9219-454d-8acc-93719bf01c65'::uuid and not public.pregunta_en_uso('3bf2d845-9219-454d-8acc-93719bf01c65'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('07b1618a-6251-441b-8d5c-a702dca137dd'::uuid, 'opcion_multiple', $pea0$¿Cuántas veces puede inscribirse al EFIP II?$pea0$, $pea0$Pide matrícula activa, Seminario Final regular y los créditos de electivas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '07b1618a-6251-441b-8d5c-a702dca137dd'::uuid and not public.pregunta_en_uso('07b1618a-6251-441b-8d5c-a702dca137dd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '07b1618a-6251-441b-8d5c-a702dca137dd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1876d8c4-79dd-45f1-80fe-cf351496bfe7'::uuid, $pea0$3 veces.$pea0$, false, 1, $pea0$Esa es la regla del EFIP I.$pea0$, null::int, null),
  ('3936a1f3-2059-4681-8589-7d1085a1cf0b'::uuid, $pea0$Las veces que quiera.$pea0$, true, 2, $pea0$Así está indicado.$pea0$, null::int, null),
  ('a2974dee-d78f-4074-87d6-cddb95c3291a'::uuid, $pea0$Una sola vez.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('07b1618a-6251-441b-8d5c-a702dca137dd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('89d053a2-aff8-4ad7-8280-d92303ab257b'::uuid, 'clasificar', $pea0$Eximición de idiomas: ¿qué exime cada certificado?$pea0$, $pea0$Antes de confirmar, preguntá qué certificado y qué versión rindió.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Placement test y niveles de inglés del plan","Solo el inglés del curso de ingreso","Portugués, por equivalencias"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '89d053a2-aff8-4ad7-8280-d92303ab257b'::uuid and not public.pregunta_en_uso('89d053a2-aff8-4ad7-8280-d92303ab257b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '89d053a2-aff8-4ad7-8280-d92303ab257b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d23eb74e-2afa-4cb6-890d-ba8257c4a932'::uuid, $pea0$Oxford University Press (B2)$pea0$, false, 1, null, null::int, $pea0$Placement test y niveles de inglés del plan$pea0$),
  ('72e4f8c7-73d3-405e-8f86-d196012c030b'::uuid, $pea0$Cambridge International (B2)$pea0$, false, 2, null, null::int, $pea0$Solo el inglés del curso de ingreso$pea0$),
  ('0f65226d-4dba-4cc2-82e9-e896f245eaa0'::uuid, $pea0$Celpe-Bras$pea0$, false, 3, null, null::int, $pea0$Portugués, por equivalencias$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('89d053a2-aff8-4ad7-8280-d92303ab257b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('200f3b6f-6090-46b1-8718-40e5746cd2c1'::uuid, 'opcion_multiple', $pea0$¿Qué certificados de inglés eximen, entre otros? Marcá todos los correctos.$pea0$, $pea0$Tiene que ser comprobable.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '200f3b6f-6090-46b1-8718-40e5746cd2c1'::uuid and not public.pregunta_en_uso('200f3b6f-6090-46b1-8718-40e5746cd2c1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '200f3b6f-6090-46b1-8718-40e5746cd2c1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c7933c17-f7f1-4e68-8ade-d56c4e1af5cd'::uuid, $pea0$FCE, CAE o CPE de Cambridge.$pea0$, true, 1, null, null::int, null),
  ('d90d0aae-9d23-4a6b-8218-c13638b9c8fa'::uuid, $pea0$TOEFL iBT con 60 o más.$pea0$, true, 2, null, null::int, null),
  ('97412bdb-42fc-4a3d-8ad9-63446e5f49d9'::uuid, $pea0$TOEIC con 600 o más.$pea0$, true, 3, null, null::int, null),
  ('2b05c22e-bfce-493f-8ef9-1522a9c253ef'::uuid, $pea0$TOEFL iBT con 45.$pea0$, false, 4, $pea0$Pide 60 o más.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('200f3b6f-6090-46b1-8718-40e5746cd2c1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2d4ef8c5-bbbf-4d8e-8e60-124e82218550'::uuid, 'opcion_multiple', $pea0$Un estudiante pregunta por qué no se ven los rechazados en Soy Siglo y quiere saber si el convenio marco lo tiene que mandar él. ¿Qué le decís?$pea0$, $pea0$Cuando la propuesta llega al 100 %, el sistema genera el Convenio Anexo dentro del formulario.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2d4ef8c5-bbbf-4d8e-8e60-124e82218550'::uuid and not public.pregunta_en_uso('2d4ef8c5-bbbf-4d8e-8e60-124e82218550'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2d4ef8c5-bbbf-4d8e-8e60-124e82218550'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b9086807-9847-4adf-8504-df4aa24f53b7'::uuid, $pea0$Que suba el convenio marco a Canvas.$pea0$, false, 1, $pea0$No lo ve ni lo gestiona.$pea0$, null::int, null),
  ('af9292f6-d436-4788-8186-41db0516c860'::uuid, $pea0$Que el convenio marco queda en el perfil de la organización y nadie tiene que gestionarlo.$pea0$, true, 2, $pea0$Los archivos no son instantáneos.$pea0$, null::int, null),
  ('f3e8a22f-fac6-45fa-8eaf-1eaf49e31a11'::uuid, $pea0$Que lo firme en el CAU.$pea0$, false, 3, $pea0$No firma.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2d4ef8c5-bbbf-4d8e-8e60-124e82218550'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('6fef7877-dabc-44ec-8784-6c125d5e3bfa'::uuid, $pea0$Examen final: Normas y acompañamiento$pea0$, 'integrador', '72e9fb9b-76fd-4d7e-80c5-9da430f7ba59'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('5cad4842-3013-45b3-84e0-5ef738056f14'::uuid, '6fef7877-dabc-44ec-8784-6c125d5e3bfa'::uuid, '72e9fb9b-76fd-4d7e-80c5-9da430f7ba59'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('f34cda32-7a97-43f6-8e90-fdfbc86aba50'::uuid, '6fef7877-dabc-44ec-8784-6c125d5e3bfa'::uuid, '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('0a47d7fc-724a-4f10-8529-5914dfdf3b92'::uuid, $pea0$Examen del módulo: Normas$pea0$, 'modulo', '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('121efd05-9e3f-4681-884a-dca0d1eeae80'::uuid, '6fef7877-dabc-44ec-8784-6c125d5e3bfa'::uuid, '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('16c38aa8-fce3-495a-820c-63ddfadb27bf'::uuid, $pea0$Examen del módulo: Acompañamiento$pea0$, 'modulo', '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene un 0 en un parcial que rindió hace tres días y no recibió nada. ¿Qué hacés?$pea0$, $pea0$Hay 10 días hábiles de auditoría y 7 para notificar; en ese lapso no se deriva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('93dac230-8b0b-4076-80f6-482a00722c4e'::uuid, 'opcion_multiple', $pea0$¿En qué instancia puede el estudiante ofrecer prueba?$pea0$, $pea0$El descargo es la única instancia para ofrecer prueba.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d2321667-0c37-4fad-87e7-cf111343f540'::uuid, 'opcion_multiple', $pea0$¿Qué consecuencia tiene un apercibimiento (falta grave)?$pea0$, $pea0$Falta grave: 0, materia libre y registro.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid, 'verdadero_falso', $pea0$El recurso jerárquico se ofrece de entrada a cualquier estudiante sancionado.$pea0$, $pea0$No se ofrece de entrada; solo se interviene si ya lo presentó.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid and not public.pregunta_en_uso('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7374d2d1-77bf-44c2-886f-9ce34458f0c4'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('36879f09-c572-4540-8b8d-b2941bef8881'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid, 'opcion_multiple', $pea0$Un estudiante copió más del 50 % de un TP. ¿Qué tipo de falta es?$pea0$, $pea0$Copia de más del 50 %: falta grave y materia libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d177e28f-f49c-4ed1-8036-c6ab9abe3302'::uuid, 'ordenar', $pea0$Ordená el procedimiento disciplinario después de un examen.$pea0$, $pea0$El descargo es la única instancia para ofrecer prueba y nunca se presenta por HubSpot. El Recurso Jerárquico no se ofrece de manera proactiva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0a1b8167-90e4-4b4d-82fe-ac5c5d01e969'::uuid, 'clasificar', $pea0$¿Qué sanción corresponde a cada falta?$pea0$, $pea0$Una falta leve es llamado de atención y 0; si se suma otra anomalía leve en el mismo examen, pasa a grave: apercibimiento, 0 y la materia queda Libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Llamado de atención","Apercibimiento"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b3338a11-78fc-443c-8840-f5ec1f7ac566'::uuid, 'opcion_multiple', $pea0$¿Qué es cierto del apercibimiento? Marcá todas las correctas.$pea0$, $pea0$El llamado de atención queda solo en el legajo; desde el apercibimiento, también en el analítico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e3613790-60a9-4006-8666-f795f88f2d46'::uuid, 'clasificar', $pea0$Según el Régimen General de Sanciones, ¿qué tipo de falta es cada conducta durante un examen online?$pea0$, $pea0$Las conductas que dificultan parcialmente el monitoreo son leves; la presencia de terceros, el uso de otros dispositivos o materiales y las ausencias largas son graves.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Leve","Grave"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e3613790-60a9-4006-8666-f795f88f2d46'::uuid and not public.pregunta_en_uso('e3613790-60a9-4006-8666-f795f88f2d46'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e3613790-60a9-4006-8666-f795f88f2d46'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b902a1a7-524a-4f49-84cf-d5070c0586b3'::uuid, $pea0$Leer en voz alta las consignas$pea0$, false, 1, null, null::int, $pea0$Leve$pea0$),
  ('910b9553-821b-4893-854f-071d676c6836'::uuid, $pea0$Usar el teclado una vez iniciado el examen$pea0$, false, 2, null, null::int, $pea0$Leve$pea0$),
  ('9eb08dba-eb18-4cb8-8180-262d6b4303cf'::uuid, $pea0$Que se escuche otra voz además de la del estudiante$pea0$, false, 3, null, null::int, $pea0$Grave$pea0$),
  ('83228e55-f65c-46a5-898f-43068525b57b'::uuid, $pea0$Ausentarse sin aviso más de 30 segundos$pea0$, false, 4, null, null::int, $pea0$Grave$pea0$),
  ('16da00d7-b9b3-403b-80f9-88f4aa8fc94f'::uuid, $pea0$Usar el celular o un reloj inteligente$pea0$, false, 5, null, null::int, $pea0$Grave$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e3613790-60a9-4006-8666-f795f88f2d46'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7f48376a-6a6f-4205-80d1-4ee0226c52e1'::uuid, 'clasificar', $pea0$¿Qué tipo de falta es cada conducta?$pea0$, $pea0$El reemplazo y la confección por terceros son muy graves; la falsificación de documentos es gravísima.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Muy grave","Gravísima","Grave","Leve"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7f48376a-6a6f-4205-80d1-4ee0226c52e1'::uuid and not public.pregunta_en_uso('7f48376a-6a6f-4205-80d1-4ee0226c52e1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7f48376a-6a6f-4205-80d1-4ee0226c52e1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ead9706b-fc10-4669-8155-9fcdab6d1f8e'::uuid, $pea0$Que otra persona rinda el examen por el estudiante$pea0$, false, 1, null, null::int, $pea0$Muy grave$pea0$),
  ('bfddf012-5db9-4c57-8465-a6c9ad08d57f'::uuid, $pea0$Encargar a un tercero el Trabajo Final de Graduación$pea0$, false, 2, null, null::int, $pea0$Muy grave$pea0$),
  ('a3dfabaf-b324-47bb-85a0-dc194bd63c60'::uuid, $pea0$Presentar documentación falsa para el ingreso$pea0$, false, 3, null, null::int, $pea0$Gravísima$pea0$),
  ('c79e706e-9c54-4389-8f65-3785c924122b'::uuid, $pea0$Sacar una captura de pantalla del examen$pea0$, false, 4, null, null::int, $pea0$Grave$pea0$),
  ('6e6c8135-18e5-420e-8a07-6895377846fc'::uuid, $pea0$Manipular el sistema de marcación de asistencia$pea0$, false, 5, null, null::int, $pea0$Leve$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7f48376a-6a6f-4205-80d1-4ee0226c52e1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('df353d67-8bf0-46a6-8ca4-ab7ad2061117'::uuid, 'clasificar', $pea0$Durante un examen, ¿es falta leve o grave cada situación con la cámara?$pea0$, $pea0$Lo que dificulta parcialmente es leve; lo que lo imposibilita por completo, o la presencia de otra persona por breve que sea, es grave.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Leve","Grave"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'df353d67-8bf0-46a6-8ca4-ab7ad2061117'::uuid and not public.pregunta_en_uso('df353d67-8bf0-46a6-8ca4-ab7ad2061117'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'df353d67-8bf0-46a6-8ca4-ab7ad2061117'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0bb4f471-6373-4ccd-84c8-6f5999d1d6db'::uuid, $pea0$La cámara no muestra el rostro completo y dificulta parcialmente el monitoreo$pea0$, false, 1, null, null::int, $pea0$Leve$pea0$),
  ('1a56e252-a75e-4bc1-8a4a-2e702e13d9f2'::uuid, $pea0$La cámara se apaga y el monitoreo queda totalmente imposibilitado$pea0$, false, 2, null, null::int, $pea0$Grave$pea0$),
  ('ff01f431-9c18-453d-866a-948e8b8d035c'::uuid, $pea0$Baja voluntariamente la iluminación del ambiente$pea0$, false, 3, null, null::int, $pea0$Leve$pea0$),
  ('993b8950-ef4d-4727-8021-7d11443d31e7'::uuid, $pea0$Se ve a otra persona en la habitación unos segundos$pea0$, false, 4, null, null::int, $pea0$Grave$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('df353d67-8bf0-46a6-8ca4-ab7ad2061117'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ee9b196c-82fe-434e-88db-014760a5fef4'::uuid, 'clasificar', $pea0$¿Qué sanción corresponde a cada nivel de plagio?$pea0$, $pea0$El plagio tiene su propia escala. Gravísimo es cuando el trabajo pertenece íntegramente a otro autor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Llamado de atención","Apercibimiento","Suspensión","Expulsión"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ee9b196c-82fe-434e-88db-014760a5fef4'::uuid and not public.pregunta_en_uso('ee9b196c-82fe-434e-88db-014760a5fef4'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ee9b196c-82fe-434e-88db-014760a5fef4'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('03125e72-d0d9-4e72-8dba-1cea6feca34f'::uuid, $pea0$Plagio leve$pea0$, false, 1, null, null::int, $pea0$Llamado de atención$pea0$),
  ('eec70148-6dbc-4dab-8b22-3d42574a9531'::uuid, $pea0$Plagio grave$pea0$, false, 2, null, null::int, $pea0$Apercibimiento$pea0$),
  ('2d95fdef-1170-4ae7-86fb-a4afe6cfe431'::uuid, $pea0$Plagio muy grave$pea0$, false, 3, null, null::int, $pea0$Suspensión$pea0$),
  ('f8b57334-f407-4998-8d66-5cd17bec240e'::uuid, $pea0$Plagio gravísimo$pea0$, false, 4, null, null::int, $pea0$Expulsión$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ee9b196c-82fe-434e-88db-014760a5fef4'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('84b4184a-1b44-4467-8466-631ee75b9563'::uuid, 'opcion_multiple', $pea0$Un trabajo tiene párrafos copiados sin citar y el estudiante usa esas ideas ajenas para expresar su propia postura. ¿Qué nivel de plagio es?$pea0$, $pea0$Todo trabajo se presenta con normas APA, versión 7. Omitir citas es plagio aunque sea por desconocimiento.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '84b4184a-1b44-4467-8466-631ee75b9563'::uuid and not public.pregunta_en_uso('84b4184a-1b44-4467-8466-631ee75b9563'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '84b4184a-1b44-4467-8466-631ee75b9563'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0c019b2b-96b4-475e-865c-129d017d2c09'::uuid, $pea0$Leve$pea0$, false, 1, $pea0$Leve es cuando los contenidos sin citar son aislados y no sustanciales.$pea0$, null::int, null),
  ('07a5071b-1248-4c91-85eb-45719dcc1a62'::uuid, $pea0$Grave$pea0$, true, 2, $pea0$Toma como propios razonamientos ajenos para su postura.$pea0$, null::int, null),
  ('1480a44b-e9bd-4522-8517-a7ad16e1c072'::uuid, $pea0$Gravísimo$pea0$, false, 3, $pea0$Gravísimo es cuando todo el trabajo es de otro autor.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('84b4184a-1b44-4467-8466-631ee75b9563'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9690ea31-9aee-43cd-830e-55b1df0183e7'::uuid, 'opcion_multiple', $pea0$Un estudiante que ya tiene firme un llamado de atención vuelve a cometer la misma falta leve. ¿Qué puede pasar?$pea0$, $pea0$Es reincidente quien, con una sanción firme en su legajo, comete una nueva falta.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9690ea31-9aee-43cd-830e-55b1df0183e7'::uuid and not public.pregunta_en_uso('9690ea31-9aee-43cd-830e-55b1df0183e7'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9690ea31-9aee-43cd-830e-55b1df0183e7'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d6157a26-80c6-415c-8595-11eddc716dc8'::uuid, $pea0$Se aplica otro llamado de atención, sin cambios.$pea0$, false, 1, $pea0$La reincidencia agrava.$pea0$, null::int, null),
  ('b233fa0e-ff96-4aea-87e3-2f85c0d83cb0'::uuid, $pea0$Puede tomarse como falta grave por reincidencia.$pea0$, true, 2, $pea0$Reincidir en una infracción castigada con sanción leve es falta grave.$pea0$, null::int, null),
  ('6f7bcbe0-4641-4459-8656-9b1253ae50f2'::uuid, $pea0$No se sanciona porque ya fue sancionado.$pea0$, false, 3, $pea0$Sí se sanciona.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9690ea31-9aee-43cd-830e-55b1df0183e7'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c653f6c1-6f96-4230-81de-ba68eb21b7e2'::uuid, 'formulario', $pea0$Una estudiante rindió un parcial el lunes. Completá los plazos del procedimiento disciplinario.$pea0$, $pea0$Los plazos son fatales: no tienen prórroga y se cuentan siempre en días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Días hábiles para auditar el examen"},{"id":"c2","tipo":"texto","etiqueta":"Días hábiles para notificar desde la auditoría"},{"id":"c3","tipo":"texto","etiqueta":"Días hábiles para presentar el descargo"},{"id":"c4","tipo":"texto","etiqueta":"Días hábiles para responder el descargo"}]}$pea0$::jsonb, $pea0${"c1":["10","diez"],"c2":["7","siete"],"c3":["5","cinco"],"c4":["7","siete"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c653f6c1-6f96-4230-81de-ba68eb21b7e2'::uuid and not public.pregunta_en_uso('c653f6c1-6f96-4230-81de-ba68eb21b7e2'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('11a7ab2d-925a-4081-8a37-018e3bac5a4c'::uuid, 'formulario', $pea0$Completá los recursos que puede presentar si no está de acuerdo con la resolución.$pea0$, $pea0$El Jerárquico se presenta en 10 días hábiles desde el link de la resolución que rechaza la reconsideración, y es la última instancia en la Universidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Primer recurso","opciones":["Reconsideración","Jerárquico","Revisión en Klarway"]},{"id":"c2","tipo":"select","etiqueta":"Quién lo resuelve","opciones":["SOA - Legalidad","El CAU","El docente de la materia"]},{"id":"c3","tipo":"texto","etiqueta":"Días hábiles para resolverlo"},{"id":"c4","tipo":"texto","etiqueta":"Días hábiles para resolver el Recurso Jerárquico"}]}$pea0$::jsonb, $pea0${"c1":["Reconsideración"],"c2":["SOA - Legalidad"],"c3":["10","diez"],"c4":["45","cuarenta y cinco"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '11a7ab2d-925a-4081-8a37-018e3bac5a4c'::uuid and not public.pregunta_en_uso('11a7ab2d-925a-4081-8a37-018e3bac5a4c'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1365a406-eaee-48f3-8029-ef7d352ce5a3'::uuid, 'ordenar', $pea0$Un estudiante dice que tiene un 0 y no sabe por qué. Ordená las validaciones antes de derivar "Consulta sanciones".$pea0$, $pea0$Si la notificación está en Tu Carpeta, no se deriva: se orienta al estudiante sobre esa comunicación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1365a406-eaee-48f3-8029-ef7d352ce5a3'::uuid and not public.pregunta_en_uso('1365a406-eaee-48f3-8029-ef7d352ce5a3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1365a406-eaee-48f3-8029-ef7d352ce5a3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b23cc771-9e6d-498b-88a9-3ca405bc0dc8'::uuid, $pea0$Confirmar que tiene calificación 0 y desconoce el motivo$pea0$, false, 1, null, 1::int, null),
  ('35c410c1-fc1a-42a4-808b-40315f6fffdf'::uuid, $pea0$Confirmar que no recibió la notificación en el correo registrado en el Portal$pea0$, false, 2, null, 2::int, null),
  ('c06c6d56-a3df-4a93-8685-1daf630522ab'::uuid, $pea0$Verificar que pasaron más de 7 días hábiles del plazo de notificación$pea0$, false, 3, null, 3::int, null),
  ('bb1846e3-9432-4257-8d55-d598c4dc7c1d'::uuid, $pea0$Revisar en Tu Carpeta que no exista una notificación emitida$pea0$, false, 4, null, 4::int, null),
  ('45467818-03c7-468a-8127-09eee02ebe27'::uuid, $pea0$Derivar a SOA - Legalidad como "Consulta sanciones"$pea0$, false, 5, null, 5::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1365a406-eaee-48f3-8029-ef7d352ce5a3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('770a42db-0bf0-4553-8e26-2ca9dbc2e84b'::uuid, 'opcion_multiple', $pea0$Un estudiante dice que no le llegó la notificación de su sanción. ¿Qué es correcto hacer? Marcá todas las correctas.$pea0$, $pea0$Solo se comparte el documento si sigue sin encontrarlo y está en la solapa "Firmados".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '770a42db-0bf0-4553-8e26-2ca9dbc2e84b'::uuid and not public.pregunta_en_uso('770a42db-0bf0-4553-8e26-2ca9dbc2e84b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '770a42db-0bf0-4553-8e26-2ca9dbc2e84b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3ca2ac3e-a211-4550-83a0-c4e3e70c05ee'::uuid, $pea0$Verificar que el correo registrado en SGU sea correcto.$pea0$, true, 1, null, null::int, null),
  ('15d6b659-d419-49bc-8040-e59add5e722a'::uuid, $pea0$Ver en Tu Carpeta a qué correo se envió la notificación.$pea0$, true, 2, null, null::int, null),
  ('d157baf3-c3b7-4ca1-8dd6-ce5a91ad95aa'::uuid, $pea0$Pedirle que revise la bandeja de entrada y el correo no deseado.$pea0$, true, 3, null, null::int, null),
  ('6620ff75-1d00-4cde-8843-91a5cceefa88'::uuid, $pea0$Compartirle el documento aunque esté "Pendiente de firma".$pea0$, false, 4, $pea0$Lo pendiente de firma no se comparte bajo ninguna circunstancia.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('770a42db-0bf0-4553-8e26-2ca9dbc2e84b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c55af4b6-7a32-4f9d-851d-f8fb85131625'::uuid, 'verdadero_falso', $pea0$Mientras corre el plazo de auditoría, si el estudiante ve que su nota cambió a 0, hay que derivar la consulta a SOA - Legalidad.$pea0$, $pea0$No se deriva: tiene que esperar la notificación formal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c55af4b6-7a32-4f9d-851d-f8fb85131625'::uuid and not public.pregunta_en_uso('c55af4b6-7a32-4f9d-851d-f8fb85131625'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c55af4b6-7a32-4f9d-851d-f8fb85131625'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e368219e-6d1f-43e5-868a-accc25ede3a0'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('3ed9fc2e-1c0d-4b2a-8474-ea57dc0773fc'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c55af4b6-7a32-4f9d-851d-f8fb85131625'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('397cff6f-5ae3-4321-8ad0-26c11f3e60f5'::uuid, 'verdadero_falso', $pea0$El descargo puede enviarse por HubSpot si el estudiante no encuentra el link de la notificación.$pea0$, $pea0$El descargo se presenta exclusivamente por el medio indicado en la notificación. No se reciben descargos por HubSpot ni otros canales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '397cff6f-5ae3-4321-8ad0-26c11f3e60f5'::uuid and not public.pregunta_en_uso('397cff6f-5ae3-4321-8ad0-26c11f3e60f5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '397cff6f-5ae3-4321-8ad0-26c11f3e60f5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('65ca9d68-e377-4d80-86ad-4c489b2b9d2d'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('9cd841ec-3a0a-4a5f-8921-6378cacf7341'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('397cff6f-5ae3-4321-8ad0-26c11f3e60f5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e1e87b91-d549-4b38-8d44-5afd8470d83d'::uuid, 'opcion_multiple', $pea0$Un estudiante consulta por el estado de un Recurso Jerárquico que presentó por el link. ¿Qué hacés?$pea0$, $pea0$El Recurso Jerárquico nunca se ofrece de manera proactiva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e1e87b91-d549-4b38-8d44-5afd8470d83d'::uuid and not public.pregunta_en_uso('e1e87b91-d549-4b38-8d44-5afd8470d83d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e1e87b91-d549-4b38-8d44-5afd8470d83d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f2283d71-0690-44bb-8e3f-642555699f98'::uuid, $pea0$Le explicás que no existe esa instancia.$pea0$, false, 1, $pea0$Sí existe y es la última.$pea0$, null::int, null),
  ('0822a543-f8a0-4d9e-82ba-157e36ba7cbe'::uuid, $pea0$Pedís la fecha en que lo presentó y derivás a SOA - Legalidad como "Recurso jerárquico".$pea0$, true, 2, $pea0$Se interviene cuando ya lo presentó y consulta por el estado.$pea0$, null::int, null),
  ('b60c1e20-fc1e-4f9e-8769-392dccb1a472'::uuid, $pea0$Lo derivás al CAU para que lo resuelva.$pea0$, false, 3, $pea0$Lo resuelve la Vicerrectora de Gestión Institucional.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e1e87b91-d549-4b38-8d44-5afd8470d83d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cf2bffb7-70f0-4035-858e-a0b268862505'::uuid, 'opcion_multiple', $pea0$Un estudiante que se presenta al concurso del Poder Judicial de Córdoba pide que le envíen su analítico al tribunal. ¿Qué le decís?$pea0$, $pea0$El analítico parcial le llega a su correo con firma digital y no se envía al Poder Judicial.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cf2bffb7-70f0-4035-858e-a0b268862505'::uuid and not public.pregunta_en_uso('cf2bffb7-70f0-4035-858e-a0b268862505'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cf2bffb7-70f0-4035-858e-a0b268862505'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8707d522-1ea4-453f-8387-0bc8adc6c1b8'::uuid, $pea0$Que cargás un ticket a Secretaría Académica.$pea0$, false, 1, $pea0$No corresponde generar casos por este motivo.$pea0$, null::int, null),
  ('2393d0b5-c08d-4f2c-8d57-e0f202be6388'::uuid, $pea0$Que el Poder Judicial lo pide directamente a Legalidad de la Universidad; si necesita acreditar estudios por otro motivo, puede pedir un analítico parcial.$pea0$, true, 2, $pea0$La gestión es institucional entre los dos organismos.$pea0$, null::int, null),
  ('05e2ab0e-30b7-4357-853c-bad647c63c3b'::uuid, $pea0$Que lo pida él por mail a SOA - Legalidad.$pea0$, false, 3, $pea0$El estudiante no puede pedir este trámite por sus medios.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cf2bffb7-70f0-4035-858e-a0b268862505'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1d3c0c4a-8290-4331-870c-d67d1ece928c'::uuid, 'opcion_multiple', $pea0$En un CAU, ¿quiénes pueden cargar el formulario de solicitud de sanción? Marcá todos los que pueden.$pea0$, $pea0$Se usa ante copias detectadas o alertadas por docentes, o si alguien rinde fuera de su sede o CAU cuando su modalidad lo exige.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1d3c0c4a-8290-4331-870c-d67d1ece928c'::uuid and not public.pregunta_en_uso('1d3c0c4a-8290-4331-870c-d67d1ece928c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1d3c0c4a-8290-4331-870c-d67d1ece928c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('230050d9-ae07-4d4f-808f-3b91b2f23b9b'::uuid, $pea0$Coordinadores$pea0$, true, 1, null, null::int, null),
  ('c9b6d5f8-f6a9-473e-829f-21fae6be5d08'::uuid, $pea0$TAP$pea0$, true, 2, null, null::int, null),
  ('e70d0c7e-790d-495b-8e25-c60915e96747'::uuid, $pea0$CEO$pea0$, true, 3, null, null::int, null),
  ('72d6b81d-0848-481b-8a79-bac9a8101f90'::uuid, $pea0$Cualquier estudiante que vio la copia$pea0$, false, 4, $pea0$Lo cargan las personas habilitadas del CAU o la sede.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1d3c0c4a-8290-4331-870c-d67d1ece928c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('65355750-932e-499b-8432-86d5b73b15f0'::uuid, 'opcion_multiple', $pea0$¿Qué implica una advertencia?$pea0$, $pea0$No pone 0, no cambia la condición y no registra sanción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '65355750-932e-499b-8432-86d5b73b15f0'::uuid and not public.pregunta_en_uso('65355750-932e-499b-8432-86d5b73b15f0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '65355750-932e-499b-8432-86d5b73b15f0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3a98b81b-d6a9-46b9-8af1-2ce367a5119d'::uuid, $pea0$Un 0 en la actividad.$pea0$, false, 1, $pea0$La advertencia no pone 0.$pea0$, null::int, null),
  ('133d61c2-767c-4892-8202-6992f0eee0d2'::uuid, $pea0$Un aviso preventivo, sin consecuencias académicas; si la conducta se repite, puede haber sanción.$pea0$, true, 2, $pea0$No es una sanción disciplinaria.$pea0$, null::int, null),
  ('8e96b19e-e27d-4af7-867f-42a63cd3da35'::uuid, $pea0$Quedar libre en la materia.$pea0$, false, 3, $pea0$No modifica la condición.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('65355750-932e-499b-8432-86d5b73b15f0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('06b03d80-8e47-459c-8666-92c40831174b'::uuid, 'formulario', $pea0$Completá lo que implica una suspensión.$pea0$, $pea0$Corresponde a una falta muy grave o a un plagio muy grave.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Calificación en la actividad"},{"id":"c2","tipo":"select","etiqueta":"Condición en la materia","opciones":["Libre","Regular","Sin cambios"]},{"id":"c3","tipo":"select","etiqueta":"Meses sin cursar ni rendir","opciones":["6 o 12","1 o 2","24"]}]}$pea0$::jsonb, $pea0${"c1":["0","cero"],"c2":["Libre"],"c3":["6 o 12"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '06b03d80-8e47-459c-8666-92c40831174b'::uuid and not public.pregunta_en_uso('06b03d80-8e47-459c-8666-92c40831174b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a07c8fbf-67fc-41d5-8a34-753cad200cec'::uuid, 'opcion_multiple', $pea0$La nota de un examen que rindió hoy, ¿es definitiva?$pea0$, $pea0$Si se detecta una irregularidad, la Universidad puede auditar exámenes anteriores, hasta 10 días hábiles hacia atrás.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a07c8fbf-67fc-41d5-8a34-753cad200cec'::uuid and not public.pregunta_en_uso('a07c8fbf-67fc-41d5-8a34-753cad200cec'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a07c8fbf-67fc-41d5-8a34-753cad200cec'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('91569fe9-7d31-4595-8031-3bc24311ecf4'::uuid, $pea0$Sí, apenas termina.$pea0$, false, 1, $pea0$Es provisoria.$pea0$, null::int, null),
  ('9268a712-e751-4a0c-80c3-8b0d5b9390ac'::uuid, $pea0$Es provisoria por 72 horas hábiles, sujeta a la auditoría; puede extenderse 48 horas hábiles en casos complejos.$pea0$, true, 2, $pea0$Así lo informa el aviso que ve en Klarway antes de rendir.$pea0$, null::int, null),
  ('aad8bce6-755a-41d7-820c-161dfcb637bc'::uuid, $pea0$Es provisoria por 30 días corridos.$pea0$, false, 3, $pea0$El plazo es en horas hábiles.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a07c8fbf-67fc-41d5-8a34-753cad200cec'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3c9c39de-f886-4050-87bd-e37bcf95e380'::uuid, 'opcion_multiple', $pea0$Según el aviso que ve en Klarway, ¿qué condiciones tiene que respetar durante el examen? Marcá todas las correctas.$pea0$, $pea0$El examen se graba y se audita.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3c9c39de-f886-4050-87bd-e37bcf95e380'::uuid and not public.pregunta_en_uso('3c9c39de-f886-4050-87bd-e37bcf95e380'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3c9c39de-f886-4050-87bd-e37bcf95e380'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a7a1f499-b5e3-4ef3-857c-79a3d4af458a'::uuid, $pea0$Solo puede tener el programa de la materia, sin anotaciones.$pea0$, true, 1, null, null::int, null),
  ('20150c14-54e5-43b2-8ecb-5d34756264b2'::uuid, $pea0$No puede manipular ningún dispositivo electrónico.$pea0$, true, 2, null, null::int, null),
  ('207913de-c0b9-4f8a-8917-2d46f95ae1e9'::uuid, $pea0$Solo puede tener abierta la pantalla del examen.$pea0$, true, 3, null, null::int, null),
  ('4892af31-d880-43f4-8c8f-e75bc31b3fca'::uuid, $pea0$Puede consultar sus apuntes si no habla con nadie.$pea0$, false, 4, $pea0$Usar libros, apuntes o resúmenes es falta grave.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3c9c39de-f886-4050-87bd-e37bcf95e380'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('79f26ac6-8399-4bc6-8acb-b3ffc90abc03'::uuid, 'opcion_multiple', $pea0$Una estudiante de ED rindió desde su casa un examen que su modalidad le pide rendir en el CAU. ¿Qué es?$pea0$, $pea0$Es una de las situaciones en las que el CAU puede cargar el formulario de solicitud de sanción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '79f26ac6-8399-4bc6-8acb-b3ffc90abc03'::uuid and not public.pregunta_en_uso('79f26ac6-8399-4bc6-8acb-b3ffc90abc03'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '79f26ac6-8399-4bc6-8acb-b3ffc90abc03'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('37fd3ebf-9de1-4956-8c50-ece491591e00'::uuid, $pea0$Una falta leve.$pea0$, true, 1, $pea0$Incumplir la obligación de rendir presencial en su sede o CAU, cuando la modalidad lo determina, es leve.$pea0$, null::int, null),
  ('df372bae-3e0f-4753-8b7e-442fa2e2da2a'::uuid, $pea0$Nada, porque aprobó.$pea0$, false, 2, $pea0$Igual es una falta.$pea0$, null::int, null),
  ('d88a20d9-4521-4d8c-83d2-2b5732e87691'::uuid, $pea0$Una falta gravísima.$pea0$, false, 3, $pea0$No está entre las gravísimas.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('79f26ac6-8399-4bc6-8acb-b3ffc90abc03'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a0c17ba5-4fe1-4798-8539-0ca9ed0fdcb5'::uuid, 'opcion_multiple', $pea0$Una sanción de apercibimiento por copiar un TP en más del 50 %. ¿Dónde queda registrada?$pea0$, $pea0$Además, pone 0 y la materia queda Libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a0c17ba5-4fe1-4798-8539-0ca9ed0fdcb5'::uuid and not public.pregunta_en_uso('a0c17ba5-4fe1-4798-8539-0ca9ed0fdcb5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a0c17ba5-4fe1-4798-8539-0ca9ed0fdcb5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f956c192-b1d4-4a3a-86d3-587b8c38e7e6'::uuid, $pea0$En ningún lado, solo pone 0.$pea0$, false, 1, $pea0$Eso no es el apercibimiento.$pea0$, null::int, null),
  ('57ef7642-9a84-450c-84fe-c304d784b1e6'::uuid, $pea0$En el certificado analítico.$pea0$, true, 2, $pea0$Todas las sanciones, salvo el llamado de atención, van al analítico.$pea0$, null::int, null),
  ('bfb78625-d107-4a88-896c-b6748d40f606'::uuid, $pea0$Solo en el aula de la materia.$pea0$, false, 3, $pea0$Queda registrada formalmente.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a0c17ba5-4fe1-4798-8539-0ca9ed0fdcb5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('62c6106f-1da5-45bb-8d21-96a9c6716798'::uuid, 'opcion_multiple', $pea0$¿Qué pasa con una expulsión?$pea0$, $pea0$Y una expulsión en otra universidad inhabilita para cursar, salvo resolución del Rectorado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '62c6106f-1da5-45bb-8d21-96a9c6716798'::uuid and not public.pregunta_en_uso('62c6106f-1da5-45bb-8d21-96a9c6716798'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '62c6106f-1da5-45bb-8d21-96a9c6716798'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dfaa8c2a-1930-4afe-88b4-c0cc0175e9b0'::uuid, $pea0$Se puede volver a inscribir al año siguiente.$pea0$, false, 1, $pea0$Es definitiva.$pea0$, null::int, null),
  ('975c7af3-c5ce-4d03-8a45-8db0ad7a309b'::uuid, $pea0$Pierde para siempre la condición de alumno y se comunica a todo el Sistema Universitario Nacional.$pea0$, true, 2, $pea0$Es la sanción por faltas gravísimas.$pea0$, null::int, null),
  ('0bb98d21-87db-43f1-81ca-e92516a3d0f9'::uuid, $pea0$Queda suspendido 12 meses.$pea0$, false, 3, $pea0$Eso es una suspensión.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('62c6106f-1da5-45bb-8d21-96a9c6716798'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('bee7c8ae-e8e0-469a-8610-5d04cfe678f5'::uuid, 'opcion_multiple', $pea0$En Tu Carpeta, ¿qué documentos podés compartir con un estudiante que no recibió el correo?$pea0$, $pea0$Los datos de acceso a Tu Carpeta son internos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'bee7c8ae-e8e0-469a-8610-5d04cfe678f5'::uuid and not public.pregunta_en_uso('bee7c8ae-e8e0-469a-8610-5d04cfe678f5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'bee7c8ae-e8e0-469a-8610-5d04cfe678f5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9001b26a-3882-4104-8196-a6561717056f'::uuid, $pea0$Todos, en cualquier estado.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('63eea1bf-ae85-47e0-8598-213b8583b610'::uuid, $pea0$Solo los que están en la solapa "Firmados", después de las validaciones.$pea0$, true, 2, $pea0$Lo pendiente de firma nunca se comparte.$pea0$, null::int, null),
  ('ccbbd9d2-b0a5-4066-8de5-11473d69a69b'::uuid, $pea0$Los "Pendientes de firma", si son de hace más de un mes.$pea0$, false, 3, $pea0$No importa la fecha de emisión.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('bee7c8ae-e8e0-469a-8610-5d04cfe678f5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ed0e46c3-f51a-4ffe-8b32-34e09c6db47c'::uuid, 'verdadero_falso', $pea0$La sanción puede aplicarse de forma provisoria mientras se tramita el expediente disciplinario.$pea0$, $pea0$La notificación de apertura informa la conducta observada y la sanción que correspondería si se aplica de manera definitiva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ed0e46c3-f51a-4ffe-8b32-34e09c6db47c'::uuid and not public.pregunta_en_uso('ed0e46c3-f51a-4ffe-8b32-34e09c6db47c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ed0e46c3-f51a-4ffe-8b32-34e09c6db47c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('edf281d2-0c46-478e-8f46-b8ebcd669653'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('e140af05-57c5-4748-8f39-9271b267d4a6'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ed0e46c3-f51a-4ffe-8b32-34e09c6db47c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid, 'opcion_multiple', $pea0$Una estudiante con discapacidad visual pide más tiempo en los exámenes por primera vez. ¿Qué hacés?$pea0$, $pea0$La primera vez: CUD en Digital Admin y derivación a Accesibilidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid, 'opcion_multiple', $pea0$Un estudiante con el check de discapacidad necesita más tiempo en su próximo final. ¿Cómo se pide?$pea0$, $pea0$Con el check, la extensión de tiempo de cada examen va a Sistema Q.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e42e25ac-5766-436e-86a1-453579d93d31'::uuid, 'verdadero_falso', $pea0$Los ajustes razonables pueden incluir recortar contenidos del programa.$pea0$, $pea0$Nunca se recortan contenidos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e42e25ac-5766-436e-86a1-453579d93d31'::uuid and not public.pregunta_en_uso('e42e25ac-5766-436e-86a1-453579d93d31'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e42e25ac-5766-436e-86a1-453579d93d31'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('85c2f910-831d-408c-8760-8fe5141a33ca'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('03a5169e-616f-46b0-823e-d0e135f0b025'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e42e25ac-5766-436e-86a1-453579d93d31'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid, 'opcion_multiple', $pea0$Un estudiante está muy angustiado con los finales. ¿A dónde lo orientás?$pea0$, $pea0$El Gabinete de Bienestar tiene encuentros individuales que se piden desde La Nube.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('093f3533-907c-4977-8804-5486999913e6'::uuid, 'opcion_multiple', $pea0$¿Cuál de estos ajustes existe para estudiantes con discapacidad?$pea0$, $pea0$Los ajustes incluyen hasta el 100 % más de tiempo y otros apoyos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('864fdae7-3345-483d-869f-b5e2757d0f54'::uuid, 'formulario', $pea0$Una estudiante con discapacidad pide un ajuste por primera vez. Completá.$pea0$, $pea0$Va con "Ajustes acordados por discapacidad", DNI, legajo, la solicitud detallada y el correo actualizado, porque el especialista la contacta por mail.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Dónde carga el CUD","opciones":["Digital Admin","HubSpot","Canvas"]},{"id":"c2","tipo":"select","etiqueta":"Área a la que derivás la primera solicitud","opciones":["Accesibilidad","Sistema Q","Gabinete de Bienestar","SGEA"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (horas hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Digital Admin"],"c2":["Accesibilidad"],"c3":["72","setenta y dos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '864fdae7-3345-483d-869f-b5e2757d0f54'::uuid and not public.pregunta_en_uso('864fdae7-3345-483d-869f-b5e2757d0f54'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('74fd73e9-7caf-405f-8db9-ee9bd3dbf77a'::uuid, 'clasificar', $pea0$¿Es un ajuste razonable que existe?$pea0$, $pea0$Tampoco se recortan contenidos ni se brinda apoyo terapéutico individual. Quien rinde con ajustes lo hace en la sede o CAU asignado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí existe","No existe"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('650f9839-49d5-435d-82e9-8eb91d41100e'::uuid, 'ordenar', $pea0$Una estudiante con discapacidad pide ajustes por primera vez. Ordená la gestión.$pea0$, $pea0$El especialista la contacta por correo. Plazo: 72 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '650f9839-49d5-435d-82e9-8eb91d41100e'::uuid and not public.pregunta_en_uso('650f9839-49d5-435d-82e9-8eb91d41100e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '650f9839-49d5-435d-82e9-8eb91d41100e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d30cc332-f7d9-4f8b-8a19-8bfb02678f97'::uuid, $pea0$Pedirle que cargue el CUD o el certificado en Digital Admin, con su etiqueta$pea0$, false, 1, null, 1::int, null),
  ('98837bce-7130-48bd-83a9-7d73927800d0'::uuid, $pea0$Verificar que esté en un único PDF con todas las hojas$pea0$, false, 2, null, 2::int, null),
  ('bb181d2e-215a-4767-897b-bd1560193c78'::uuid, $pea0$Verificar que su correo esté actualizado$pea0$, false, 3, null, 3::int, null),
  ('c1b3d357-cb48-4174-8c5d-94684ba36700'::uuid, $pea0$Derivar a Accesibilidad como "Ajustes acordados por discapacidad"$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('650f9839-49d5-435d-82e9-8eb91d41100e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7dd1843c-9c07-4fd6-8ca5-801f7a4513e1'::uuid, 'clasificar', $pea0$¿A qué área va cada pedido de un estudiante con discapacidad?$pea0$, $pea0$Con check, la extensión de tiempo va a Sistema Q. En Práctica Profesional se carga ticket y se avisa por correo a supervisión para que Empleabilidad intervenga con prioridad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Accesibilidad","Sistema Q","Práctica Profesional"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7dd1843c-9c07-4fd6-8ca5-801f7a4513e1'::uuid and not public.pregunta_en_uso('7dd1843c-9c07-4fd6-8ca5-801f7a4513e1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7dd1843c-9c07-4fd6-8ca5-801f7a4513e1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cd96d0fd-023a-495e-8e68-b746dd25563f'::uuid, $pea0$Primera solicitud de ajustes, con el CUD cargado$pea0$, false, 1, null, null::int, $pea0$Accesibilidad$pea0$),
  ('ed5324e6-bb46-4d5b-8d75-01d1ff4de175'::uuid, $pea0$Extensión de tiempo para un examen, con el check de discapacidad marcado$pea0$, false, 2, null, null::int, $pea0$Sistema Q$pea0$),
  ('e26b5c6a-73b1-4961-85ff-a0e2c211a88e'::uuid, $pea0$Sin check ni tickets previos, presenta un informe con diagnóstico$pea0$, false, 3, null, null::int, $pea0$Accesibilidad$pea0$),
  ('d2f20b4a-f400-4512-8f60-7a2403d9242a'::uuid, $pea0$Necesita intervención en su Práctica Profesional$pea0$, false, 4, null, null::int, $pea0$Práctica Profesional$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7dd1843c-9c07-4fd6-8ca5-801f7a4513e1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6f38c961-2498-4f45-8922-c914f81ad308'::uuid, 'formulario', $pea0$Un estudiante con el check de discapacidad pide extensión de tiempo para un final. Completá.$pea0$, $pea0$En la nota interna van DNI, legajo, fecha y tipo de examen, y materia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Sistema Q","Accesibilidad","SGEA","Gabinete de Bienestar"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Extensión de tiempo del examen – Discapacidad","Ajustes acordados por discapacidad","Reprogramación de exámenes"]},{"id":"c3","tipo":"texto","etiqueta":"Anticipación mínima (horas hábiles)"},{"id":"c4","tipo":"select","etiqueta":"Estado que tiene que tener la mesa del final","opciones":["Aceptada","Solicitada","No importa"]}]}$pea0$::jsonb, $pea0${"c1":["Sistema Q"],"c2":["Extensión de tiempo del examen – Discapacidad"],"c3":["72","setenta y dos"],"c4":["Aceptada"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6f38c961-2498-4f45-8922-c914f81ad308'::uuid and not public.pregunta_en_uso('6f38c961-2498-4f45-8922-c914f81ad308'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fa1a7761-0167-4fe1-8ff0-501af8af4b8a'::uuid, 'opcion_multiple', $pea0$¿Qué documento sirve para declarar una discapacidad? Marcá todos los que sirven.$pea0$, $pea0$El CUD es el documento oficial que acredita una discapacidad en Argentina.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fa1a7761-0167-4fe1-8ff0-501af8af4b8a'::uuid and not public.pregunta_en_uso('fa1a7761-0167-4fe1-8ff0-501af8af4b8a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fa1a7761-0167-4fe1-8ff0-501af8af4b8a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8e34cc7f-d400-43e2-8e93-d5f2bdd7d4b0'::uuid, $pea0$El Certificado Único de Discapacidad (CUD).$pea0$, true, 1, null, null::int, null),
  ('86572589-b677-45bb-810d-9ca7fa7c9abc'::uuid, $pea0$Un certificado emitido por un profesional idóneo.$pea0$, true, 2, null, null::int, null),
  ('5504a931-3d6e-44d7-8a02-72882d7de9dc'::uuid, $pea0$Una declaración jurada del estudiante.$pea0$, false, 3, $pea0$No está entre los documentos aceptados.$pea0$, null::int, null),
  ('d76223bf-dec0-4a15-8ef5-0a39b2fb1bb3'::uuid, $pea0$Una foto del CUD enviada por WhatsApp.$pea0$, false, 4, $pea0$Se carga únicamente en Digital Admin, en PDF.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fa1a7761-0167-4fe1-8ff0-501af8af4b8a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6ff8e990-d719-4ab6-8bb3-f6d3b12d5f7b'::uuid, 'opcion_multiple', $pea0$¿Qué datos lleva la derivación a Accesibilidad cuando no tiene el check? Marcá todos los que van.$pea0$, $pea0$Antes, le pedís el CUD, un certificado o un informe con diagnóstico.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6ff8e990-d719-4ab6-8bb3-f6d3b12d5f7b'::uuid and not public.pregunta_en_uso('6ff8e990-d719-4ab6-8bb3-f6d3b12d5f7b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6ff8e990-d719-4ab6-8bb3-f6d3b12d5f7b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('adb346b3-3183-427d-87d6-4afc4c62ee3b'::uuid, $pea0$DNI y legajo.$pea0$, true, 1, null, null::int, null),
  ('bbb9b0fb-c0c3-4674-8e39-f9158fae30ab'::uuid, $pea0$El tipo de discapacidad.$pea0$, true, 2, null, null::int, null),
  ('bb204c32-37dd-4a3d-88c4-9b0bada8f96e'::uuid, $pea0$La consulta o solicitud detallada.$pea0$, true, 3, null, null::int, null),
  ('00f2a4a0-94a7-467e-8b41-a31278a0395b'::uuid, $pea0$Dónde está cargado el CUD, o si prefiere no presentarlo.$pea0$, true, 4, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6ff8e990-d719-4ab6-8bb3-f6d3b12d5f7b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3299053a-2cbe-40b0-8b39-d11c422acf78'::uuid, 'clasificar', $pea0$¿Es un ajuste aprobado o algo que no se hace?$pea0$, $pea0$Los ajustes no recortan los contenidos de los programas ni reemplazan un tratamiento.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Ajuste aprobado","No se hace"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3299053a-2cbe-40b0-8b39-d11c422acf78'::uuid and not public.pregunta_en_uso('3299053a-2cbe-40b0-8b39-d11c422acf78'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3299053a-2cbe-40b0-8b39-d11c422acf78'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5a888d40-1ce7-4c26-8a65-8ed026e7e27b'::uuid, $pea0$Lupas y lectores de pantalla en exámenes$pea0$, false, 1, null, null::int, $pea0$Ajuste aprobado$pea0$),
  ('c3b78e4a-83b9-40b7-8ff4-dfe5ee32f53d'::uuid, $pea0$Subtitulado$pea0$, false, 2, null, null::int, $pea0$Ajuste aprobado$pea0$),
  ('802963a3-37ff-4d44-8c1d-c525419a6ead'::uuid, $pea0$Reasignación de fechas de exámenes$pea0$, false, 3, null, null::int, $pea0$Ajuste aprobado$pea0$),
  ('f1071e32-b0a6-4e16-8022-5067ceefa9f4'::uuid, $pea0$Digitalización de contenidos$pea0$, false, 4, null, null::int, $pea0$Ajuste aprobado$pea0$),
  ('93895920-dd94-4eb0-877e-55851ce058cb'::uuid, $pea0$Recortar contenidos del programa$pea0$, false, 5, null, null::int, $pea0$No se hace$pea0$),
  ('170e3153-2794-41d7-84f1-3a5d9222bd51'::uuid, $pea0$Apoyo terapéutico individual$pea0$, false, 6, null, null::int, $pea0$No se hace$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3299053a-2cbe-40b0-8b39-d11c422acf78'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('01736c0b-52db-42d4-8e16-5e8b15d5b79b'::uuid, 'formulario', $pea0$Completá el alcance de la extensión de tiempo.$pea0$, $pea0$Rinde acompañado por el personal que designe la Universidad, aunque curse EDH.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Hasta qué porcentaje del tiempo reglamentario"},{"id":"c2","tipo":"select","etiqueta":"Dónde rinde quien tiene ajustes razonables","opciones":["En su sede o CAU asignado","Desde su casa","Donde elija"]}]}$pea0$::jsonb, $pea0${"c1":["100","100 %","100%"],"c2":["En su sede o CAU asignado"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '01736c0b-52db-42d4-8e16-5e8b15d5b79b'::uuid and not public.pregunta_en_uso('01736c0b-52db-42d4-8e16-5e8b15d5b79b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5876e984-c2c9-4227-8bf2-857a88475d3c'::uuid, 'opcion_multiple', $pea0$Una estudiante de EDH con ajustes razonables quiere rendir desde su casa, como el resto de su modalidad. ¿Qué le decís?$pea0$, $pea0$Los ajustes se implementan en el lugar asignado, con acompañamiento.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5876e984-c2c9-4227-8bf2-857a88475d3c'::uuid and not public.pregunta_en_uso('5876e984-c2c9-4227-8bf2-857a88475d3c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5876e984-c2c9-4227-8bf2-857a88475d3c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('988979ee-87fa-41b6-8103-1a8167d1b0e5'::uuid, $pea0$Que puede, porque cursa EDH.$pea0$, false, 1, $pea0$Con ajustes, rinde en su sede o CAU.$pea0$, null::int, null),
  ('886df4b9-f3f8-4e9d-82a5-53e126522dc7'::uuid, $pea0$Que con ajustes razonables rinde obligatoriamente en su sede o CAU asignado.$pea0$, true, 2, $pea0$Así puede contar con el personal y los apoyos.$pea0$, null::int, null),
  ('6f2ae34a-fb42-463f-8939-9b2548897600'::uuid, $pea0$Que tiene que renunciar a los ajustes.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5876e984-c2c9-4227-8bf2-857a88475d3c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0f155ff6-dfc6-4510-8509-fdbadcc7c224'::uuid, 'opcion_multiple', $pea0$¿Qué es un ajuste razonable?$pea0$, $pea0$El Centro de Accesibilidad acompaña a los estudiantes y capacita a asesores y docentes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0f155ff6-dfc6-4510-8509-fdbadcc7c224'::uuid and not public.pregunta_en_uso('0f155ff6-dfc6-4510-8509-fdbadcc7c224'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0f155ff6-dfc6-4510-8509-fdbadcc7c224'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('961a3154-aece-49bf-8fbb-af03e8056eaa'::uuid, $pea0$Una excepción para aprobar con menos nota.$pea0$, false, 1, $pea0$No modifica los criterios de aprobación.$pea0$, null::int, null),
  ('de07e5f2-4b38-4ea2-85ce-2edfb1c44abd'::uuid, $pea0$Una adaptación necesaria para un caso particular, que no impone una carga desproporcionada y garantiza igualdad de condiciones.$pea0$, true, 2, $pea0$Es la definición que usa la Universidad.$pea0$, null::int, null),
  ('2b50dbf2-9154-4c8b-87c6-ea3093eefaaa'::uuid, $pea0$Un descuento en los aranceles.$pea0$, false, 3, $pea0$Eso es una beca o beneficio.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0f155ff6-dfc6-4510-8509-fdbadcc7c224'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3d051fd2-f57a-4e87-8088-365d645e3afa'::uuid, 'verdadero_falso', $pea0$El CUD se puede mandar por HubSpot para que lo cargue el asesor.$pea0$, $pea0$Se carga únicamente en Digital Admin, en un solo PDF.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3d051fd2-f57a-4e87-8088-365d645e3afa'::uuid and not public.pregunta_en_uso('3d051fd2-f57a-4e87-8088-365d645e3afa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3d051fd2-f57a-4e87-8088-365d645e3afa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c1fba4f7-3771-4037-8cec-2f034e701696'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('8ef3dda7-b647-445a-8473-8354a6067a24'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3d051fd2-f57a-4e87-8088-365d645e3afa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('842afca3-7595-48a4-8c75-4723f21e6e93'::uuid, 'verdadero_falso', $pea0$Si no quiere presentar el CUD, igual se puede derivar a Accesibilidad indicándolo en el ticket.$pea0$, $pea0$En la nota interna se indica dónde está cargado el CUD o si prefiere no presentarlo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '842afca3-7595-48a4-8c75-4723f21e6e93'::uuid and not public.pregunta_en_uso('842afca3-7595-48a4-8c75-4723f21e6e93'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '842afca3-7595-48a4-8c75-4723f21e6e93'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('25485ce8-bcfe-4892-8510-db344613ce4b'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('db7a41c4-3c66-485c-8d89-5ceb4cf12774'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('842afca3-7595-48a4-8c75-4723f21e6e93'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4d69b72f-f606-4e7c-8ecb-b5fe0f3763db'::uuid, 'opcion_multiple', $pea0$Una estudiante con CUD no puede asistir presencialmente a una organización para la Práctica Solidaria. ¿Qué puede hacer?$pea0$, $pea0$El resultado se comunica a través del docente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4d69b72f-f606-4e7c-8ecb-b5fe0f3763db'::uuid and not public.pregunta_en_uso('4d69b72f-f606-4e7c-8ecb-b5fe0f3763db'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4d69b72f-f606-4e7c-8ecb-b5fe0f3763db'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4a02928a-b072-4c7a-8e4f-cee9a0549d99'::uuid, $pea0$Nada: la práctica es presencial para todos.$pea0$, false, 1, $pea0$Hay una vía para su caso.$pea0$, null::int, null),
  ('0bda3c88-296d-4d9d-8948-63a2feea51eb'::uuid, $pea0$Cargar la incompatibilidad en Soy Siglo con su CUD para que la analice el Centro de Sustentabilidad Social.$pea0$, true, 2, $pea0$Aplica a personas con CUD que no pueden asistir presencialmente.$pea0$, null::int, null),
  ('500c2b7a-4b3e-4280-83ec-d79fcd64e95d'::uuid, $pea0$Pedir que le aprueben la materia.$pea0$, false, 3, $pea0$La incompatibilidad no aprueba la materia automáticamente.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4d69b72f-f606-4e7c-8ecb-b5fe0f3763db'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3dc43e9c-70f7-41ed-8fd2-46620002982b'::uuid, 'clasificar', $pea0$¿Qué ofrece el Gabinete de Bienestar?$pea0$, $pea0$Ofrece encuentros individuales de escucha, orientación y acompañamiento. Los contenidos de los programas no se recortan.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3dc43e9c-70f7-41ed-8fd2-46620002982b'::uuid and not public.pregunta_en_uso('3dc43e9c-70f7-41ed-8fd2-46620002982b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3dc43e9c-70f7-41ed-8fd2-46620002982b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('aa80c6aa-1526-4f8b-8d1c-6ef5cb65bb23'::uuid, $pea0$Organización del estudio$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('65c92ac5-8c84-4ca0-87d6-2b138e8bbeee'::uuid, $pea0$Manejo de las emociones antes de un examen$pea0$, false, 2, null, null::int, $pea0$Sí$pea0$),
  ('0e1b0b69-0675-4217-84f5-46a76bebbd66'::uuid, $pea0$Ciclo de preparación para el EFIP$pea0$, false, 3, null, null::int, $pea0$Sí$pea0$),
  ('ab0357f8-7d71-4a6e-8315-d9c5e4696dfc'::uuid, $pea0$Ciclo de preparación para la Defensa Oral$pea0$, false, 4, null, null::int, $pea0$Sí$pea0$),
  ('7d23663a-d127-485e-82fe-e38eed4adc57'::uuid, $pea0$Recortar contenidos del programa$pea0$, false, 5, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3dc43e9c-70f7-41ed-8fd2-46620002982b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cf7649d2-bed4-48de-805d-15a7c451c8de'::uuid, 'opcion_multiple', $pea0$¿Quiénes integran el Gabinete de Bienestar?$pea0$, $pea0$Es para estudiantes de todas las modalidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cf7649d2-bed4-48de-805d-15a7c451c8de'::uuid and not public.pregunta_en_uso('cf7649d2-bed4-48de-805d-15a7c451c8de'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cf7649d2-bed4-48de-805d-15a7c451c8de'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e2a84392-1d3c-4d13-877e-074876e03991'::uuid, $pea0$Docentes de cada materia.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('fae488d8-0e2c-4f19-8627-32d208d95d8a'::uuid, $pea0$Psicólogos y psicólogas egresados de Siglo 21.$pea0$, true, 2, $pea0$Trabajan en conjunto, con mirada técnica y cercana.$pea0$, null::int, null),
  ('a5c200b5-9b08-4f95-8ffa-3d3c0a5da1fc'::uuid, $pea0$Asesores del CAU.$pea0$, false, 3, $pea0$El asesor deriva, no integra el Gabinete.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cf7649d2-bed4-48de-805d-15a7c451c8de'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ba3c61fb-cc15-4a68-8a22-af26bdfe40ed'::uuid, 'opcion_multiple', $pea0$Un estudiante de ED dice que tiene mucha ansiedad con la Defensa Oral. ¿Qué le recomendás?$pea0$, $pea0$El ciclo incluye estructura y guion, práctica cronometrada, simulacros y manejo de la ansiedad y del diálogo interno.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ba3c61fb-cc15-4a68-8a22-af26bdfe40ed'::uuid and not public.pregunta_en_uso('ba3c61fb-cc15-4a68-8a22-af26bdfe40ed'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ba3c61fb-cc15-4a68-8a22-af26bdfe40ed'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5a29821d-b96e-4450-83ea-cb65a76a414d'::uuid, $pea0$Postergar la defensa sin fecha.$pea0$, false, 1, $pea0$La fecha pedida no se anula.$pea0$, null::int, null),
  ('e10f70eb-1ed2-4549-8c6d-11e052168486'::uuid, $pea0$El ciclo de preparación para la Defensa Oral del Gabinete de Bienestar.$pea0$, true, 2, $pea0$Trabaja la presentación y herramientas para la ansiedad.$pea0$, null::int, null),
  ('48a8ef6b-ded4-4969-86bf-ad66832c17b3'::uuid, $pea0$Pedir una defensa virtual.$pea0$, false, 3, $pea0$La virtual es solo para casos previstos con documentación.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ba3c61fb-cc15-4a68-8a22-af26bdfe40ed'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5270194f-9c9a-4757-84e2-9e3114b95994'::uuid, 'opcion_multiple', $pea0$¿Dónde pide un estudiante un encuentro individual con el Gabinete de Bienestar?$pea0$, $pea0$El asesor lo orienta a ese espacio.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5270194f-9c9a-4757-84e2-9e3114b95994'::uuid and not public.pregunta_en_uso('5270194f-9c9a-4757-84e2-9e3114b95994'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5270194f-9c9a-4757-84e2-9e3114b95994'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a30e68f9-c6b9-4eee-83dd-3311fd92f421'::uuid, $pea0$Por ticket de HubSpot a Accesibilidad.$pea0$, false, 1, $pea0$Es otra área.$pea0$, null::int, null),
  ('f19bc230-cf9c-43a2-81c9-56505a162393'::uuid, $pea0$En la sección del Gabinete de Bienestar en La Nube.$pea0$, true, 2, $pea0$Ahí solicita el turno.$pea0$, null::int, null),
  ('74d3ae97-41c3-49f6-8694-f68844c84a73'::uuid, $pea0$En el Portal, en Exámenes.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5270194f-9c9a-4757-84e2-9e3114b95994'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5c9dcabd-f7fb-4bb6-865d-fb95a7b05c9e'::uuid, 'verdadero_falso', $pea0$El Gabinete de Bienestar es solo para estudiantes de PD.$pea0$, $pea0$Es para todas las modalidades, también ED y EDH.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5c9dcabd-f7fb-4bb6-865d-fb95a7b05c9e'::uuid and not public.pregunta_en_uso('5c9dcabd-f7fb-4bb6-865d-fb95a7b05c9e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5c9dcabd-f7fb-4bb6-865d-fb95a7b05c9e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2d7572ba-8c65-4a13-8e1a-8bdd02a993b6'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('76aaaefd-9b86-4928-861d-91dbdbea44d7'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5c9dcabd-f7fb-4bb6-865d-fb95a7b05c9e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6a944cb6-7ab6-499d-8589-297f14f6d0ca'::uuid, 'opcion_multiple', $pea0$¿Qué trabaja el ciclo de preparación para la Defensa Oral? Marcá todas las correctas.$pea0$, $pea0$Integra herramientas técnicas y emocionales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6a944cb6-7ab6-499d-8589-297f14f6d0ca'::uuid and not public.pregunta_en_uso('6a944cb6-7ab6-499d-8589-297f14f6d0ca'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6a944cb6-7ab6-499d-8589-297f14f6d0ca'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ff50bf7b-db72-49f7-89a6-e0213d9edfae'::uuid, $pea0$La estructura y el guion de la presentación.$pea0$, true, 1, null, null::int, null),
  ('4bab9861-972f-4b1e-8964-aadbf8852829'::uuid, $pea0$Práctica cronometrada y simulacros con audiencia.$pea0$, true, 2, null, null::int, null),
  ('7d3163f4-1890-407d-840c-1b99e5e0f3a0'::uuid, $pea0$Herramientas para gestionar la ansiedad.$pea0$, true, 3, null, null::int, null),
  ('046ac48d-a7e7-4c5c-86e9-de56bed23b8d'::uuid, $pea0$La corrección del Trabajo Final.$pea0$, false, 4, $pea0$La corrección es de la CAE y el tutor.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6a944cb6-7ab6-499d-8589-297f14f6d0ca'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ae6f69f0-8ac8-46b5-8d7b-4f92ae627a56'::uuid, 'formulario', $pea0$Una estudiante pide por primera vez un intérprete de Lengua de Señas para sus exámenes. Completá.$pea0$, $pea0$El intérprete de Lengua de Señas Argentina está entre los ajustes aprobados.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Dónde carga su CUD","opciones":["Digital Admin","Canvas","Correo a Accesibilidad"]},{"id":"c2","tipo":"select","etiqueta":"Área","opciones":["Accesibilidad","Sistema Q","Gestiones N2"]},{"id":"c3","tipo":"select","etiqueta":"Tipificación","opciones":["Ajustes acordados por discapacidad","Extensión de tiempo del examen – Discapacidad","Error Plataformas"]}]}$pea0$::jsonb, $pea0${"c1":["Digital Admin"],"c2":["Accesibilidad"],"c3":["Ajustes acordados por discapacidad"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ae6f69f0-8ac8-46b5-8d7b-4f92ae627a56'::uuid and not public.pregunta_en_uso('ae6f69f0-8ac8-46b5-8d7b-4f92ae627a56'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('06867111-ce14-4fb2-8b1e-713a5f921f39'::uuid, 'opcion_multiple', $pea0$El estudiante ya tiene el check de discapacidad y pide un cambio en la modalidad de su EFIP. ¿Va a Sistema Q?$pea0$, $pea0$Los cambios en la modalidad de examen (EFIP y otros) están entre los ajustes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '06867111-ce14-4fb2-8b1e-713a5f921f39'::uuid and not public.pregunta_en_uso('06867111-ce14-4fb2-8b1e-713a5f921f39'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '06867111-ce14-4fb2-8b1e-713a5f921f39'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('6e8b2e34-14d4-4334-8044-2fecffbc534b'::uuid, $pea0$Sí, todo lo que tenga check va a Sistema Q.$pea0$, false, 1, $pea0$Sistema Q gestiona la extensión de tiempo.$pea0$, null::int, null),
  ('32d162c9-9b6f-4249-8d91-17e115fe8797'::uuid, $pea0$No, un cambio de modalidad de examen es un ajuste que gestiona Accesibilidad.$pea0$, true, 2, $pea0$A Sistema Q va la extensión de tiempo del examen.$pea0$, null::int, null),
  ('3d157c57-7486-4f5f-8448-2fc337858162'::uuid, $pea0$No se puede cambiar la modalidad del EFIP.$pea0$, false, 3, $pea0$Es uno de los ajustes aprobados.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('06867111-ce14-4fb2-8b1e-713a5f921f39'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('804b0e89-174c-44ce-85f0-8c680923ab9b'::uuid, 'opcion_multiple', $pea0$¿Qué es responsabilidad del asesor ante un estudiante con discapacidad? Marcá todas las correctas.$pea0$, $pea0$El especialista de Accesibilidad se contacta con el estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '804b0e89-174c-44ce-85f0-8c680923ab9b'::uuid and not public.pregunta_en_uso('804b0e89-174c-44ce-85f0-8c680923ab9b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '804b0e89-174c-44ce-85f0-8c680923ab9b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2b94683e-fc31-488b-8016-fc2d5510b02d'::uuid, $pea0$Verificar dónde está cargado el CUD.$pea0$, true, 1, null, null::int, null),
  ('01fb5e3a-04bc-49a7-8c22-55e111172baa'::uuid, $pea0$Verificar que el correo esté actualizado.$pea0$, true, 2, null, null::int, null),
  ('d9a284aa-a90f-4a0a-8847-8e424a06b7c7'::uuid, $pea0$Derivar al área correcta con la nota interna completa.$pea0$, true, 3, null, null::int, null),
  ('891dc5c7-3f7d-4bfe-86ad-4230b4978085'::uuid, $pea0$Decidir qué ajuste le corresponde.$pea0$, false, 4, $pea0$Lo define Accesibilidad.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('804b0e89-174c-44ce-85f0-8c680923ab9b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4615fbb9-2e69-4ba3-82b3-7dda8f6d6a5f'::uuid, 'opcion_multiple', $pea0$Un estudiante con CUD pide que le saquen una unidad del programa porque le cuesta. ¿Qué hacés?$pea0$, $pea0$También puede acercarse al Gabinete de Bienestar para organizar el estudio.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4615fbb9-2e69-4ba3-82b3-7dda8f6d6a5f'::uuid and not public.pregunta_en_uso('4615fbb9-2e69-4ba3-82b3-7dda8f6d6a5f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4615fbb9-2e69-4ba3-82b3-7dda8f6d6a5f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5e750d42-a839-4eec-8928-69504b7b2f0e'::uuid, $pea0$Derivar a Accesibilidad para recortar el programa.$pea0$, false, 1, $pea0$Los recortes de contenidos no se hacen ni se derivan.$pea0$, null::int, null),
  ('0938b0c1-1144-4647-8d16-e931ff931e1a'::uuid, $pea0$Explicarle que no se recortan contenidos y ofrecerle los apoyos que sí existen, como la interpretación de consignas o la digitalización de contenidos.$pea0$, true, 2, $pea0$Los ajustes adaptan el acceso, no el contenido.$pea0$, null::int, null),
  ('d03169ef-7259-4777-8146-f9d5c024ea04'::uuid, $pea0$Pedir una excepción al docente.$pea0$, false, 3, $pea0$No corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4615fbb9-2e69-4ba3-82b3-7dda8f6d6a5f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e890af71-3268-49f4-8eed-bf41a6f92632'::uuid, 'verdadero_falso', $pea0$La extensión de tiempo de un final se puede pedir aunque la mesa todavía no esté aceptada.$pea0$, $pea0$En finales se pide con la mesa ya aceptada y 72 horas hábiles de anticipación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e890af71-3268-49f4-8eed-bf41a6f92632'::uuid and not public.pregunta_en_uso('e890af71-3268-49f4-8eed-bf41a6f92632'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e890af71-3268-49f4-8eed-bf41a6f92632'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4f8538bc-e1ab-4f4f-856b-754622cf7858'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('8d2b8b5a-c1ad-4b18-85c9-f2e56f267b9b'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e890af71-3268-49f4-8eed-bf41a6f92632'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4cb1df3a-7578-484b-89dc-da5600c2f0b5'::uuid, 'opcion_multiple', $pea0$Un estudiante no tramitó el CUD pero tiene un certificado de un profesional idóneo. ¿Le sirve para declarar su discapacidad?$pea0$, $pea0$Va en un único PDF con todas las hojas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4cb1df3a-7578-484b-89dc-da5600c2f0b5'::uuid and not public.pregunta_en_uso('4cb1df3a-7578-484b-89dc-da5600c2f0b5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4cb1df3a-7578-484b-89dc-da5600c2f0b5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('74f2ba10-0a88-40e0-8875-3f508a8cebba'::uuid, $pea0$Sí: además del CUD, se acepta un certificado de un profesional idóneo.$pea0$, true, 1, $pea0$Se carga en Digital Admin como cualquier certificado.$pea0$, null::int, null),
  ('ede02925-969b-47c5-8679-4df69ec24733'::uuid, $pea0$No, solo vale el CUD.$pea0$, false, 2, $pea0$También vale el certificado de un profesional idóneo.$pea0$, null::int, null),
  ('6210a4e8-3ce5-4777-8c15-025f819557cb'::uuid, $pea0$Solo si lo legaliza en el CAU.$pea0$, false, 3, $pea0$No es un requisito que figure.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4cb1df3a-7578-484b-89dc-da5600c2f0b5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fc962dc0-a3a7-4908-86ac-6a4a9f714710'::uuid, 'clasificar', $pea0$Ordená por área: ¿quién se ocupa de cada cosa?$pea0$, $pea0$Cada área tiene su alcance: no se mezclan las derivaciones.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Gabinete de Bienestar","Accesibilidad","Sistema Q"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fc962dc0-a3a7-4908-86ac-6a4a9f714710'::uuid and not public.pregunta_en_uso('fc962dc0-a3a7-4908-86ac-6a4a9f714710'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fc962dc0-a3a7-4908-86ac-6a4a9f714710'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a4db1ad5-3726-465c-8ebe-b232747ce028'::uuid, $pea0$Acompañar la organización del estudio$pea0$, false, 1, null, null::int, $pea0$Gabinete de Bienestar$pea0$),
  ('fbc5ff62-f459-4f2c-8450-024d0db19101'::uuid, $pea0$Definir los ajustes razonables$pea0$, false, 2, null, null::int, $pea0$Accesibilidad$pea0$),
  ('7e28c223-d5d0-4c17-8887-574e71f300d2'::uuid, $pea0$Extender el tiempo de un examen con check$pea0$, false, 3, null, null::int, $pea0$Sistema Q$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fc962dc0-a3a7-4908-86ac-6a4a9f714710'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('234b9981-8660-448e-82da-180cd0ce03bb'::uuid, $pea0$Examen final: Plataformas del estudiante$pea0$, 'integrador', 'e53c3af0-f81a-4a01-8604-c2525d27d326'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('580f06ed-6819-4111-8814-46f2a3dae503'::uuid, '234b9981-8660-448e-82da-180cd0ce03bb'::uuid, 'e53c3af0-f81a-4a01-8604-c2525d27d326'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('c4486a79-176d-4297-8a74-f39959334e9c'::uuid, '234b9981-8660-448e-82da-180cd0ce03bb'::uuid, '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('c7e2e774-291b-49c2-86f9-9dab517eabe2'::uuid, $pea0$Examen del módulo: Portal y aula$pea0$, 'modulo', '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('5dba821e-ce69-400d-8cc9-37f6f30fac6d'::uuid, '234b9981-8660-448e-82da-180cd0ce03bb'::uuid, '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 25)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('ac1beccb-cebf-4908-8f12-279de83e6ba4'::uuid, $pea0$Examen del módulo: Exámenes online$pea0$, 'modulo', '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid, 'opcion_multiple', $pea0$Un estudiante de viaje ve "No tienes permiso para acceder a este recurso" en Canvas. ¿Qué le decís?$pea0$, $pea0$Ese mensaje lo genera Microsoft por inicios desde distintos lugares: se resuelve restableciendo la contraseña.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e0887aeb-6d69-41f5-800e-68df95974e39'::uuid, 'opcion_multiple', $pea0$Un estudiante no puede recuperar su contraseña. ¿Quién hace el recupero?$pea0$, $pea0$El recupero de contraseña lo hace siempre el estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid, 'opcion_multiple', $pea0$Una materia no aparece en Canvas: se inscribió hace un día y el cursado empezó. ¿Qué hacés?$pea0$, $pea0$Se deriva recién pasadas 72 horas desde la inscripción o el inicio del cursado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid, 'verdadero_falso', $pea0$En un TP autocorregible, entrar solo a mirar el TP no cambia la nota.$pea0$, $pea0$Cuenta como un nuevo intento: vale el último.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5fb30a34-20e3-4244-8811-f7a506438eea'::uuid and not public.pregunta_en_uso('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5fb30a34-20e3-4244-8811-f7a506438eea'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('91400bdc-8515-4d12-8215-109f71143741'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d797fbc6-39c0-4fec-82e0-c0931ec3de8b'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9b70690c-65c2-4859-87cd-02310092bdb1'::uuid, 'opcion_multiple', $pea0$Un estudiante no entra a eBook21 pero sí al Portal y a Canvas. ¿Qué corresponde?$pea0$, $pea0$Si solo falla eBook21, se pide el blanqueo de la biblioteca.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2ddbd302-6a0f-4cb9-8364-2390ccdf9d56'::uuid, 'ordenar', $pea0$Un estudiante no puede entrar a las plataformas. Ordená lo que hacés.$pea0$, $pea0$Si el correo figura con "-", se migra con el botón Migrar. Ante una caída masiva no se deriva: se espera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('615d1284-067c-42c7-863d-17c255801d23'::uuid, 'formulario', $pea0$Completá las reglas de la contraseña institucional.$pea0$, $pea0$Con 10 intentos fallidos en menos de 60 segundos se bloquea un minuto.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Mínimo de caracteres"},{"id":"c2","tipo":"texto","etiqueta":"Cuántos de los 4 tipos de caracteres necesita"},{"id":"c3","tipo":"select","etiqueta":"Qué hace el mensaje \"No tienes permiso para acceder a este recurso\"","opciones":["Se resuelve restableciendo la contraseña","Se deriva a SITA","Es una caída masiva"]}]}$pea0$::jsonb, $pea0${"c1":["8","ocho"],"c2":["3","tres"],"c3":["Se resuelve restableciendo la contraseña"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '615d1284-067c-42c7-863d-17c255801d23'::uuid and not public.pregunta_en_uso('615d1284-067c-42c7-863d-17c255801d23'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c12be4fa-7891-4297-89a5-fcf3d7aa35aa'::uuid, 'clasificar', $pea0$Nota de un TP autocorregible en MEC. ¿Se deriva o no?$pea0$, $pea0$En MEC vale el último intento, y entrar a mirar cuenta como intento. La derivación es "Carga de nota TP corrección automática".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Se deriva","No se deriva"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5cb1d46c-bf43-41ad-837e-95548c682959'::uuid, 'opcion_multiple', $pea0$Una materia no aparece en Canvas. ¿Qué verificás antes de derivar? Marcá todas las correctas.$pea0$, $pea0$Si se cumple todo, derivás "Descarga de materia en Nuevo SAM" con materia, comisión, fechas y captura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e4dbc96b-9576-46be-8630-330bbe58bfda'::uuid, 'formulario', $pea0$Completá los datos de acceso de un ingresante.$pea0$, $pea0$Que revise también el correo no deseado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Dominio del usuario institucional","opciones":["@soysiglo.21.edu.ar","@21.edu.ar","@gmail.com"]},{"id":"c2","tipo":"select","etiqueta":"Dónde le llegan los datos","opciones":["Al mail que informó al inscribirse","A su WhatsApp","Al CAU"]},{"id":"c3","tipo":"texto","etiqueta":"Demora máxima (horas hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["@soysiglo.21.edu.ar"],"c2":["Al mail que informó al inscribirse"],"c3":["48","cuarenta y ocho"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e4dbc96b-9576-46be-8630-330bbe58bfda'::uuid and not public.pregunta_en_uso('e4dbc96b-9576-46be-8630-330bbe58bfda'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('12935114-0aec-4398-899b-4ab799f5b99b'::uuid, 'clasificar', $pea0$Un estudiante no puede entrar. ¿Se deriva o no?$pea0$, $pea0$Con el "-" migrás con el botón Migrar; la contraseña la recupera el estudiante; ante una caída masiva se espera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["No se deriva","Se deriva"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '12935114-0aec-4398-899b-4ab799f5b99b'::uuid and not public.pregunta_en_uso('12935114-0aec-4398-899b-4ab799f5b99b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '12935114-0aec-4398-899b-4ab799f5b99b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d6c7e29c-def9-43b9-8c30-2e1b11bae5b6'::uuid, $pea0$Hay una caída masiva de todas las plataformas$pea0$, false, 1, null, null::int, $pea0$No se deriva$pea0$),
  ('f56ba7e0-041d-4498-84c1-1df05e60d145'::uuid, $pea0$En Perfil el correo institucional figura con un "-"$pea0$, false, 2, null, null::int, $pea0$No se deriva$pea0$),
  ('f466dc01-12d8-4add-89d8-eba8d7243c6f'::uuid, $pea0$Olvidó la contraseña$pea0$, false, 3, null, null::int, $pea0$No se deriva$pea0$),
  ('91e46c38-7eeb-48c2-83d7-898193e3f808'::uuid, $pea0$Probó todas las validaciones y sigue sin entrar a una plataforma$pea0$, false, 4, null, null::int, $pea0$Se deriva$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('12935114-0aec-4398-899b-4ab799f5b99b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4fc5aaa9-3d8e-4725-83fe-0cfde1a9c686'::uuid, 'opcion_multiple', $pea0$Un estudiante ve "No tienes permiso para acceder a este recurso". ¿Qué hacés?$pea0$, $pea0$El recupero lo hace siempre el estudiante, desde el recupero institucional.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4fc5aaa9-3d8e-4725-83fe-0cfde1a9c686'::uuid and not public.pregunta_en_uso('4fc5aaa9-3d8e-4725-83fe-0cfde1a9c686'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4fc5aaa9-3d8e-4725-83fe-0cfde1a9c686'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b4224cf6-abde-4ca1-8c91-b9ea8dfa6f0e'::uuid, $pea0$Derivás a SITA.$pea0$, false, 1, $pea0$No hace falta derivar.$pea0$, null::int, null),
  ('000bfaef-093a-4820-848a-ac32b364d051'::uuid, $pea0$Le explicás que lo genera Microsoft por inicios desde distintos lugares y que se resuelve restableciendo la contraseña.$pea0$, true, 2, $pea0$Es la solución indicada.$pea0$, null::int, null),
  ('e5bb794f-519e-4764-8b59-77e32fbd7996'::uuid, $pea0$Le decís que espere 24 horas.$pea0$, false, 3, $pea0$Se resuelve restableciendo la contraseña.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4fc5aaa9-3d8e-4725-83fe-0cfde1a9c686'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a096c5b2-833a-4be8-8797-4d29fc194142'::uuid, 'opcion_multiple', $pea0$¿Qué cumple una contraseña institucional válida? Marcá todas las correctas.$pea0$, $pea0$Con 10 intentos fallidos en menos de 60 segundos se bloquea un minuto.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a096c5b2-833a-4be8-8797-4d29fc194142'::uuid and not public.pregunta_en_uso('a096c5b2-833a-4be8-8797-4d29fc194142'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a096c5b2-833a-4be8-8797-4d29fc194142'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9ec49bcd-cd6d-45e4-8ce9-9c9afb88281c'::uuid, $pea0$Tiene entre 8 y 256 caracteres.$pea0$, true, 1, null, null::int, null),
  ('007fff22-fff1-41a2-81dd-9531c51794a9'::uuid, $pea0$Combina al menos 3 de 4 tipos: mayúsculas, minúsculas, números y especiales.$pea0$, true, 2, null, null::int, null),
  ('d56ecff3-187c-429f-8a79-f9903eb7244f'::uuid, $pea0$No incluye el nombre ni el correo.$pea0$, true, 3, null, null::int, null),
  ('a116eaa5-b7da-43e4-824f-8cc840a0d41f'::uuid, $pea0$Puede ser igual al DNI.$pea0$, false, 4, $pea0$Las reglas piden combinar tipos de caracteres.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a096c5b2-833a-4be8-8797-4d29fc194142'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('89f69c1f-11a5-47e9-84c3-0419f08acdb5'::uuid, 'opcion_multiple', $pea0$A un estudiante no le llega el correo para recuperar la contraseña. ¿Qué revisás primero?$pea0$, $pea0$Si el mail personal está viejo, la clave nueva nunca le va a llegar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '89f69c1f-11a5-47e9-84c3-0419f08acdb5'::uuid and not public.pregunta_en_uso('89f69c1f-11a5-47e9-84c3-0419f08acdb5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '89f69c1f-11a5-47e9-84c3-0419f08acdb5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2278d5e5-1e6b-4eb6-8bcb-6e7288a3cd2e'::uuid, $pea0$Su contraseña anterior.$pea0$, false, 1, $pea0$Nunca se pide la contraseña.$pea0$, null::int, null),
  ('6573d7eb-04f1-4be8-80ee-e8d039a7d43a'::uuid, $pea0$Que el correo personal registrado sea correcto y esté activo; con su consentimiento, podés cambiarlo.$pea0$, true, 2, $pea0$El enlace llega al mail personal registrado.$pea0$, null::int, null),
  ('d5c94de8-7ffb-4233-8a32-e44fc730d047'::uuid, $pea0$Que tenga Klarway instalado.$pea0$, false, 3, $pea0$No tiene relación.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('89f69c1f-11a5-47e9-84c3-0419f08acdb5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('91f3fe74-41b0-416d-83c1-f11b24ddef61'::uuid, 'formulario', $pea0$Completá la derivación "Error Plataformas". ¿Qué es obligatorio?$pea0$, $pea0$Nunca pidas ni anotes la contraseña del estudiante en un ticket.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué captura","opciones":["Captura del error","Foto del DNI","Ninguna"]},{"id":"c2","tipo":"select","etiqueta":"Qué más va","opciones":["Plataforma, descripción, validaciones hechas, DNI y legajo","Solo el legajo","La contraseña del estudiante"]}]}$pea0$::jsonb, $pea0${"c1":["Captura del error"],"c2":["Plataforma, descripción, validaciones hechas, DNI y legajo"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '91f3fe74-41b0-416d-83c1-f11b24ddef61'::uuid and not public.pregunta_en_uso('91f3fe74-41b0-416d-83c1-f11b24ddef61'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fd9c6c68-8546-4001-8237-c303bf1f9283'::uuid, 'ordenar', $pea0$Una materia no aparece en Canvas. Ordená lo que hacés.$pea0$, $pea0$Si no se cumple alguna condición, todavía no corresponde derivar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fd9c6c68-8546-4001-8237-c303bf1f9283'::uuid and not public.pregunta_en_uso('fd9c6c68-8546-4001-8237-c303bf1f9283'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fd9c6c68-8546-4001-8237-c303bf1f9283'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('3170597e-c639-4535-8afb-7fc9bf1125b9'::uuid, $pea0$Verificar que esté bien inscripto$pea0$, false, 1, null, 1::int, null),
  ('c7f6c2a2-930c-47c3-88ea-ac1d76094290'::uuid, $pea0$Verificar que el cursado haya empezado$pea0$, false, 2, null, 2::int, null),
  ('0a81322b-aa16-4343-84af-b816fe607028'::uuid, $pea0$Verificar que pasaron más de 72 horas desde la inscripción o el inicio$pea0$, false, 3, null, 3::int, null),
  ('ba74a47f-abb4-414f-8a37-fa70a771d598'::uuid, $pea0$Derivar "Descarga de materia en Nuevo SAM" con materia, comisión, fechas y captura$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fd9c6c68-8546-4001-8237-c303bf1f9283'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cf9d99ca-7e61-498d-84e1-28932f6628eb'::uuid, 'clasificar', $pea0$¿Qué derivación corresponde?$pea0$, $pea0$A Contenido se deriva solo cuando el material ya está en Canvas y no funciona o falta.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Error en contenido","Materias sin contenido","Descarga de materia en Nuevo SAM"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cf9d99ca-7e61-498d-84e1-28932f6628eb'::uuid and not public.pregunta_en_uso('cf9d99ca-7e61-498d-84e1-28932f6628eb'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'cf9d99ca-7e61-498d-84e1-28932f6628eb'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4957e550-a7e7-4681-8411-8805d0edaa43'::uuid, $pea0$El material está en Canvas pero el video no se reproduce$pea0$, false, 1, null, null::int, $pea0$Error en contenido$pea0$),
  ('6705320f-a6d3-4e19-855b-dfc46f0bc86f'::uuid, $pea0$Una materia vacía que no está en el listado de materias sin cápsula$pea0$, false, 2, null, null::int, $pea0$Materias sin contenido$pea0$),
  ('331af666-4ebc-4da9-808b-4234af026aa1'::uuid, $pea0$La materia no se descargó todavía en Canvas$pea0$, false, 3, null, null::int, $pea0$Descarga de materia en Nuevo SAM$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('cf9d99ca-7e61-498d-84e1-28932f6628eb'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ff45a19a-4e1b-4f7a-80b3-4302fa37c850'::uuid, 'opcion_multiple', $pea0$Principios Fundamentales de Derechos Reales no tiene actividades en Canvas. ¿Qué le decís?$pea0$, $pea0$Solo si la materia vacía no es de ese listado se deriva a Contenido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ff45a19a-4e1b-4f7a-80b3-4302fa37c850'::uuid and not public.pregunta_en_uso('ff45a19a-4e1b-4f7a-80b3-4302fa37c850'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ff45a19a-4e1b-4f7a-80b3-4302fa37c850'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('061e5499-b7f9-483b-87d9-62d77b69ddd0'::uuid, $pea0$Que derivás "Materias sin contenido".$pea0$, false, 1, $pea0$Es una de las materias sin cápsula a propósito.$pea0$, null::int, null),
  ('8bd87952-944c-4c46-81d2-9b51cec54f0e'::uuid, $pea0$Que figura Regular desde la inscripción, estudia con el programa y la bibliografía del tutor y se inscribe al final como en cualquier materia EDH.$pea0$, true, 2, $pea0$No tiene actividades ni parciales.$pea0$, null::int, null),
  ('c3cdbd2f-5929-4f11-849e-62ca6b5ef7a6'::uuid, $pea0$Que espere a que suban los parciales.$pea0$, false, 3, $pea0$No los tiene.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ff45a19a-4e1b-4f7a-80b3-4302fa37c850'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0daafbfa-8819-496e-8cf2-7d67110fc27e'::uuid, 'clasificar', $pea0$Nota de un TP autocorregible en MEC. ¿Se deriva o no?$pea0$, $pea0$Se deriva "Carga de nota TP corrección automática" solo si no volvió a entrar y la nota cambió, o si no pasó al Portal o al SGU en 24 horas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["No se deriva","Se deriva"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0daafbfa-8819-496e-8cf2-7d67110fc27e'::uuid and not public.pregunta_en_uso('0daafbfa-8819-496e-8cf2-7d67110fc27e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0daafbfa-8819-496e-8cf2-7d67110fc27e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('aa071783-6e82-402e-8e92-975ce9d56e65'::uuid, $pea0$Hizo varias versiones del TP y quedó la última$pea0$, false, 1, null, null::int, $pea0$No se deriva$pea0$),
  ('d3f348a1-e86c-4bc1-877b-ba551b16e4c6'::uuid, $pea0$Pide que no le descuenten los puntos por entrega tarde$pea0$, false, 2, null, null::int, $pea0$No se deriva$pea0$),
  ('84067ef6-2e0f-4053-885c-4f862636d0e1'::uuid, $pea0$Dejó el archivo como borrador sin tocar "Entregar tarea"$pea0$, false, 3, null, null::int, $pea0$No se deriva$pea0$),
  ('5f3143eb-2852-4a12-82b2-a5ea8c640baa'::uuid, $pea0$La nota está en Canvas pero no en el Portal pasadas 24 horas$pea0$, false, 4, null, null::int, $pea0$Se deriva$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0daafbfa-8819-496e-8cf2-7d67110fc27e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('41d4b737-1384-473a-8466-3094418a8a9f'::uuid, 'formulario', $pea0$Un estudiante entregó un TP de MEC dos días tarde y sacó 9 antes del descuento. Completá.$pea0$, $pea0$La demora nunca baja la nota de 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Puntos que se descuentan por día"},{"id":"c2","tipo":"texto","etiqueta":"Nota que le queda"}]}$pea0$::jsonb, $pea0${"c1":["5","cinco"],"c2":["5","cinco"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '41d4b737-1384-473a-8466-3094418a8a9f'::uuid and not public.pregunta_en_uso('41d4b737-1384-473a-8466-3094418a8a9f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b8f03269-0c30-4bcb-8ea2-351449d3e71a'::uuid, 'opcion_multiple', $pea0$Un estudiante entró al TP autocorregible solo para mirar sus respuestas y la nota bajó. ¿Qué pasó?$pea0$, $pea0$Si volvió a entrar, no se deriva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b8f03269-0c30-4bcb-8ea2-351449d3e71a'::uuid and not public.pregunta_en_uso('b8f03269-0c30-4bcb-8ea2-351449d3e71a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b8f03269-0c30-4bcb-8ea2-351449d3e71a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1630da21-7f8b-490b-84e3-fbf088e435ac'::uuid, $pea0$Un error del sistema que hay que derivar.$pea0$, false, 1, $pea0$No es un error.$pea0$, null::int, null),
  ('94219d9d-a81e-4dda-8e18-e0eababa4418'::uuid, $pea0$El sistema lo tomó como un nuevo intento y reemplazó la nota.$pea0$, true, 2, $pea0$En MEC vale el último intento.$pea0$, null::int, null),
  ('55d328a6-c7c3-4e5c-8d09-9d3b44cffeb6'::uuid, $pea0$El docente le cambió la nota.$pea0$, false, 3, $pea0$Es corrección automática.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b8f03269-0c30-4bcb-8ea2-351449d3e71a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('eba007c7-97c8-423b-8274-72910d095761'::uuid, 'clasificar', $pea0$eBook21: ¿qué derivación corresponde?$pea0$, $pea0$Si no entra a ninguna, recupera la contraseña institucional.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Blanqueo de Contraseña E-Book","Inconvenientes E-Book21","Solicitud de libro","No se deriva"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'eba007c7-97c8-423b-8274-72910d095761'::uuid and not public.pregunta_en_uso('eba007c7-97c8-423b-8274-72910d095761'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'eba007c7-97c8-423b-8274-72910d095761'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2fdd40fc-d814-40bb-88dd-4500a2659a74'::uuid, $pea0$Entra a todas las plataformas menos a eBook21$pea0$, false, 1, null, null::int, $pea0$Blanqueo de Contraseña E-Book$pea0$),
  ('d622eea5-8fa5-4817-85a4-719d916a02f1'::uuid, $pea0$Entra a eBook21 pero un libro no abre, tampoco desde el proveedor$pea0$, false, 2, null, null::int, $pea0$Inconvenientes E-Book21$pea0$),
  ('2e1ee940-8a56-4aaa-8d92-5815a5209856'::uuid, $pea0$El libro no está en el catálogo físico ni digital$pea0$, false, 3, null, null::int, $pea0$Solicitud de libro$pea0$),
  ('df25ce96-0a7c-432e-8d08-30dc136edd7a'::uuid, $pea0$No entra a ninguna plataforma$pea0$, false, 4, null, null::int, $pea0$No se deriva$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('eba007c7-97c8-423b-8274-72910d095761'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('39883490-de5a-4f21-80ce-3fdd7fe1b0af'::uuid, 'opcion_multiple', $pea0$¿En qué casos no se deriva un problema con un libro de eBook21? Marcá todos.$pea0$, $pea0$También si el libro está restringido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '39883490-de5a-4f21-80ce-3fdd7fe1b0af'::uuid and not public.pregunta_en_uso('39883490-de5a-4f21-80ce-3fdd7fe1b0af'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '39883490-de5a-4f21-80ce-3fdd7fe1b0af'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e628c520-0ad9-4edc-8b0b-b8822be74173'::uuid, $pea0$El libro es solo físico.$pea0$, true, 1, null, null::int, null),
  ('9982634b-252b-4366-821c-5a4e1d34a748'::uuid, $pea0$El préstamo venció.$pea0$, true, 2, null, null::int, null),
  ('98eed191-2646-4318-8058-9f2c548b6e64'::uuid, $pea0$Desde el proveedor el libro funciona.$pea0$, true, 3, null, null::int, null),
  ('ee881058-edc7-41c7-8e28-750cf1b26566'::uuid, $pea0$No abre ni desde eBook21 ni desde el proveedor.$pea0$, false, 4, $pea0$En ese caso sí se deriva "Inconvenientes E-Book21".$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('39883490-de5a-4f21-80ce-3fdd7fe1b0af'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3244ca4d-c714-4991-8880-87e9543ca171'::uuid, 'opcion_multiple', $pea0$Un estudiante pide el libre deuda de biblioteca para su visado. ¿Qué le decís?$pea0$, $pea0$Tarda alrededor de una semana.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3244ca4d-c714-4991-8880-87e9543ca171'::uuid and not public.pregunta_en_uso('3244ca4d-c714-4991-8880-87e9543ca171'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3244ca4d-c714-4991-8880-87e9543ca171'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('50b18187-6add-4994-857f-3df51e47bc5e'::uuid, $pea0$Que lo genera el asesor desde SGU.$pea0$, false, 1, $pea0$Se genera solo.$pea0$, null::int, null),
  ('efd4d8be-d156-4aed-8f17-1a0ef38ad98a'::uuid, $pea0$Que se genera solo al pedir el visado; si no se generó, lo pide por correo a Biblioteca o derivás.$pea0$, true, 2, $pea0$La derivación es "Baja administrativa por deuda en Biblioteca".$pea0$, null::int, null),
  ('e6a88c6d-df8e-4d1a-839e-a640179fbdfa'::uuid, $pea0$Que no hace falta para el visado.$pea0$, false, 3, $pea0$El visado de Biblioteca lo revisa.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3244ca4d-c714-4991-8880-87e9543ca171'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('34e33324-ba4c-4f4a-8c36-243930da39a8'::uuid, 'formulario', $pea0$Completá la "Solicitud de libro" que no está en el catálogo.$pea0$, $pea0$Lleva también el motivo del pedido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Datos del libro","opciones":["Título, autor, edición o ISBN","Solo el título","El precio"]},{"id":"c2","tipo":"select","etiqueta":"¿Garantiza que se incorpore?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["Título, autor, edición o ISBN"],"c2":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '34e33324-ba4c-4f4a-8c36-243930da39a8'::uuid and not public.pregunta_en_uso('34e33324-ba4c-4f4a-8c36-243930da39a8'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('281af89c-e516-4a00-887a-c4dcd1cf570a'::uuid, 'opcion_multiple', $pea0$¿Dónde están las materias, las actividades y el contacto con el docente?$pea0$, $pea0$Las dudas de contenido van al docente por la mensajería del Aula Virtual.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '281af89c-e516-4a00-887a-c4dcd1cf570a'::uuid and not public.pregunta_en_uso('281af89c-e516-4a00-887a-c4dcd1cf570a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '281af89c-e516-4a00-887a-c4dcd1cf570a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b3a44b3b-cf7b-4fb7-81fc-bcc5d2ce54c2'::uuid, $pea0$En el Portal de Estudiantes.$pea0$, false, 1, $pea0$El Portal es para gestiones, inscripciones y pagos.$pea0$, null::int, null),
  ('c08cc5f9-a142-4690-8856-92f39bf28b91'::uuid, $pea0$En el Aula Virtual, que es Canvas.$pea0$, true, 2, $pea0$Se entra eligiendo Soy Estudiante y la cuenta institucional.$pea0$, null::int, null),
  ('33e1a911-3b17-4759-878e-b734455caf8a'::uuid, $pea0$En La Nube.$pea0$, false, 3, $pea0$La Nube tiene información y recursos.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('281af89c-e516-4a00-887a-c4dcd1cf570a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('aad95b6d-1134-4e3b-882e-264bf7dd7c9b'::uuid, 'clasificar', $pea0$¿Dónde se hace cada cosa?$pea0$, $pea0$El Portal también muestra la carrera y el avance.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Portal de Estudiantes","Canvas","La Nube"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'aad95b6d-1134-4e3b-882e-264bf7dd7c9b'::uuid and not public.pregunta_en_uso('aad95b6d-1134-4e3b-882e-264bf7dd7c9b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'aad95b6d-1134-4e3b-882e-264bf7dd7c9b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1e4f083e-6d2d-44c5-8502-b4f8f8c45f0c'::uuid, $pea0$Inscribirse a materias y exámenes$pea0$, false, 1, null, null::int, $pea0$Portal de Estudiantes$pea0$),
  ('f5765b2f-a6c5-4fc8-804c-194faf19369c'::uuid, $pea0$Pagar por ePagos y usar el simulador$pea0$, false, 2, null, null::int, $pea0$Portal de Estudiantes$pea0$),
  ('5361c1e2-5faa-4db8-8ebf-89081042c065'::uuid, $pea0$Entregar actividades y escribirle al docente$pea0$, false, 3, null, null::int, $pea0$Canvas$pea0$),
  ('42c2d2e7-9229-4ad2-898d-8d89b6e8c33c'::uuid, $pea0$Ver los manuales de las plataformas$pea0$, false, 4, null, null::int, $pea0$La Nube$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('aad95b6d-1134-4e3b-882e-264bf7dd7c9b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3819c393-264f-4cc9-86de-65a5058d1da8'::uuid, 'verdadero_falso', $pea0$El simulador de pagos del Portal da un importe definitivo.$pea0$, $pea0$Es estimativo: vale 24 horas y los descuentos y becas pueden variar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3819c393-264f-4cc9-86de-65a5058d1da8'::uuid and not public.pregunta_en_uso('3819c393-264f-4cc9-86de-65a5058d1da8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3819c393-264f-4cc9-86de-65a5058d1da8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('39e0c3b6-a8ad-4074-8c2b-136fc1237da1'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('f369d521-e82d-4d62-8c71-044ad0d042bf'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3819c393-264f-4cc9-86de-65a5058d1da8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a01d92dd-2a57-4648-8ce4-e19b61fe0eb8'::uuid, 'opcion_multiple', $pea0$Para recuperar la contraseña de Canvas, ¿cómo escribe su usuario?$pea0$, $pea0$La clave nueva llega al mail personal registrado en el Portal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a01d92dd-2a57-4648-8ce4-e19b61fe0eb8'::uuid and not public.pregunta_en_uso('a01d92dd-2a57-4648-8ce4-e19b61fe0eb8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a01d92dd-2a57-4648-8ce4-e19b61fe0eb8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f9b20b23-b46d-4756-8daa-dbf529f10e39'::uuid, $pea0$Con @soysiglo.21.edu.ar.$pea0$, false, 1, $pea0$Va sin el dominio.$pea0$, null::int, null),
  ('b7663697-8c73-45d2-840e-cf406e30353f'::uuid, $pea0$Sin @soysiglo.21.edu.ar.$pea0$, true, 2, $pea0$Así lo pide el enlace de recuperación.$pea0$, null::int, null),
  ('163dbf63-6b23-4d4e-8ce1-c0806dc3902a'::uuid, $pea0$Con su DNI.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a01d92dd-2a57-4648-8ce4-e19b61fe0eb8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('62b0f606-7a59-40d9-8b9e-b4fe77fd524a'::uuid, 'opcion_multiple', $pea0$En una cátedra piloto hay un Tutor 24x7 con IA en Canvas y el estudiante tiene dudas sobre cómo usarlo. ¿A quién consulta?$pea0$, $pea0$Es parte de algunas cátedras piloto.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '62b0f606-7a59-40d9-8b9e-b4fe77fd524a'::uuid and not public.pregunta_en_uso('62b0f606-7a59-40d9-8b9e-b4fe77fd524a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '62b0f606-7a59-40d9-8b9e-b4fe77fd524a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('41599734-2012-4944-8a4a-05c8916deb83'::uuid, $pea0$Al CAU por HubSpot.$pea0$, false, 1, $pea0$No es una derivación.$pea0$, null::int, null),
  ('86a1780f-d586-4d78-8591-fbb0286a494d'::uuid, $pea0$Al docente, por la mensajería de Canvas.$pea0$, true, 2, $pea0$Las dudas sobre el tutor se consultan al docente.$pea0$, null::int, null),
  ('85a90de0-7ebc-4bad-8b9f-62170de8f0cb'::uuid, $pea0$A SITA.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('62b0f606-7a59-40d9-8b9e-b4fe77fd524a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d4b93b04-87bb-4bc7-8e8d-eada4f149e34'::uuid, 'opcion_multiple', $pea0$Antes de derivar un error de acceso, ¿qué le pedís que pruebe? Marcá todas.$pea0$, $pea0$Si sigue sin entrar, derivás "Error Plataformas".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd4b93b04-87bb-4bc7-8e8d-eada4f149e34'::uuid and not public.pregunta_en_uso('d4b93b04-87bb-4bc7-8e8d-eada4f149e34'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd4b93b04-87bb-4bc7-8e8d-eada4f149e34'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a36139fa-3543-4041-8d7d-b466946c12e6'::uuid, $pea0$Una ventana de incógnito.$pea0$, true, 1, null, null::int, null),
  ('fe9bb5c4-9caf-4e45-8363-8ea6b66ccfac'::uuid, $pea0$Borrar caché y cookies.$pea0$, true, 2, null, null::int, null),
  ('7b2d6985-0692-4a48-831c-81888278b5da'::uuid, $pea0$Una computadora, si probó desde la App.$pea0$, true, 3, null, null::int, null),
  ('35f2bcb5-462b-4f44-8031-2f264c613b1b'::uuid, $pea0$Desinstalar Klarway.$pea0$, false, 4, $pea0$No tiene relación.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d4b93b04-87bb-4bc7-8e8d-eada4f149e34'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7e81ccba-be54-41d6-87de-c52e2f11d3e8'::uuid, 'opcion_multiple', $pea0$Un egresado necesita las imágenes digitales del título. ¿Cómo se piden?$pea0$, $pea0$Este pedido no tiene relación con las plataformas de cursado: va a Operación Títulos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7e81ccba-be54-41d6-87de-c52e2f11d3e8'::uuid and not public.pregunta_en_uso('7e81ccba-be54-41d6-87de-c52e2f11d3e8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7e81ccba-be54-41d6-87de-c52e2f11d3e8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2af9a612-b027-4f40-87c6-3438e5a66335'::uuid, $pea0$Por eBook21.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('ddd9bc82-6cc8-4e1a-8ab6-16b5f4220754'::uuid, $pea0$Antes del envío, a Operación Títulos como "Estado de Título".$pea0$, true, 2, $pea0$Así se piden las imágenes.$pea0$, null::int, null),
  ('bbf153b5-5f99-4d3d-8615-3ffa9e276c02'::uuid, $pea0$Por Canvas.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7e81ccba-be54-41d6-87de-c52e2f11d3e8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('270b7328-cf9e-453a-8354-1a680f15951b'::uuid, 'opcion_multiple', $pea0$Una estudiante rinde mañana y no se registró en Klarway. ¿Qué le decís?$pea0$, $pea0$Klarway se usa en PC o Mac y el registro tarda hasta 24 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fdb58703-be37-4941-8ae1-b57fe0260743'::uuid, 'opcion_multiple', $pea0$Un estudiante de ED no se inscribió al parcial en el plazo. ¿Qué pasa?$pea0$, $pea0$Fuera de plazo, el sistema asigna una fecha automáticamente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid, 'verdadero_falso', $pea0$Desde la primera semana se puede inscribir a los dos parciales.$pea0$, $pea0$No hace falta esperar a rendir el primero.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid and not public.pregunta_en_uso('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('412116b4-63e7-4fb1-8ffd-1abbede32a0a'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('08c7023e-43da-4291-85f3-1928e94d16bb'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid, 'opcion_multiple', $pea0$Durante un examen online algo falla. ¿Qué tiene que hacer el estudiante?$pea0$, $pea0$Si algo falla, captura con fecha y hora.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid, 'opcion_multiple', $pea0$¿Qué hace falta durante el examen en Klarway?$pea0$, $pea0$Klarway pide programas cerrados, rostro validado, buena luz y micrófono encendido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2ce1a058-7c43-4548-89c7-e76444d9d210'::uuid, 'ordenar', $pea0$Ordená lo que hace el estudiante el día del examen en Klarway.$pea0$, $pea0$Antes, se registró una vez con DNI o pasaporte; el registro se valida en hasta 24 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4e157bc9-6ee0-4907-8578-ad4910ff4070'::uuid, 'formulario', $pea0$Klarway falla mientras un estudiante rinde desde su casa. Completá.$pea0$, $pea0$También puede contactar a su CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué tiene que sacar","opciones":["Una captura del error con fecha y hora visibles","Una foto del DNI","Nada"]},{"id":"c2","tipo":"select","etiqueta":"Por dónde la envía","opciones":["Consulta Alumnos, Área Tecnológica, Sistema de Examen","El chat del docente","Un correo a Biblioteca"]}]}$pea0$::jsonb, $pea0${"c1":["Una captura del error con fecha y hora visibles"],"c2":["Consulta Alumnos, Área Tecnológica, Sistema de Examen"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4e157bc9-6ee0-4907-8578-ad4910ff4070'::uuid and not public.pregunta_en_uso('4e157bc9-6ee0-4907-8578-ad4910ff4070'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('495148c4-945d-42c0-8fd1-6f4caad1d50f'::uuid, 'ordenar', $pea0$Ordená cómo se inscribe un estudiante de ED a un final desde el Portal.$pea0$, $pea0$El final se pide con al menos 4 días corridos de anticipación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '495148c4-945d-42c0-8fd1-6f4caad1d50f'::uuid and not public.pregunta_en_uso('495148c4-945d-42c0-8fd1-6f4caad1d50f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '495148c4-945d-42c0-8fd1-6f4caad1d50f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a4db5e3a-f2ea-44c0-88e5-86ec6716c510'::uuid, $pea0$Entrar a Exámenes y tocar "+ Nueva Inscripción"$pea0$, false, 1, null, 1::int, null),
  ('8dd312a6-6ef4-4a48-8039-9c3076ac8323'::uuid, $pea0$Elegir la pestaña Finales y la materia$pea0$, false, 2, null, 2::int, null),
  ('7923e5a1-116a-473a-8e7e-a469e094e0ce'::uuid, $pea0$Elegir el lugar y la mesa: fecha y horario$pea0$, false, 3, null, 3::int, null),
  ('3d76e4f4-e2f6-4a58-81d8-5b9e0b13c5a8'::uuid, $pea0$Tocar "Inscribirme al examen" en el Resumen de inscripción$pea0$, false, 4, null, 4::int, null),
  ('36a8531d-c8ea-49b8-8ce7-788fa43a7a50'::uuid, $pea0$Tocar "Confirmar"$pea0$, false, 5, null, 5::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('495148c4-945d-42c0-8fd1-6f4caad1d50f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fb118ccd-d86b-4763-86fe-e08972b1117f'::uuid, 'ordenar', $pea0$Ordená cómo se inscribe a un recuperatorio.$pea0$, $pea0$Se inscribe hasta 24 horas antes de la fecha en la que quiere rendir.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'fb118ccd-d86b-4763-86fe-e08972b1117f'::uuid and not public.pregunta_en_uso('fb118ccd-d86b-4763-86fe-e08972b1117f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'fb118ccd-d86b-4763-86fe-e08972b1117f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e967b91b-365e-4956-8152-c1bb03578d8a'::uuid, $pea0$Entrar a Exámenes$pea0$, false, 1, null, 1::int, null),
  ('19e5679d-0a5e-4195-8881-0fd0ff638574'::uuid, $pea0$Tocar "Nueva inscripción"$pea0$, false, 2, null, 2::int, null),
  ('2b3051ac-bd2b-46a6-8892-f9c8882465d5'::uuid, $pea0$Elegir la materia y la instancia Recuperatorio$pea0$, false, 3, null, 3::int, null),
  ('258eae6d-afb9-4cd4-8a6f-e8d4775be0c6'::uuid, $pea0$Elegir el lugar, la fecha y la franja horaria$pea0$, false, 4, null, 4::int, null),
  ('afb3df02-5cde-426f-80d5-d16f28d082f6'::uuid, $pea0$Confirmar la inscripción$pea0$, false, 5, null, 5::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('fb118ccd-d86b-4763-86fe-e08972b1117f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0cd40b66-ce68-4796-8ed8-a03ab51942c9'::uuid, 'formulario', $pea0$Completá la duración de cada examen.$pea0$, $pea0$El final dura 90 minutos en todas las modalidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Parcial (minutos)"},{"id":"c2","tipo":"texto","etiqueta":"Recuperatorio (minutos)"},{"id":"c3","tipo":"texto","etiqueta":"Integrador (minutos)"},{"id":"c4","tipo":"texto","etiqueta":"Final (minutos)"}]}$pea0$::jsonb, $pea0${"c1":["40","cuarenta"],"c2":["40","cuarenta"],"c3":["60","sesenta"],"c4":["90","noventa"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0cd40b66-ce68-4796-8ed8-a03ab51942c9'::uuid and not public.pregunta_en_uso('0cd40b66-ce68-4796-8ed8-a03ab51942c9'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0dbf2044-53a9-4e19-888f-fe61b705c857'::uuid, 'formulario', $pea0$Completá en qué semana se rinden recuperatorios e integradores en Distancia (ED y EDH).$pea0$, $pea0$En PD, en la semana 16.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Materias bimestrales, semana"},{"id":"c2","tipo":"texto","etiqueta":"Materias cuatrimestrales, semana"}]}$pea0$::jsonb, $pea0${"c1":["9","nueve"],"c2":["18","dieciocho"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0dbf2044-53a9-4e19-888f-fe61b705c857'::uuid and not public.pregunta_en_uso('0dbf2044-53a9-4e19-888f-fe61b705c857'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3a719b03-36e8-4947-841f-7cc18feb3423'::uuid, 'clasificar', $pea0$¿Qué pasa si falta a cada examen?$pea0$, $pea0$En el final, además de registrarse el Ausente, pierde una de las oportunidades antes de quedar Libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Ausente, sin reprogramación","Ausente y pierde una oportunidad"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3a719b03-36e8-4947-841f-7cc18feb3423'::uuid and not public.pregunta_en_uso('3a719b03-36e8-4947-841f-7cc18feb3423'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3a719b03-36e8-4947-841f-7cc18feb3423'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('08c67f9b-cc6c-4b53-8b73-90d8e1260efb'::uuid, $pea0$Parcial$pea0$, false, 1, null, null::int, $pea0$Ausente, sin reprogramación$pea0$),
  ('ccfd8a8d-8197-4e6a-8a2d-3a552f9f2eb3'::uuid, $pea0$Recuperatorio$pea0$, false, 2, null, null::int, $pea0$Ausente, sin reprogramación$pea0$),
  ('2650bbbb-5af9-4f79-84a6-484d51ced79d'::uuid, $pea0$Integrador$pea0$, false, 3, null, null::int, $pea0$Ausente, sin reprogramación$pea0$),
  ('bacbc23b-d4ef-450b-896b-e3df5f0d5ad0'::uuid, $pea0$Final$pea0$, false, 4, null, null::int, $pea0$Ausente y pierde una oportunidad$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3a719b03-36e8-4947-841f-7cc18feb3423'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9bcb7917-577f-4e59-80f4-d33e1b7a749d'::uuid, 'clasificar', $pea0$Registro en Klarway: ¿está bien o se rechaza?$pea0$, $pea0$El registro pide un lugar iluminado, fondo liso, el rostro completo e indumentaria adecuada.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Está bien","Se rechaza"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9bcb7917-577f-4e59-80f4-d33e1b7a749d'::uuid and not public.pregunta_en_uso('9bcb7917-577f-4e59-80f4-d33e1b7a749d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9bcb7917-577f-4e59-80f4-d33e1b7a749d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8b44741b-c522-4f7f-85a9-9143e17b91bd'::uuid, $pea0$Foto del DNI digital donde se ven bien los datos$pea0$, false, 1, null, null::int, $pea0$Está bien$pea0$),
  ('5dde7e38-0526-479b-823c-481672245ba1'::uuid, $pea0$Foto del pasaporte donde se ven bien los datos$pea0$, false, 2, null, null::int, $pea0$Está bien$pea0$),
  ('98b3eb2f-1d68-436a-8423-db8b764c20a3'::uuid, $pea0$Registrarse con auriculares puestos$pea0$, false, 3, null, null::int, $pea0$Se rechaza$pea0$),
  ('18511649-11bb-4fd1-8b99-fd619f2034c2'::uuid, $pea0$Registrarse sin remera$pea0$, false, 4, null, null::int, $pea0$Se rechaza$pea0$),
  ('abfd91fb-2a18-48e4-8ad6-bc99223b22af'::uuid, $pea0$Lugar oscuro con el rostro a medias$pea0$, false, 5, null, null::int, $pea0$Se rechaza$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9bcb7917-577f-4e59-80f4-d33e1b7a749d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c4ac6e75-0943-4bef-845e-053db511c6c9'::uuid, 'opcion_multiple', $pea0$Recomendaciones para rendir con Klarway. Marcá todas las correctas.$pea0$, $pea0$El ambiente tiene que estar libre de personas, ruidos e imágenes detrás.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c4ac6e75-0943-4bef-845e-053db511c6c9'::uuid and not public.pregunta_en_uso('c4ac6e75-0943-4bef-845e-053db511c6c9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c4ac6e75-0943-4bef-845e-053db511c6c9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2488f3bf-db2a-4fe1-8a66-51d6e570cdcf'::uuid, $pea0$Un lugar bien iluminado, con el rostro y el plano medio corto visibles.$pea0$, true, 1, null, null::int, null),
  ('88dc4f14-08f0-4d86-8acf-5e7dea7f7efa'::uuid, $pea0$Batería al 80 % o el cargador conectado.$pea0$, true, 2, null, null::int, null),
  ('ad6dd79a-6c49-4367-8767-1e00e27121d2'::uuid, $pea0$El micrófono encendido todo el examen y un lugar silencioso.$pea0$, true, 3, null, null::int, null),
  ('a15c2c01-bba9-41a7-814b-40d6010155ea'::uuid, $pea0$Una ventana intensa detrás, para que haya más luz.$pea0$, false, 4, $pea0$Hay que evitar luces de fondo y ventanas intensas.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c4ac6e75-0943-4bef-845e-053db511c6c9'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e49329d3-0c6c-4c18-88ad-419c08e2d23a'::uuid, 'opcion_multiple', $pea0$Terminó el examen y Klarway sigue subiendo el video. ¿Qué le decís?$pea0$, $pea0$Todas las instancias evaluativas son auditadas.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e49329d3-0c6c-4c18-88ad-419c08e2d23a'::uuid and not public.pregunta_en_uso('e49329d3-0c6c-4c18-88ad-419c08e2d23a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e49329d3-0c6c-4c18-88ad-419c08e2d23a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('153bb664-00c7-4b18-8ae6-e50589f62d68'::uuid, $pea0$Que cierre la aplicación: la nota ya está.$pea0$, false, 1, $pea0$La carga del video es una etapa obligatoria.$pea0$, null::int, null),
  ('6c4a2532-ea51-44c2-8511-2800754a528e'::uuid, $pea0$Que espere a que termine la carga; puede minimizar la pestaña y seguir usando la computadora.$pea0$, true, 2, $pea0$No hay que cortarla.$pea0$, null::int, null),
  ('07e8ea4b-755c-46c7-8ad4-737c85460b91'::uuid, $pea0$Que vuelva a rendir porque se perdió.$pea0$, false, 3, $pea0$No se perdió: está subiendo.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e49329d3-0c6c-4c18-88ad-419c08e2d23a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9e0f6206-7915-4268-87c5-1e8164a4db6d'::uuid, 'opcion_multiple', $pea0$Durante el examen, en el panel superior aparece una anomalía detectada. ¿Qué significa?$pea0$, $pea0$Las anomalías quedan para la auditoría: conviene corregir la conducta en el momento.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9e0f6206-7915-4268-87c5-1e8164a4db6d'::uuid and not public.pregunta_en_uso('9e0f6206-7915-4268-87c5-1e8164a4db6d'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9e0f6206-7915-4268-87c5-1e8164a4db6d'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('09ffe328-af06-44e1-8331-4a316df26fb1'::uuid, $pea0$Que el examen se anuló.$pea0$, false, 1, $pea0$No interrumpe el examen.$pea0$, null::int, null),
  ('d15616af-efba-4593-8cdb-1350c2e46fcc'::uuid, $pea0$Que la plataforma detectó una conducta para corregir; el examen sigue.$pea0$, true, 2, $pea0$Sirve como guía para modificar la conducta.$pea0$, null::int, null),
  ('bdda7db5-f5cd-4c54-8598-e3cb1720d20e'::uuid, $pea0$Que tiene que reiniciar Klarway.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9e0f6206-7915-4268-87c5-1e8164a4db6d'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('64c35e72-b83d-4888-8e1e-4b9f0f31ee4f'::uuid, 'opcion_multiple', $pea0$Un estudiante no logra validar su identidad al tocar "Habilitar". ¿Qué pasa?$pea0$, $pea0$Tiene que quedarse frente a la cámara hasta completar la validación y confirmar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '64c35e72-b83d-4888-8e1e-4b9f0f31ee4f'::uuid and not public.pregunta_en_uso('64c35e72-b83d-4888-8e1e-4b9f0f31ee4f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '64c35e72-b83d-4888-8e1e-4b9f0f31ee4f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('893fd6b1-80fb-47da-8eb6-c01f4a036090'::uuid, $pea0$Rinde igual y se valida después.$pea0$, false, 1, $pea0$Sin validar la identidad no puede seguir.$pea0$, null::int, null),
  ('d2c4307f-11e3-4722-8bd8-7ab994de5ca4'::uuid, $pea0$No puede hacer el examen hasta validar su rostro frente a la cámara.$pea0$, true, 2, $pea0$La validación es obligatoria.$pea0$, null::int, null),
  ('a993ae4a-9e02-430c-80c1-68d2c5c36929'::uuid, $pea0$El CAU lo valida por él.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('64c35e72-b83d-4888-8e1e-4b9f0f31ee4f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0a1fada9-5e96-4b81-841d-7951e8c557ef'::uuid, 'ordenar', $pea0$Ordená los pasos para rendir con Klarway.$pea0$, $pea0$Algunos programas los cierra el sistema automáticamente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0a1fada9-5e96-4b81-841d-7951e8c557ef'::uuid and not public.pregunta_en_uso('0a1fada9-5e96-4b81-841d-7951e8c557ef'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0a1fada9-5e96-4b81-841d-7951e8c557ef'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('603e6d23-3486-4f0c-860d-64c5aa8cb560'::uuid, $pea0$Abrir Klarway desde el ícono del escritorio y cerrar los programas activos$pea0$, false, 1, null, 1::int, null),
  ('64c761ca-1931-41b1-8104-a078b475b542'::uuid, $pea0$Ingresar con las credenciales del Portal de Estudiantes$pea0$, false, 2, null, 2::int, null),
  ('032bdb2d-0d52-4ba5-86ce-257d251d0ab1'::uuid, $pea0$Tocar "Habilitar" y validar el rostro$pea0$, false, 3, null, 3::int, null),
  ('bc219ff5-8e78-4a44-8589-fd605f5eef67'::uuid, $pea0$Aceptar las condiciones del Reglamento Institucional$pea0$, false, 4, null, 4::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0a1fada9-5e96-4b81-841d-7951e8c557ef'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0ca6b490-de66-4f06-8807-96f1dad62a1f'::uuid, 'formulario', $pea0$Klarway le dio un error a un estudiante que rendía desde su casa. Completá por dónde lo informa.$pea0$, $pea0$En la captura se tienen que ver el día y la hora.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Sección del sitio","opciones":["Consulta Alumnos","Pago Electrónico","Digital Admin"]},{"id":"c2","tipo":"select","etiqueta":"Área","opciones":["Área Tecnológica","Becas","Trámites"]},{"id":"c3","tipo":"select","etiqueta":"Tipo de consulta","opciones":["Sistema de Examen","Error Plataformas","Reprogramación"]}]}$pea0$::jsonb, $pea0${"c1":["Consulta Alumnos"],"c2":["Área Tecnológica"],"c3":["Sistema de Examen"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0ca6b490-de66-4f06-8807-96f1dad62a1f'::uuid and not public.pregunta_en_uso('0ca6b490-de66-4f06-8807-96f1dad62a1f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('73be10a9-bc79-4f88-83f1-5d42b300a6a6'::uuid, 'opcion_multiple', $pea0$¿Cuánto tarda en validarse el registro en Klarway?$pea0$, $pea0$Si el empadronamiento queda en "Revisión", no se deriva: puede tardar hasta 72 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '73be10a9-bc79-4f88-83f1-5d42b300a6a6'::uuid and not public.pregunta_en_uso('73be10a9-bc79-4f88-83f1-5d42b300a6a6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '73be10a9-bc79-4f88-83f1-5d42b300a6a6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('c1eec980-5739-4fbd-849f-8296f4768c78'::uuid, $pea0$Es inmediato.$pea0$, false, 1, $pea0$Tiene una validación.$pea0$, null::int, null),
  ('e4f99e92-35fc-4e25-87f6-66c056ea9e2b'::uuid, $pea0$Hasta 24 horas hábiles.$pea0$, true, 2, $pea0$Por eso conviene registrarse con anticipación.$pea0$, null::int, null),
  ('6d7a6cca-92c3-4e7d-8e74-cf7ea0af9fa7'::uuid, $pea0$7 días hábiles.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('73be10a9-bc79-4f88-83f1-5d42b300a6a6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('96577ab2-db32-4241-838f-6c2dc0626bad'::uuid, 'opcion_multiple', $pea0$El empadronamiento de una estudiante en Klarway está en "Revisión" desde ayer. ¿Qué hacés?$pea0$, $pea0$Klarway y el empadronamiento van a Sistema Q, no a SITA.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '96577ab2-db32-4241-838f-6c2dc0626bad'::uuid and not public.pregunta_en_uso('96577ab2-db32-4241-838f-6c2dc0626bad'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '96577ab2-db32-4241-838f-6c2dc0626bad'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9721f3a9-16a7-4f79-8baa-99defae89b76'::uuid, $pea0$Derivás a Sistema Q.$pea0$, false, 1, $pea0$Todavía no corresponde.$pea0$, null::int, null),
  ('5362428d-0aa7-4821-8de8-c5257384fb60'::uuid, $pea0$No derivás: puede tardar hasta 72 horas hábiles; solo se deriva si un error le impide registrarse.$pea0$, true, 2, $pea0$La revisión lleva su tiempo.$pea0$, null::int, null),
  ('fac15f15-6375-4e43-85ac-872cfa0cf3be'::uuid, $pea0$Le pedís que se registre de nuevo con otro DNI.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('96577ab2-db32-4241-838f-6c2dc0626bad'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3ad58319-142b-4bda-8c6c-c048735d0c0e'::uuid, 'verdadero_falso', $pea0$Si no se inscribe a un parcial dentro del plazo en ED o EDH, el sistema le asigna una fecha automáticamente.$pea0$, $pea0$Que la revise en el Portal para no quedar Ausente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3ad58319-142b-4bda-8c6c-c048735d0c0e'::uuid and not public.pregunta_en_uso('3ad58319-142b-4bda-8c6c-c048735d0c0e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3ad58319-142b-4bda-8c6c-c048735d0c0e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('ab2aa965-42c1-44d6-850f-b2552d862102'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('84fd31b9-c72a-4d8e-8e74-9c5fe90b4c23'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3ad58319-142b-4bda-8c6c-c048735d0c0e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9c11c07b-758f-4ad2-8a30-93500265b92c'::uuid, 'verdadero_falso', $pea0$En PD el estudiante tiene que inscribirse a los parciales desde el Portal.$pea0$, $pea0$En PD la fecha, el lugar y la franja se asignan según el cronograma.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '9c11c07b-758f-4ad2-8a30-93500265b92c'::uuid and not public.pregunta_en_uso('9c11c07b-758f-4ad2-8a30-93500265b92c'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '9c11c07b-758f-4ad2-8a30-93500265b92c'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9cbe7c21-8355-48e0-8f9a-a79812965af1'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('cf62ae76-aa83-450a-817b-02a7f25caa8c'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('9c11c07b-758f-4ad2-8a30-93500265b92c'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ccff458c-7c6d-4a75-80b6-200fd4a9478b'::uuid, 'formulario', $pea0$Completá en qué semanas se rinden los parciales en PD.$pea0$, $pea0$Los ve en el Portal de Estudiantes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Primer parcial, semanas","opciones":["7 y 8","3 y 4","1 a 4"]},{"id":"c2","tipo":"select","etiqueta":"Segundo parcial, semanas","opciones":["14 y 15","5 a 8","16 y 17"]}]}$pea0$::jsonb, $pea0${"c1":["7 y 8"],"c2":["14 y 15"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ccff458c-7c6d-4a75-80b6-200fd4a9478b'::uuid and not public.pregunta_en_uso('ccff458c-7c6d-4a75-80b6-200fd4a9478b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('40bc7ed2-b5f2-4a06-8e3a-ee8b053c032e'::uuid, 'opcion_multiple', $pea0$En ED, ¿desde cuándo puede inscribirse al Parcial 2?$pea0$, $pea0$Elige día y franja horaria dentro de los plazos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '40bc7ed2-b5f2-4a06-8e3a-ee8b053c032e'::uuid and not public.pregunta_en_uso('40bc7ed2-b5f2-4a06-8e3a-ee8b053c032e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '40bc7ed2-b5f2-4a06-8e3a-ee8b053c032e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cf88ea6e-3c9c-42cd-81de-9e3b51b66351'::uuid, $pea0$Recién cuando rindió el Parcial 1.$pea0$, false, 1, $pea0$No hace falta esperar.$pea0$, null::int, null),
  ('84982b1a-9754-43fa-8417-29db9e60cc00'::uuid, $pea0$Desde la primera semana de cursado, igual que al Parcial 1.$pea0$, true, 2, $pea0$Así planifica todo el calendario desde el inicio.$pea0$, null::int, null),
  ('770216bd-0ad6-4319-8643-ad6275b5cecd'::uuid, $pea0$Desde la semana 5.$pea0$, false, 3, $pea0$Puede hacerlo antes.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('40bc7ed2-b5f2-4a06-8e3a-ee8b053c032e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('28f4f66e-9039-48fa-8018-edea8bdd9e3b'::uuid, 'opcion_multiple', $pea0$¿Qué no está permitido durante el examen en Klarway? Marcá todas las que no se permiten.$pea0$, $pea0$Son faltas según el Régimen General de Sanciones.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '28f4f66e-9039-48fa-8018-edea8bdd9e3b'::uuid and not public.pregunta_en_uso('28f4f66e-9039-48fa-8018-edea8bdd9e3b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '28f4f66e-9039-48fa-8018-edea8bdd9e3b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('103c77c8-7b00-47d7-8164-e442039f92ab'::uuid, $pea0$Usar auriculares.$pea0$, true, 1, null, null::int, null),
  ('d30fffad-8ba5-410b-8c25-5001c54bca0d'::uuid, $pea0$Sacar fotos de las preguntas o de la revisión.$pea0$, true, 2, null, null::int, null),
  ('cf17e330-dac3-45c2-8628-94a4b607f1ab'::uuid, $pea0$Que haya otra persona en el ambiente.$pea0$, true, 3, null, null::int, null),
  ('031354cf-242b-4ab7-81a9-17bde0d89e7d'::uuid, $pea0$Mantener la mirada en la pantalla del examen.$pea0$, false, 4, $pea0$Eso es lo que corresponde.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('28f4f66e-9039-48fa-8018-edea8bdd9e3b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('acfb9413-4cbf-490d-844a-6f3a5b4f8a8f'::uuid, 'opcion_multiple', $pea0$¿Dónde ve un estudiante sus inscripciones activas a exámenes?$pea0$, $pea0$En "Históricas" ve las inscripciones que hizo en el pasado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'acfb9413-4cbf-490d-844a-6f3a5b4f8a8f'::uuid and not public.pregunta_en_uso('acfb9413-4cbf-490d-844a-6f3a5b4f8a8f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'acfb9413-4cbf-490d-844a-6f3a5b4f8a8f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a6d901e6-d55c-4566-8756-54e19c05a7e1'::uuid, $pea0$En la pestaña Históricas.$pea0$, false, 1, $pea0$Ahí están las pasadas.$pea0$, null::int, null),
  ('ba941955-31f5-4796-8ccc-53288950c4a5'::uuid, $pea0$En la pestaña "A Rendir" de Exámenes.$pea0$, true, 2, $pea0$Muestra las inscripciones a futuro.$pea0$, null::int, null),
  ('939d319b-51a4-4bfc-8ab5-d5bdd2c2caa8'::uuid, $pea0$En Canvas.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('acfb9413-4cbf-490d-844a-6f3a5b4f8a8f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('70782837-33f5-47a4-8574-4a8ec9242115'::uuid, 'formulario', $pea0$Completá los plazos del final.$pea0$, $pea0$Se anula antes de que la inscripción sea aceptada.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Anticipación mínima para inscribirse (días corridos)"},{"id":"c2","tipo":"texto","etiqueta":"Hasta cuándo se puede anular (días corridos antes)"}]}$pea0$::jsonb, $pea0${"c1":["4","cuatro"],"c2":["8","ocho"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '70782837-33f5-47a4-8574-4a8ec9242115'::uuid and not public.pregunta_en_uso('70782837-33f5-47a4-8574-4a8ec9242115'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c56f85bd-a76a-4db5-886c-1acd6712f01a'::uuid, 'opcion_multiple', $pea0$Un estudiante de ED pregunta dónde se publican las fechas de los finales. ¿Qué le decís?$pea0$, $pea0$En PD las fechas se publican en el Portal de Estudiantes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c56f85bd-a76a-4db5-886c-1acd6712f01a'::uuid and not public.pregunta_en_uso('c56f85bd-a76a-4db5-886c-1acd6712f01a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c56f85bd-a76a-4db5-886c-1acd6712f01a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('61ec9cf8-64a7-4750-8391-86680f686d6e'::uuid, $pea0$En Canvas, en cada materia.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('d961abfd-36e1-47a5-856f-82d2c70065bb'::uuid, $pea0$Las publica el CAU o la sede que elige, y las ve como mesas al inscribirse en el Portal.$pea0$, true, 2, $pea0$Elige una de las mesas disponibles y su franja.$pea0$, null::int, null),
  ('6353c033-1d3c-44ad-86a6-e56b6e89f6ef'::uuid, $pea0$Se las manda el docente por correo.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c56f85bd-a76a-4db5-886c-1acd6712f01a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('82416be9-4f91-4726-8970-53033dff7dc8'::uuid, 'opcion_multiple', $pea0$Durante el examen se corta Klarway y quedó una nota registrada. ¿Qué es?$pea0$, $pea0$Si no pudo ingresar al examen, en cambio, es reprogramación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '82416be9-4f91-4726-8970-53033dff7dc8'::uuid and not public.pregunta_en_uso('82416be9-4f91-4726-8970-53033dff7dc8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '82416be9-4f91-4726-8970-53033dff7dc8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('b250ab90-a9fc-401c-8a51-806491321500'::uuid, $pea0$Una reprogramación.$pea0$, false, 1, $pea0$Ya había iniciado el examen.$pea0$, null::int, null),
  ('6b0e2e52-430e-405d-858a-6205985f214b'::uuid, $pea0$Una anulación por excepción, que va a Sistema Q con capturas.$pea0$, true, 2, $pea0$Corresponde cuando el corte ocurre durante el examen ya iniciado.$pea0$, null::int, null),
  ('f1e98f78-8eda-4238-8253-7aa55bd7cda1'::uuid, $pea0$Un reclamo a SGEA.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('82416be9-4f91-4726-8970-53033dff7dc8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('34b409ae-a337-4fb0-8dd6-e55d8289d0ba'::uuid, 'verdadero_falso', $pea0$Klarway es una aplicación web que se puede usar desde el celular.$pea0$, $pea0$Es una aplicación de escritorio para PC y algunas versiones de Mac.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '34b409ae-a337-4fb0-8dd6-e55d8289d0ba'::uuid and not public.pregunta_en_uso('34b409ae-a337-4fb0-8dd6-e55d8289d0ba'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '34b409ae-a337-4fb0-8dd6-e55d8289d0ba'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8b004c56-79c0-41a5-8179-eec9b8534746'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('b56ff91a-2a5a-47f1-88dd-6f010138dfdb'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('34b409ae-a337-4fb0-8dd6-e55d8289d0ba'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('13317c4b-9f93-4653-8373-b8f1538382f9'::uuid, 'opcion_multiple', $pea0$¿Qué necesita para registrarse en Klarway? Marcá todas las correctas.$pea0$, $pea0$El registro permite validar su identidad cada vez que rinda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '13317c4b-9f93-4653-8373-b8f1538382f9'::uuid and not public.pregunta_en_uso('13317c4b-9f93-4653-8373-b8f1538382f9'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '13317c4b-9f93-4653-8373-b8f1538382f9'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7139a15d-949d-4028-8ec2-85277c97686f'::uuid, $pea0$Tener Klarway instalado en la computadora.$pea0$, true, 1, null, null::int, null),
  ('9c69eba9-ceaf-49b3-81b8-e5f7923d4256'::uuid, $pea0$Su DNI (digital o físico) o pasaporte.$pea0$, true, 2, null, null::int, null),
  ('e11622ef-935c-4082-8328-5523c7f912f0'::uuid, $pea0$Un lugar iluminado con fondo liso.$pea0$, true, 3, null, null::int, null),
  ('2a7ad342-ad5e-46c8-8474-f7fa573ada2a'::uuid, $pea0$Estar inscripto a un final.$pea0$, false, 4, $pea0$El registro se hace una vez, antes de rendir.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('13317c4b-9f93-4653-8373-b8f1538382f9'::uuid)
on conflict do nothing;

insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('be1f4086-c140-4506-8a39-a5b04fd65558'::uuid, $pea0$Examen final: Trámites$pea0$, 'integrador', '9fe6df40-deab-4faa-8040-e0ecc8236963'::uuid, 50, 80, 3,
        24, 100, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.examen_fuentes (id, examen_id, curso_id)
values ('8921586d-db19-4a8e-84de-28df50bbe58a'::uuid, 'be1f4086-c140-4506-8a39-a5b04fd65558'::uuid, '9fe6df40-deab-4faa-8040-e0ecc8236963'::uuid)
on conflict do nothing;

insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values ('31961ccf-2bb5-40a0-8085-76c57efb60a2'::uuid, 'be1f4086-c140-4506-8a39-a5b04fd65558'::uuid, '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 50)
on conflict (id) do update set cantidad = excluded.cantidad;

insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values ('97cfeba7-c7f0-440f-8864-298a6bc4aa5f'::uuid, $pea0$Examen del módulo: Trámites$pea0$, 'modulo', '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 30, 80, 3,
        24, 60, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid, 'opcion_multiple', $pea0$Una estudiante de ED quiere pasarse a EDH y tiene un final anotado. ¿Qué le decís?$pea0$, $pea0$El cambio de modalidad se pide en fecha, sin deuda y sin finales pendientes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid, 'opcion_multiple', $pea0$En un cambio de modalidad, ¿qué pasa con las materias que está cursando?$pea0$, $pea0$Aprobadas y regulares se conservan; cursando y libres por nota se recursan.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid, 'opcion_multiple', $pea0$¿Cómo se analiza una equivalencia?$pea0$, $pea0$Se comparan programas, no nombres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('fa573e29-fcbc-401c-8056-ce97faba976f'::uuid, 'opcion_multiple', $pea0$Un pedido de equivalencia con regla, ¿cuánto tarda?$pea0$, $pea0$Con regla, 3 días hábiles; sin regla, programas, tutor y 30 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid, 'verdadero_falso', $pea0$Si la equivalencia es condicional, la documentación se completa hasta la quinta semana de cursado.$pea0$, $pea0$Si no, las materias quedan libres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid and not public.pregunta_en_uso('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('17f03012-150c-44c1-83e9-86cf1c7a6ccd'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('74ade634-20d9-4557-8c2c-2e2fa55ee3a2'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid, 'opcion_multiple', $pea0$El tutor rechazó la materia que sugirió el estudiante, pero le reconoció otra. ¿Es un error?$pea0$, $pea0$El tutor decide la equivalencia y puede otorgar otra materia distinta de la sugerida.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('dced14af-02d7-4c7b-8331-73fa589741c5'::uuid, 'opcion_multiple', $pea0$Un estudiante pide la baja. ¿Qué le aclarás?$pea0$, $pea0$La baja no devuelve lo pagado ni cancela la deuda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid, 'opcion_multiple', $pea0$Un estudiante necesita un certificado de alumno regular. ¿Cuál le sirve?$pea0$, $pea0$El certificado de alumno regular del Portal tiene plena validez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid, 'opcion_multiple', $pea0$Para una segunda carrera, ¿qué tiene que estar listo antes de derivar a Equivalencias?$pea0$, $pea0$Segunda carrera: legajo de destino creado, sin duplicados, y derivación con los dos legajos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('9da0402a-f354-44a9-820c-441cf4fa4860'::uuid, 'opcion_multiple', $pea0$¿Qué necesita un analítico parcial?$pea0$, $pea0$El analítico parcial necesita documentación completa y tasa vigente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('40ee74bf-0b50-435a-8598-091aa193dbbb'::uuid, 'clasificar', $pea0$Una estudiante pasa de ED a EDH. ¿Cómo queda cada materia?$pea0$, $pea0$Lo que ya ganó lo conserva; lo que está en curso se pierde. Entre ED y EDH el Seminario de Práctica regular conserva la regularidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Se conserva","Libre por Pase"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e903e679-8274-409b-82d3-c62a7f354cc9'::uuid, 'formulario', $pea0$El pase de ED a EDH en el CAU. Completá.$pea0$, $pea0$Va con DNI, legajo, carrera, submodalidad de origen y de destino, CAU de destino y si tiene materias Cursando o Libre por Nota.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área a la que va","opciones":["Gestiones N2","Trámites","Equivalencias","SOPER"]},{"id":"c2","tipo":"select","etiqueta":"Qué es para el CAU","opciones":["Un cambio de submodalidad","Un cambio de carrera","Una baja"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo máximo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Gestiones N2"],"c2":["Un cambio de submodalidad"],"c3":["5","cinco"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e903e679-8274-409b-82d3-c62a7f354cc9'::uuid and not public.pregunta_en_uso('e903e679-8274-409b-82d3-c62a7f354cc9'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid, 'clasificar', $pea0$¿Cuánto tarda cada equivalencia?$pea0$, $pea0$Con regla alcanzan el analítico y el plan legalizados; sin regla, se adjuntan los programas legalizados. Si mezcla las dos, es mixta y se resuelve en partes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["3 días hábiles","30 días hábiles"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid and not public.pregunta_en_uso('6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('211e0ad0-f88d-48a6-899f-860b5267055f'::uuid, $pea0$Con regla (con predictamen)$pea0$, false, 1, null, null::int, $pea0$3 días hábiles$pea0$),
  ('1ca3d589-7e1f-4eb1-8a0f-fdef23ffe059'::uuid, $pea0$Sin regla, la analiza un tutor$pea0$, false, 2, null, null::int, $pea0$30 días hábiles$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6f0d906f-d48a-490f-8460-cd1f85e8e04b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('43ff6675-9d6a-4456-899e-5acb9df794a2'::uuid, 'opcion_multiple', $pea0$¿Qué no se da por equivalencia externa? Marcá todas las correctas.$pea0$, $pea0$Se aprueban en Siglo 21. Como máximo se reconoce el 70 % del plan de destino.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b217ec03-6458-4fbf-8a11-4608d8b3f72b'::uuid, 'clasificar', $pea0$¿A qué área va cada pedido?$pea0$, $pea0$El alumno regular común se descarga del Portal; con firma digital va a Trámites, igual que el de no sanción. Los analíticos parciales van a Secretaría Académica y el título en trámite, a Operación Títulos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Trámites","Secretaría Académica","Operación Títulos"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6bf3c70e-ea81-487e-8993-3e3e098d3f17'::uuid, 'formulario', $pea0$Un estudiante tiene una equivalencia "Regular condicional". Completá.$pea0$, $pea0$También quedan Libre las que esté cursando. Si una materia sugerida se rechaza y queda Libre, caen las correlativas que dependen de ella.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Hasta qué semana de cursado tiene para completar la documentación"},{"id":"c2","tipo":"select","etiqueta":"Si no la completa, esas materias quedan","opciones":["Libre","Regular","Aprobadas"]}]}$pea0$::jsonb, $pea0${"c1":["5","5.ª","quinta"],"c2":["Libre"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6bf3c70e-ea81-487e-8993-3e3e098d3f17'::uuid and not public.pregunta_en_uso('6bf3c70e-ea81-487e-8993-3e3e098d3f17'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c00d0a08-2add-41c1-8fe1-31b5ffcedc19'::uuid, 'opcion_multiple', $pea0$Para pedir el cambio de modalidad, ¿qué tiene que cumplir? Marcá todas las correctas.$pea0$, $pea0$También las condiciones de ingreso de la nueva modalidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c00d0a08-2add-41c1-8fe1-31b5ffcedc19'::uuid and not public.pregunta_en_uso('c00d0a08-2add-41c1-8fe1-31b5ffcedc19'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c00d0a08-2add-41c1-8fe1-31b5ffcedc19'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8457d310-5f57-46ed-8c67-db86ac62ff7f'::uuid, $pea0$Pedirlo dentro de las fechas del calendario de trámites.$pea0$, true, 1, null, null::int, null),
  ('3107cc46-352f-499a-8ed8-0feff55fe2ac'::uuid, $pea0$Libre deuda y legajo completo.$pea0$, true, 2, null, null::int, null),
  ('dc4dd7bb-2d3e-4953-8bed-171a87d49952'::uuid, $pea0$No estar anotado a una mesa de final ni tener una nota de final pendiente de carga.$pea0$, true, 3, null, null::int, null),
  ('494e63c8-a1f6-444c-8a13-9a4c315d1c3e'::uuid, $pea0$Tener Universitarios 21 aprobado.$pea0$, false, 4, $pea0$No hace falta Universitario 21 ni materias aprobadas.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c00d0a08-2add-41c1-8fe1-31b5ffcedc19'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('4ceed43e-cf94-4287-8565-6fb5bd143cb3'::uuid, 'clasificar', $pea0$Pase de EDH a PD. ¿Cómo queda cada materia?$pea0$, $pea0$Solo entre ED y EDH el Seminario de Práctica conserva la regularidad. El Seminario Final se mantiene siempre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Se conserva","Se conserva, con las reglas de PD","Libre por Pase","Pierde la condición"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4ceed43e-cf94-4287-8565-6fb5bd143cb3'::uuid and not public.pregunta_en_uso('4ceed43e-cf94-4287-8565-6fb5bd143cb3'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4ceed43e-cf94-4287-8565-6fb5bd143cb3'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('293d864d-39a6-4b88-8631-271835402c9d'::uuid, $pea0$Aprobada$pea0$, false, 1, null, null::int, $pea0$Se conserva$pea0$),
  ('5ed4d3ff-6400-4932-8d06-002946730f92'::uuid, $pea0$Regular$pea0$, false, 2, null, null::int, $pea0$Se conserva, con las reglas de PD$pea0$),
  ('19ba651d-149b-4590-8de1-2f3421c69141'::uuid, $pea0$Cursando$pea0$, false, 3, null, null::int, $pea0$Libre por Pase$pea0$),
  ('d225772e-d813-4d54-8c32-4ad3047c494a'::uuid, $pea0$Seminario de Práctica regular$pea0$, false, 4, null, null::int, $pea0$Pierde la condición$pea0$),
  ('840cbec8-125c-4fee-848a-922fa9d1a9de'::uuid, $pea0$Seminario Final regular$pea0$, false, 5, null, null::int, $pea0$Se conserva$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4ceed43e-cf94-4287-8565-6fb5bd143cb3'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('879e19f6-73e7-4fa4-85e2-b27839603a6f'::uuid, 'opcion_multiple', $pea0$Una estudiante quiere pasarse de EDH a ED. ¿Qué tiene que hacer antes?$pea0$, $pea0$Lo mismo si cambia de CAU.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '879e19f6-73e7-4fa4-85e2-b27839603a6f'::uuid and not public.pregunta_en_uso('879e19f6-73e7-4fa4-85e2-b27839603a6f'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '879e19f6-73e7-4fa4-85e2-b27839603a6f'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('95b56235-c012-45ba-8446-49692595983d'::uuid, $pea0$Nada: el pase es automático.$pea0$, false, 1, $pea0$Tiene que confirmar su lugar.$pea0$, null::int, null),
  ('99b90b46-f805-4920-8a92-b9faa2007060'::uuid, $pea0$Contactar al CAU de destino para confirmar su lugar, porque no todos ofrecen todas las carreras y materias.$pea0$, true, 2, $pea0$Es responsabilidad del estudiante.$pea0$, null::int, null),
  ('5420fcd4-cd23-4675-899b-147eec28d76d'::uuid, $pea0$Rendir un examen de ubicación.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('879e19f6-73e7-4fa4-85e2-b27839603a6f'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5b72d1a5-5df9-4750-88e7-f87586803c0e'::uuid, 'formulario', $pea0$Pase entre ED y EDH. Completá qué lleva el ticket a Gestiones N2.$pea0$, $pea0$Antes de pedirlo, conviene que revise cómo le quedarían las materias.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Además de DNI, legajo y carrera","opciones":["Submodalidad de origen y de destino, CAU de destino y si tiene materias Cursando o Libre por Nota","Solo el motivo","Las notas de las materias"]},{"id":"c2","tipo":"texto","etiqueta":"Plazo máximo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Submodalidad de origen y de destino, CAU de destino y si tiene materias Cursando o Libre por Nota"],"c2":["5","cinco"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5b72d1a5-5df9-4750-88e7-f87586803c0e'::uuid and not public.pregunta_en_uso('5b72d1a5-5df9-4750-88e7-f87586803c0e'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7e2136c2-9131-4442-8044-7b9e1da8ff68'::uuid, 'clasificar', $pea0$Equivalencias externas. ¿Se puede reconocer?$pea0$, $pea0$No hay reconocimiento parcial ni se otorga la condición de regular por equivalencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Sí","No"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7e2136c2-9131-4442-8044-7b9e1da8ff68'::uuid and not public.pregunta_en_uso('7e2136c2-9131-4442-8044-7b9e1da8ff68'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7e2136c2-9131-4442-8044-7b9e1da8ff68'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('af4ed7a1-4efc-4eea-8a63-4614a9fc438d'::uuid, $pea0$Una materia con contenidos, objetivos, bibliografía y nivel equivalentes$pea0$, false, 1, null, null::int, $pea0$Sí$pea0$),
  ('0e6f2690-7bb6-4f7a-86df-735f3c3ba1d9'::uuid, $pea0$Una materia con el mismo nombre pero otro contenido$pea0$, false, 2, null, null::int, $pea0$No$pea0$),
  ('edb6e0d3-ad60-4dbb-8bae-b79b0d05e346'::uuid, $pea0$La mitad de una materia$pea0$, false, 3, null, null::int, $pea0$No$pea0$),
  ('c0c857c7-efb7-4731-8f68-a602382dc4a6'::uuid, $pea0$Práctica Profesional$pea0$, false, 4, null, null::int, $pea0$No$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7e2136c2-9131-4442-8044-7b9e1da8ff68'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('53ebec88-5fe0-4958-8a59-a1a9929ec128'::uuid, 'formulario', $pea0$Equivalencias externas. Completá.$pea0$, $pea0$Se presentan DNI, analítico legalizado, plan y programas legalizados, y el comprobante de pago de la tasa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"texto","etiqueta":"Porcentaje máximo del plan de destino que se reconoce"},{"id":"c2","tipo":"select","etiqueta":"Si hay pre-dictamen aprobado, ¿se piden los programas?","opciones":["No","Sí"]}]}$pea0$::jsonb, $pea0${"c1":["70","70 %","70%"],"c2":["No"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '53ebec88-5fe0-4958-8a59-a1a9929ec128'::uuid and not public.pregunta_en_uso('53ebec88-5fe0-4958-8a59-a1a9929ec128'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ad6bbdad-0782-4552-8c20-000d72c2b759'::uuid, 'opcion_multiple', $pea0$En distancia, ¿el Seminario de Práctica se da por equivalencia externa?$pea0$, $pea0$Tampoco Práctica Solidaria, Práctica Profesional ni Seminario Final.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ad6bbdad-0782-4552-8c20-000d72c2b759'::uuid and not public.pregunta_en_uso('ad6bbdad-0782-4552-8c20-000d72c2b759'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ad6bbdad-0782-4552-8c20-000d72c2b759'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('1112d8ae-684a-47f6-8b9a-5518090f6561'::uuid, $pea0$Sí, con el programa legalizado.$pea0$, false, 1, $pea0$No se da por equivalencia.$pea0$, null::int, null),
  ('423e32ec-381b-4255-8ebd-f3a84316ccf2'::uuid, $pea0$No: se aprueba con el EFIP I.$pea0$, true, 2, $pea0$Es parte del camino en Siglo 21.$pea0$, null::int, null),
  ('ed17091f-8616-41c9-8631-38f4d0396972'::uuid, $pea0$Solo si tiene pre-dictamen.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ad6bbdad-0782-4552-8c20-000d72c2b759'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ce72195d-43aa-478d-863d-d76f60f782e0'::uuid, 'ordenar', $pea0$Ordená cómo pide equivalencias externas en el Portal de Equivalencias.$pea0$, $pea0$El sitio es tusestudiosprevios.21.edu.ar. El asesor puede probar antes el simulador.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ce72195d-43aa-478d-863d-d76f60f782e0'::uuid and not public.pregunta_en_uso('ce72195d-43aa-478d-863d-d76f60f782e0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ce72195d-43aa-478d-863d-d76f60f782e0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9fa8cd79-370a-483d-81c1-f391be2be1d5'::uuid, $pea0$Elegir "externas" y cargar sus datos, la institución, la carrera y el plan de origen$pea0$, false, 1, null, 1::int, null),
  ('0ff186c4-0977-47a2-82af-9869f0527b48'::uuid, $pea0$Ver las carreras con predictamen y las materias equivalentes que sugiere el portal$pea0$, false, 2, null, 2::int, null),
  ('f492257e-39fd-40c8-823e-a3f0acb4dfe3'::uuid, $pea0$Marcar las aprobadas y agregar a mano las que no figuran$pea0$, false, 3, null, 3::int, null),
  ('67986e1e-bd71-438e-8045-470d6b0f1daf'::uuid, $pea0$Adjuntar programa y contenidos mínimos en las materias sin regla$pea0$, false, 4, null, 4::int, null),
  ('f3d4abc0-ffb4-4cac-8fe2-228bf08550e2'::uuid, $pea0$Cargar la documentación, aceptar los términos y recibir el número de solicitud$pea0$, false, 5, null, 5::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ce72195d-43aa-478d-863d-d76f60f782e0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('a7eb08b1-5be9-4f69-8827-cde209e4eaad'::uuid, 'clasificar', $pea0$¿Con regla o sin regla?$pea0$, $pea0$Con regla tarda 3 días hábiles; sin regla, 30. Si mezcla, es mixta y se resuelve en partes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Con regla","Sin regla"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'a7eb08b1-5be9-4f69-8827-cde209e4eaad'::uuid and not public.pregunta_en_uso('a7eb08b1-5be9-4f69-8827-cde209e4eaad'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'a7eb08b1-5be9-4f69-8827-cde209e4eaad'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9380f0ad-86fc-45f3-839b-193e61d2601b'::uuid, $pea0$Hay predictamen para su institución y carrera$pea0$, false, 1, null, null::int, $pea0$Con regla$pea0$),
  ('1725384e-13c6-4db1-8284-4561b48ea73f'::uuid, $pea0$El estudiante elige la materia de Siglo 21 por contenidos mínimos$pea0$, false, 2, null, null::int, $pea0$Sin regla$pea0$),
  ('20733cf4-c266-4164-88d6-fb07620a16ea'::uuid, $pea0$Lo analiza un tutor$pea0$, false, 3, null, null::int, $pea0$Sin regla$pea0$),
  ('19007e58-7bef-4b58-8f7c-f996e412efb0'::uuid, $pea0$Alcanzan el analítico y el plan legalizados$pea0$, false, 4, null, null::int, $pea0$Con regla$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('a7eb08b1-5be9-4f69-8827-cde209e4eaad'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('ee1db3fd-94f8-40a6-892b-6b847d969d05'::uuid, 'opcion_multiple', $pea0$El tutor rechazó la materia que sugirió el estudiante. ¿Qué puede pasar?$pea0$, $pea0$En "Materias Presentadas", "Ver motivo de rechazo" explica las que no llegaron al mínimo de contenidos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'ee1db3fd-94f8-40a6-892b-6b847d969d05'::uuid and not public.pregunta_en_uso('ee1db3fd-94f8-40a6-892b-6b847d969d05'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'ee1db3fd-94f8-40a6-892b-6b847d969d05'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('169aa8b9-84cb-4594-80c3-4d263ad513b2'::uuid, $pea0$Pierde la equivalencia de esa materia de origen.$pea0$, false, 1, $pea0$Puede reconocerse por otra.$pea0$, null::int, null),
  ('0fc47ad3-7866-4b3a-85f8-8a5370156b54'::uuid, $pea0$El tutor puede reconocer la materia de origen por otra de Siglo 21 que considere equivalente.$pea0$, true, 2, $pea0$Se ve en "Equivalencias de esta solicitud".$pea0$, null::int, null),
  ('2c2e2bd6-98a4-4a44-8396-566bbb586957'::uuid, $pea0$Tiene que iniciar un trámite nuevo.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('ee1db3fd-94f8-40a6-892b-6b847d969d05'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6f0576df-8b20-46b2-8180-1ea9cb819c7a'::uuid, 'formulario', $pea0$Seguimiento de equivalencias. Completá.$pea0$, $pea0$Recién si hace falta, va a Equivalencias como "Estado de trámites de equivalencias", con el número de solicitud.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Con qué sigue el trámite el estudiante","opciones":["Número de solicitud y DNI","Solo el legajo","Su usuario de Canvas"]},{"id":"c2","tipo":"select","etiqueta":"Con qué entra el asesor","opciones":["Sus credenciales del Campus","Las del estudiante","HubSpot"]},{"id":"c3","tipo":"select","etiqueta":"Por qué dato busca el asesor","opciones":["DNI","Nombre","Carrera"]}]}$pea0$::jsonb, $pea0${"c1":["Número de solicitud y DNI"],"c2":["Sus credenciales del Campus"],"c3":["DNI"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6f0576df-8b20-46b2-8180-1ea9cb819c7a'::uuid and not public.pregunta_en_uso('6f0576df-8b20-46b2-8180-1ea9cb819c7a'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('16dcf1b6-96ee-4654-8701-1d48ab1a7e62'::uuid, 'opcion_multiple', $pea0$El estudiante no está conforme con el resultado de sus equivalencias. ¿Qué hace?$pea0$, $pea0$La revisión se hace sobre el mismo trámite.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '16dcf1b6-96ee-4654-8701-1d48ab1a7e62'::uuid and not public.pregunta_en_uso('16dcf1b6-96ee-4654-8701-1d48ab1a7e62'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '16dcf1b6-96ee-4654-8701-1d48ab1a7e62'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5a886eb7-9cfa-41fd-8454-4aeb4a2dfa1a'::uuid, $pea0$Completa un formulario nuevo de equivalencias.$pea0$, false, 1, $pea0$No se genera un formulario nuevo.$pea0$, null::int, null),
  ('e31eb4d2-5d20-429b-8d31-06cb54555d33'::uuid, $pea0$Pide la revisión desde el Portal de Equivalencias, siguiendo el paso a paso de revisión.$pea0$, true, 2, $pea0$Carga sus datos, la institución, la carrera y el plan.$pea0$, null::int, null),
  ('bb9ff3ac-8427-4cca-83a1-f4ceea16a63c'::uuid, $pea0$Lo reclama por SGEA.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('16dcf1b6-96ee-4654-8701-1d48ab1a7e62'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2ae574aa-1bd4-4583-8c17-591372903920'::uuid, 'clasificar', $pea0$Equivalencia condicional. ¿Qué pasa en cada caso?$pea0$, $pea0$La condicional rige desde el primer día del período que pidió.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Regular condicional","Regular condicional por sugerencia","Libre","Libre, y también sus correlativas"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2ae574aa-1bd4-4583-8c17-591372903920'::uuid and not public.pregunta_en_uso('2ae574aa-1bd4-4583-8c17-591372903920'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '2ae574aa-1bd4-4583-8c17-591372903920'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('27eb6333-64eb-48ef-870e-5b66cd40dd3c'::uuid, $pea0$Hay predictamen y le falta la documentación definitiva$pea0$, false, 1, null, null::int, $pea0$Regular condicional$pea0$),
  ('23a035eb-3379-4505-8089-ba5a516cce82'::uuid, $pea0$Materia sin regla, en análisis$pea0$, false, 2, null, null::int, $pea0$Regular condicional por sugerencia$pea0$),
  ('c63935f5-50e1-4487-893d-9dc40cde0686'::uuid, $pea0$No completa la documentación a la 5.ª semana$pea0$, false, 3, null, null::int, $pea0$Libre$pea0$),
  ('81680d20-042b-41d8-82f8-9f7177a6b832'::uuid, $pea0$Una materia sugerida se rechaza$pea0$, false, 4, null, null::int, $pea0$Libre, y también sus correlativas$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('2ae574aa-1bd4-4583-8c17-591372903920'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('cf6eb2d0-e67b-4c0d-85be-57efc9a252be'::uuid, 'formulario', $pea0$Consulta sobre documentación de equivalencias. Completá.$pea0$, $pea0$Aclarando el tipo de trámite y qué documentación se consulta.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Equivalencias","Trámites","Secretaría Académica"]},{"id":"c2","tipo":"select","etiqueta":"Tipificación","opciones":["Consulta documentación de equivalencias","Estado de trámites de equivalencias","Equivalencias internas por segunda carrera"]}]}$pea0$::jsonb, $pea0${"c1":["Equivalencias"],"c2":["Consulta documentación de equivalencias"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'cf6eb2d0-e67b-4c0d-85be-57efc9a252be'::uuid and not public.pregunta_en_uso('cf6eb2d0-e67b-4c0d-85be-57efc9a252be'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('e55a4545-b352-46b9-866b-72e450b0060e'::uuid, 'ordenar', $pea0$Segunda carrera. Ordená la gestión.$pea0$, $pea0$Las materias con el mismo código y nombre se reconocen solas y no aparecen en la matriz.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', null, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e55a4545-b352-46b9-866b-72e450b0060e'::uuid and not public.pregunta_en_uso('e55a4545-b352-46b9-866b-72e450b0060e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e55a4545-b352-46b9-866b-72e450b0060e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('a53210fc-8348-48ac-8d47-58b6de2a2f8a'::uuid, $pea0$Revisar que el legajo de destino esté creado y que no haya legajos duplicados$pea0$, false, 1, null, 1::int, null),
  ('5edc53c2-e8a0-4497-83b0-96c5a28cbac3'::uuid, $pea0$Consultar la Matriz de Equivalencias Internas con carrera de origen, de destino, plan operativo y resolución$pea0$, false, 2, null, 2::int, null),
  ('2ca01f50-c5bc-44f2-8f5f-b0d9549409b4'::uuid, $pea0$Derivar a Equivalencias como "Equivalencias internas por segunda carrera"$pea0$, false, 3, null, 3::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e55a4545-b352-46b9-866b-72e450b0060e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('086f4caa-2838-4c6f-8a3d-58c0d558d0a7'::uuid, 'opcion_multiple', $pea0$Una materia no figura en la matriz de equivalencias internas. ¿Significa que no se reconoce?$pea0$, $pea0$Mostrale al estudiante cómo identificar su carrera, su plan operativo y la resolución.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '086f4caa-2838-4c6f-8a3d-58c0d558d0a7'::uuid and not public.pregunta_en_uso('086f4caa-2838-4c6f-8a3d-58c0d558d0a7'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '086f4caa-2838-4c6f-8a3d-58c0d558d0a7'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('4cf4809e-0df2-42ad-8245-ae4862f00b1c'::uuid, $pea0$Sí, nunca se reconoce.$pea0$, false, 1, $pea0$No necesariamente.$pea0$, null::int, null),
  ('2a30ac2c-fdfd-434e-830f-03ddfd4029c9'::uuid, $pea0$No: primero mirá si tiene el mismo código y nombre en las dos carreras, porque esas se reconocen solas.$pea0$, true, 2, $pea0$No aparecen en la matriz.$pea0$, null::int, null),
  ('30e1bc22-5a8f-4197-858d-56becf7f53ae'::uuid, $pea0$Depende del CAU.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('086f4caa-2838-4c6f-8a3d-58c0d558d0a7'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('5f3d3fe3-f3dc-49c0-8cce-cfc609612eee'::uuid, 'clasificar', $pea0$Doble titulación: ¿cómo se otorgan las materias por competencia?$pea0$, $pea0$Las condicionales pasan a definitivas cuando egresa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Aprobadas condicionales","Definitivas"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5f3d3fe3-f3dc-49c0-8cce-cfc609612eee'::uuid and not public.pregunta_en_uso('5f3d3fe3-f3dc-49c0-8cce-cfc609612eee'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5f3d3fe3-f3dc-49c0-8cce-cfc609612eee'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('cd0f2428-f562-4f8a-88c7-a1f1360750ce'::uuid, $pea0$Todavía no egresó de la primera carrera$pea0$, false, 1, null, null::int, $pea0$Aprobadas condicionales$pea0$),
  ('9cb526e9-bbd0-4626-82b8-5bd6d49acb14'::uuid, $pea0$Ya egresó de la primera carrera$pea0$, false, 2, null, null::int, $pea0$Definitivas$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5f3d3fe3-f3dc-49c0-8cce-cfc609612eee'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('1435f86e-5a19-4fe6-8f6d-ac2a13ae17c8'::uuid, 'opcion_multiple', $pea0$En doble titulación, ¿cuándo se pide el Seminario Final?$pea0$, $pea0$Va a Equivalencias como "Equivalencias internas por doble titulación".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1435f86e-5a19-4fe6-8f6d-ac2a13ae17c8'::uuid and not public.pregunta_en_uso('1435f86e-5a19-4fe6-8f6d-ac2a13ae17c8'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1435f86e-5a19-4fe6-8f6d-ac2a13ae17c8'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('5d571d4d-9cfc-452e-8b05-c503b028588b'::uuid, $pea0$Al inicio de la segunda carrera.$pea0$, false, 1, $pea0$Hay un requisito previo.$pea0$, null::int, null),
  ('c2ac1f02-068b-4794-8162-27400b2d8252'::uuid, $pea0$Recién después de aprobar el EFIP II.$pea0$, true, 2, $pea0$Así está indicado.$pea0$, null::int, null),
  ('7625c7f5-a530-425f-8b08-56f09afd956e'::uuid, $pea0$Nunca: se reconoce el de la primera.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1435f86e-5a19-4fe6-8f6d-ac2a13ae17c8'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('f509925b-d32b-40c6-864e-4675421975f6'::uuid, 'opcion_multiple', $pea0$Solicitud de baja de la carrera. ¿Qué es cierto? Marcá todas las correctas.$pea0$, $pea0$La única excepción de reintegro son razones institucionales aprobadas por el Vicerrectorado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f509925b-d32b-40c6-864e-4675421975f6'::uuid and not public.pregunta_en_uso('f509925b-d32b-40c6-864e-4675421975f6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f509925b-d32b-40c6-864e-4675421975f6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('34488214-9d11-4743-8253-108d48cf7175'::uuid, $pea0$Se pide en la Mesa de Atención de Alumnos o por autogestión en el portal.$pea0$, true, 1, null, null::int, null),
  ('af3b2137-0aa5-4eaf-8aab-014aa694b08a'::uuid, $pea0$No tiene que deber libros en la biblioteca.$pea0$, true, 2, null, null::int, null),
  ('62113d3d-9afa-4d0f-83fb-769b5807dae9'::uuid, $pea0$No devuelve dinero ni cancela la deuda del semestre.$pea0$, true, 3, null, null::int, null),
  ('207da9cb-5263-4dd4-86ed-d56b090ad573'::uuid, $pea0$Se otorga aunque tenga una inhabilitación académica.$pea0$, false, 4, $pea0$Con inhabilitación no se otorga.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f509925b-d32b-40c6-864e-4675421975f6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('d73a61be-fa5f-4176-8135-075269a026e0'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere darse de baja porque no puede con una materia. ¿Qué le contás?$pea0$, $pea0$Si mantiene la decisión, seguí el circuito de Riesgo de Baja.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd73a61be-fa5f-4176-8135-075269a026e0'::uuid and not public.pregunta_en_uso('d73a61be-fa5f-4176-8135-075269a026e0'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd73a61be-fa5f-4176-8135-075269a026e0'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9a645cf4-394c-4adc-809f-f84f5eff4db9'::uuid, $pea0$Que la baja es la única opción.$pea0$, false, 1, $pea0$Hay otras.$pea0$, null::int, null),
  ('f12b5688-92e3-4a97-8f07-1ee084d1c084'::uuid, $pea0$Que también puede renunciar a la regularidad de esa materia.$pea0$, true, 2, $pea0$Darse de baja de la carrera no es la única opción.$pea0$, null::int, null),
  ('252124bf-cb92-4ced-8b3d-0c0fa8e5534d'::uuid, $pea0$Que le devuelven lo pagado.$pea0$, false, 3, $pea0$La baja no devuelve dinero.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d73a61be-fa5f-4176-8135-075269a026e0'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('42c9dfce-d463-4e8a-830a-2d0dd97e60b8'::uuid, 'formulario', $pea0$Certificado de alumno regular con firma digital. Completá.$pea0$, $pea0$Solo si la entidad pide expresamente firma digital; si no, se descarga del Portal.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Área","opciones":["Trámites","Secretaría Académica","Operación Títulos"]},{"id":"c2","tipo":"select","etiqueta":"Dato obligatorio además de DNI, legajo y carrera","opciones":["El motivo","La foto","El promedio"]},{"id":"c3","tipo":"texto","etiqueta":"Plazo (días hábiles)"}]}$pea0$::jsonb, $pea0${"c1":["Trámites"],"c2":["El motivo"],"c3":["3","tres"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '42c9dfce-d463-4e8a-830a-2d0dd97e60b8'::uuid and not public.pregunta_en_uso('42c9dfce-d463-4e8a-830a-2d0dd97e60b8'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('af7c9316-e00c-45cb-8004-c8964e212ae6'::uuid, 'clasificar', $pea0$¿Cuánto tarda cada pedido?$pea0$, $pea0$El de porcentaje de avance también tarda 10 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["10 días hábiles","5 días hábiles","7 días hábiles"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'af7c9316-e00c-45cb-8004-c8964e212ae6'::uuid and not public.pregunta_en_uso('af7c9316-e00c-45cb-8004-c8964e212ae6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'af7c9316-e00c-45cb-8004-c8964e212ae6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9782c59f-a26c-4dad-8aa7-66a40c154da2'::uuid, $pea0$Certificado de no sanción$pea0$, false, 1, null, null::int, $pea0$10 días hábiles$pea0$),
  ('19c20be8-8a55-4d19-8845-84d349c19655'::uuid, $pea0$Certificado de baja$pea0$, false, 2, null, null::int, $pea0$10 días hábiles$pea0$),
  ('5d753ee5-e8b7-45d9-84e1-46e07c0d1eb8'::uuid, $pea0$Analítico parcial sin programas$pea0$, false, 3, null, null::int, $pea0$5 días hábiles$pea0$),
  ('ea6143c2-3703-45eb-8b4e-c1fe756d5966'::uuid, $pea0$Título en trámite$pea0$, false, 4, null, null::int, $pea0$7 días hábiles$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('af7c9316-e00c-45cb-8004-c8964e212ae6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('c68a9102-3f9a-413e-8f56-c509d48a22d5'::uuid, 'opcion_multiple', $pea0$Un estudiante pide el certificado de baja, pero su legajo sigue activo. ¿Qué hacés?$pea0$, $pea0$Verificá el estado del legajo antes de derivar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'c68a9102-3f9a-413e-8f56-c509d48a22d5'::uuid and not public.pregunta_en_uso('c68a9102-3f9a-413e-8f56-c509d48a22d5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'c68a9102-3f9a-413e-8f56-c509d48a22d5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('623f3bc9-867f-45c8-8238-582c2639576f'::uuid, $pea0$Lo pedís igual a Trámites.$pea0$, false, 1, $pea0$Lo rechazarían.$pea0$, null::int, null),
  ('58183e6e-49b7-4f96-8368-bfb4d458a84b'::uuid, $pea0$Primero se gestiona la baja (por Grupo de Riesgo) y después el certificado.$pea0$, true, 2, $pea0$El certificado de baja se pide solo con el legajo dado de baja.$pea0$, null::int, null),
  ('7c28072a-a8ed-49ea-802d-7e9bb54d320a'::uuid, $pea0$Le das el de alumno regular.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('c68a9102-3f9a-413e-8f56-c509d48a22d5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7b3875af-83f2-4cfb-8de7-c6bb87a2ee2b'::uuid, 'formulario', $pea0$Un estudiante extranjero necesita presentar documentación en Migraciones. Completá.$pea0$, $pea0$El Ministerio no lo acepta por separado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Qué certificado pide","opciones":["Alumno regular con legalización ministerial","Alumno regular común","No sanción"]},{"id":"c2","tipo":"select","etiqueta":"Junto con","opciones":["El analítico con legalización ministerial","El DNI","Nada"]},{"id":"c3","tipo":"select","etiqueta":"Área","opciones":["Secretaría Académica","Trámites","Gestiones N2"]},{"id":"c4","tipo":"texto","etiqueta":"Días hábiles aproximados"}]}$pea0$::jsonb, $pea0${"c1":["Alumno regular con legalización ministerial"],"c2":["El analítico con legalización ministerial"],"c3":["Secretaría Académica"],"c4":["90","noventa"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7b3875af-83f2-4cfb-8de7-c6bb87a2ee2b'::uuid and not public.pregunta_en_uso('7b3875af-83f2-4cfb-8de7-c6bb87a2ee2b'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('7602721f-df5c-40a3-80a7-90c036236e53'::uuid, 'opcion_multiple', $pea0$Para pedir cualquier analítico parcial, ¿qué necesita? Marcá todas las correctas.$pea0$, $pea0$El comprobante de pago vale 3 meses.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '7602721f-df5c-40a3-80a7-90c036236e53'::uuid and not public.pregunta_en_uso('7602721f-df5c-40a3-80a7-90c036236e53'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '7602721f-df5c-40a3-80a7-90c036236e53'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('03d9d1f8-7cc1-409e-8c97-8db055c9622c'::uuid, $pea0$El DNI frente y dorso digitalizado.$pea0$, true, 1, null, null::int, null),
  ('397e3ebc-f027-47dd-8fbc-9ee989c7853c'::uuid, $pea0$El analítico secundario digitalizado.$pea0$, true, 2, null, null::int, null),
  ('de924439-cc57-4609-87cc-f6a6dd6893d5'::uuid, $pea0$La documentación obligatoria de su carrera completa.$pea0$, true, 3, null, null::int, null),
  ('68cf1159-aa5b-42fb-8881-f25d34d8c9df'::uuid, $pea0$La tasa abonada y facturada.$pea0$, true, 4, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('7602721f-df5c-40a3-80a7-90c036236e53'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('548ce0c4-f210-4545-8b0b-e322ee5d5748'::uuid, 'clasificar', $pea0$Analíticos parciales. ¿Cuánto tarda?$pea0$, $pea0$Todos van por HubSpot a Secretaría Académica con DNI y legajo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["5 días hábiles","5 días hábiles más unos 90 en el Ministerio"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '548ce0c4-f210-4545-8b0b-e322ee5d5748'::uuid and not public.pregunta_en_uso('548ce0c4-f210-4545-8b0b-e322ee5d5748'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '548ce0c4-f210-4545-8b0b-e322ee5d5748'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('861840a7-ea44-46dd-8d1e-8495573c7c6f'::uuid, $pea0$Sin programas$pea0$, false, 1, null, null::int, $pea0$5 días hábiles$pea0$),
  ('a8fa65bc-26e1-4727-80a1-2cbe083a8573'::uuid, $pea0$Con programas$pea0$, false, 2, null, null::int, $pea0$5 días hábiles$pea0$),
  ('679fe4c0-1ddd-40dc-8151-3a0fd20e780b'::uuid, $pea0$Con programas y legalización ministerial$pea0$, false, 3, null, null::int, $pea0$5 días hábiles más unos 90 en el Ministerio$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('548ce0c4-f210-4545-8b0b-e322ee5d5748'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('071cdd78-dbb8-4fbb-8637-70d9fafc6b04'::uuid, 'opcion_multiple', $pea0$Una entidad externa no acepta documentación digital y pide el analítico en papel. ¿Qué tiene que presentar?$pea0$, $pea0$El analítico se emite en formato digital.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '071cdd78-dbb8-4fbb-8637-70d9fafc6b04'::uuid and not public.pregunta_en_uso('071cdd78-dbb8-4fbb-8637-70d9fafc6b04'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '071cdd78-dbb8-4fbb-8637-70d9fafc6b04'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9a23f5a9-6ddd-4f32-8873-f15e1d3bb799'::uuid, $pea0$Nada: se imprime el digital.$pea0$, false, 1, $pea0$Impreso pierde validez.$pea0$, null::int, null),
  ('3c78eedf-1121-4e57-8722-d9f0def7b553'::uuid, $pea0$Una nota de la entidad, firmada por ella, que diga que no acepta digital; en el ticket se indica el CAU de envío.$pea0$, true, 2, $pea0$Es la excepción para el papel.$pea0$, null::int, null),
  ('9db4d765-6e46-4b2b-8775-1a4c5882296d'::uuid, $pea0$Un formulario de La Nube.$pea0$, false, 3, $pea0$El analítico se pide solo por ticket.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('071cdd78-dbb8-4fbb-8637-70d9fafc6b04'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('2d2055b1-90da-455b-82b9-185d8bc75e6f'::uuid, 'formulario', $pea0$Constancia de título en trámite para un egresado. Completá lo que validás antes.$pea0$, $pea0$Además, que la documentación esté completa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Estado en SGU","opciones":["Activo o egresado","Inactivo","Baja"]},{"id":"c2","tipo":"select","etiqueta":"En SIDCer el título no tiene que estar","opciones":["Trámite Finalizado","En curso","Observado"]},{"id":"c3","tipo":"select","etiqueta":"Área","opciones":["Operación Títulos","Trámites","Secretaría Académica"]}]}$pea0$::jsonb, $pea0${"c1":["Activo o egresado"],"c2":["Trámite Finalizado"],"c3":["Operación Títulos"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '2d2055b1-90da-455b-82b9-185d8bc75e6f'::uuid and not public.pregunta_en_uso('2d2055b1-90da-455b-82b9-185d8bc75e6f'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('167927ab-e991-4ba6-8357-0d1c995508f6'::uuid, 'clasificar', $pea0$Pedidos de egresados. ¿A qué área van?$pea0$, $pea0$El certificado de horas indica si es de horas cátedra o reloj.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"columnas":["Operación Títulos","Trámites"]}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '167927ab-e991-4ba6-8357-0d1c995508f6'::uuid and not public.pregunta_en_uso('167927ab-e991-4ba6-8357-0d1c995508f6'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '167927ab-e991-4ba6-8357-0d1c995508f6'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8527a950-8494-43b0-88e1-12d88fe76ea4'::uuid, $pea0$Constancia de egreso$pea0$, false, 1, null, null::int, $pea0$Operación Títulos$pea0$),
  ('84743b28-529a-4a29-8321-13a133840bbe'::uuid, $pea0$Certificado de horas$pea0$, false, 2, null, null::int, $pea0$Trámites$pea0$),
  ('53ce9e5a-d50a-4e6a-8941-fac2626353e9'::uuid, $pea0$Título en trámite$pea0$, false, 3, null, null::int, $pea0$Operación Títulos$pea0$)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('167927ab-e991-4ba6-8357-0d1c995508f6'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('aaeb324e-62be-4a0a-8369-becf4e23af97'::uuid, 'opcion_multiple', $pea0$Un egresado de Enfermería quiere ejercer con matrícula provisoria. ¿Qué se le envía, sin costo?$pea0$, $pea0$Se envían además del certificado que corresponda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'aaeb324e-62be-4a0a-8369-becf4e23af97'::uuid and not public.pregunta_en_uso('aaeb324e-62be-4a0a-8369-becf4e23af97'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'aaeb324e-62be-4a0a-8369-becf4e23af97'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('63fe3aab-2ab1-4ff9-861a-d9a6e8738a9b'::uuid, $pea0$Solo el título.$pea0$, false, 1, $pea0$Todavía no lo tiene.$pea0$, null::int, null),
  ('0fcaf335-0865-4da4-83c8-97125b03af08'::uuid, $pea0$El certificado de matrícula y el analítico parcial sin programas.$pea0$, true, 2, $pea0$Lo mismo en Psicología.$pea0$, null::int, null),
  ('e755493f-d5d1-489a-8db7-b54686d8d0f8'::uuid, $pea0$La constancia de alumno regular.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('aaeb324e-62be-4a0a-8369-becf4e23af97'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('28903649-4727-4e3c-828e-676569a0df29'::uuid, 'verdadero_falso', $pea0$El certificado de título en trámite puede imprimirse y seguir valiendo como original.$pea0$, $pea0$Si se imprime, pierde su validez como original.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', null, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '28903649-4727-4e3c-828e-676569a0df29'::uuid and not public.pregunta_en_uso('28903649-4727-4e3c-828e-676569a0df29'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '28903649-4727-4e3c-828e-676569a0df29'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('bfda84b4-1dfd-4fad-876a-6f9fd558699b'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('82c2562f-f470-4a3b-894f-cb1804db1aa7'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('28903649-4727-4e3c-828e-676569a0df29'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('0e5fc6d1-bc50-4989-8fd0-eba8b1724558'::uuid, 'opcion_multiple', $pea0$Un estudiante pide el analítico para cambiarse a otra universidad. ¿Qué tenés en cuenta?$pea0$, $pea0$Lo mismo con programas, constancia de baja o de no sanción para cambiarse.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0e5fc6d1-bc50-4989-8fd0-eba8b1724558'::uuid and not public.pregunta_en_uso('0e5fc6d1-bc50-4989-8fd0-eba8b1724558'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0e5fc6d1-bc50-4989-8fd0-eba8b1724558'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0934493c-c0c2-4f05-8723-cd78377b1ffa'::uuid, $pea0$Nada especial.$pea0$, false, 1, $pea0$Puede estar por darse de baja.$pea0$, null::int, null),
  ('aea69c3f-b4c4-4fac-89e7-f52ae2267a2d'::uuid, $pea0$Aplicás el circuito de Riesgo de Baja, porque puede estar por irse.$pea0$, true, 2, $pea0$Escuchás y ofrecés alternativas de persistencia.$pea0$, null::int, null),
  ('2f23d03d-a4c9-4c33-8980-e3f0f0b23d19'::uuid, $pea0$Le negás el analítico.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0e5fc6d1-bc50-4989-8fd0-eba8b1724558'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('6bcc536a-5929-49a5-86cd-1a62db8ea293'::uuid, 'opcion_multiple', $pea0$¿Hace falta un formulario para pedir un analítico parcial?$pea0$, $pea0$Con programas, la tasa tiene que ser específica de ese trámite.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '6bcc536a-5929-49a5-86cd-1a62db8ea293'::uuid and not public.pregunta_en_uso('6bcc536a-5929-49a5-86cd-1a62db8ea293'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '6bcc536a-5929-49a5-86cd-1a62db8ea293'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('d70b02eb-6628-40bc-8785-a5ea60d223ac'::uuid, $pea0$Sí, el de La Nube.$pea0$, false, 1, $pea0$No.$pea0$, null::int, null),
  ('b340ed77-6840-4b34-89a3-5ef263b03de2'::uuid, $pea0$No: se pide solo por ticket de HubSpot.$pea0$, true, 2, $pea0$A Secretaría Académica.$pea0$, null::int, null),
  ('8a154e01-b4f9-461e-8819-8b62c1d6a84d'::uuid, $pea0$Sí, firmado por el director.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('6bcc536a-5929-49a5-86cd-1a62db8ea293'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('b8e136e4-4a3a-4a34-80c1-44fad25e7062'::uuid, 'opcion_multiple', $pea0$Pagó la tasa del analítico hace 4 meses y aumentó. ¿Qué hace?$pea0$, $pea0$El comprobante de pago vale 3 meses.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b8e136e4-4a3a-4a34-80c1-44fad25e7062'::uuid and not public.pregunta_en_uso('b8e136e4-4a3a-4a34-80c1-44fad25e7062'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b8e136e4-4a3a-4a34-80c1-44fad25e7062'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7f6ee380-8cc7-4fa1-8303-716cfbc78337'::uuid, $pea0$Nada, vale igual.$pea0$, false, 1, $pea0$El comprobante vale 3 meses.$pea0$, null::int, null),
  ('d1b764b2-948a-450c-867b-f4864e6d713c'::uuid, $pea0$Paga la diferencia antes de pedirlo.$pea0$, true, 2, $pea0$Así sigue la gestión.$pea0$, null::int, null),
  ('d12148f6-d780-4d9c-826e-6256ef971be7'::uuid, $pea0$Pide un reintegro.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b8e136e4-4a3a-4a34-80c1-44fad25e7062'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('39553aa9-4e0d-4647-8594-7e14dbc4efe5'::uuid, 'opcion_multiple', $pea0$Doble titulación: ¿qué es cierto? Marcá todas las correctas.$pea0$, $pea0$Antes del beneficio, se verifica que haya iniciado las equivalencias de doble titulación.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":false}$pea0$::jsonb, null, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '39553aa9-4e0d-4647-8594-7e14dbc4efe5'::uuid and not public.pregunta_en_uso('39553aa9-4e0d-4647-8594-7e14dbc4efe5'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '39553aa9-4e0d-4647-8594-7e14dbc4efe5'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('671becb9-586b-473d-8832-4bf0d0a591b6'::uuid, $pea0$No va como segunda carrera.$pea0$, true, 1, null, null::int, null),
  ('3e79f06e-93dc-463b-8317-5a2f3dc2615c'::uuid, $pea0$Si todavía no cumple los requisitos, puede esperar a cumplirlos o pedir un cambio de carrera.$pea0$, true, 2, null, null::int, null),
  ('5ca88715-abfe-4a46-8874-03d322a4a601'::uuid, $pea0$Va a Equivalencias como "Equivalencias internas por doble titulación".$pea0$, true, 3, null, null::int, null),
  ('6c3177d4-8d71-4973-857e-9e0f396e6e4b'::uuid, $pea0$Paga dos matrículas.$pea0$, false, 4, $pea0$Con el beneficio de doble titulación paga una sola.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('39553aa9-4e0d-4647-8594-7e14dbc4efe5'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('87e34bee-cec2-4c2b-8403-a7db1074edd8'::uuid, 'formulario', $pea0$Al pasar de ED a EDH, una estudiante tiene una materia Libre por Nota. Completá.$pea0$, $pea0$Lo que está en curso se pierde.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"campos":[{"id":"c1","tipo":"select","etiqueta":"Condición después del pase","opciones":["Libre por Pase","Regular","Aprobada"]},{"id":"c2","tipo":"select","etiqueta":"Qué tiene que hacer","opciones":["Recursarla","Rendirla libre","Nada"]}]}$pea0$::jsonb, $pea0${"c1":["Libre por Pase"],"c2":["Recursarla"]}$pea0$::jsonb, 3)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '87e34bee-cec2-4c2b-8403-a7db1074edd8'::uuid and not public.pregunta_en_uso('87e34bee-cec2-4c2b-8403-a7db1074edd8'::uuid);

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values ('045f19c6-621a-44ee-85f1-8a7a521bc702'::uuid, 'opcion_multiple', $pea0$El trámite de equivalencias de un estudiante está Finalizado y una materia no aparece en su historial. ¿Qué hacés primero?$pea0$, $pea0$Si hace falta, va a Equivalencias como "Estado de trámites de equivalencias".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb, null, 2)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '045f19c6-621a-44ee-85f1-8a7a521bc702'::uuid and not public.pregunta_en_uso('045f19c6-621a-44ee-85f1-8a7a521bc702'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '045f19c6-621a-44ee-85f1-8a7a521bc702'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('28f58a27-c0aa-4149-874b-dd243f6153d8'::uuid, $pea0$Derivás a SOA.$pea0$, false, 1, $pea0$Primero revisá el detalle.$pea0$, null::int, null),
  ('900d65d6-a7e1-4ab4-8378-42cf72a52073'::uuid, $pea0$Revisás en el seguimiento de equivalencias el detalle de la solicitud y el motivo de rechazo de cada materia.$pea0$, true, 2, $pea0$Ahí se ve qué se otorgó.$pea0$, null::int, null),
  ('c2a0dbf2-f431-4a61-842c-473d2da9945d'::uuid, $pea0$Le decís que inicie otro trámite.$pea0$, false, 3, $pea0$No.$pea0$, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('045f19c6-621a-44ee-85f1-8a7a521bc702'::uuid)
on conflict do nothing;
