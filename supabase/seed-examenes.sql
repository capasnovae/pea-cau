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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('ee82d884-a6d4-4fc6-8abd-bd634e0609b2'::uuid, 'opcion_multiple', $pea0$Un estudiante de grado en EDH va a cursar 5 materias en el semestre. ¿Qué paga?$pea0$, $pea0$En grado a distancia, de 4 a 6 materias se paga el semestre completo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('33406d3d-9a82-40c6-8470-6245741f6f15'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene deuda de un período anterior y quiere pagar la matrícula actual. ¿Qué pasa con su pago?$pea0$, $pea0$Todo pago va primero a la deuda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('57bc16bc-c91a-4a2c-8bbf-407cb4c3eef0'::uuid, 'opcion_multiple', $pea0$Un estudiante pagó ayer y el ticket sigue pendiente. ¿Qué le decís?$pea0$, $pea0$El pago puede tardar 72 horas hábiles; el reclamo se hace pasado ese plazo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('8a2c3d41-da0b-47d0-8039-b1443e31870e'::uuid, 'opcion_multiple', $pea0$Un estudiante pide que le devuelvan la matrícula porque cambió de opinión. ¿Qué le decís?$pea0$, $pea0$No hay reintegro habitual y la matrícula no se devuelve.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('c8ae3798-6378-481f-82b3-b4c18989358f'::uuid, 'opcion_multiple', $pea0$Una ingresante pagó matrícula y Ticket A, no aprobó materias y no se pudo adaptar. ¿Qué le ofrecés?$pea0$, $pea0$La Garantía de Adaptación es para ingresantes sin materias aprobadas, hasta 2 años del ingreso.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid, 'verdadero_falso', $pea0$El asesor puede pedir la Garantía de Adaptación impersonando al estudiante.$pea0$, $pea0$La autogestión es exclusiva del estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid and not public.pregunta_en_uso('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('2751e5bf-fd51-4c92-8c86-bc201b1c22fe'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('7e358e08-83ea-4450-8dc8-752396b8e985'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('3d58a3b2-7bb2-4cce-8e31-712e390742aa'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('4d6e7e5a-b7a3-4e5e-8d7d-5a8a65859af3'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere darse de baja. ¿Qué es lo primero?$pea0$, $pea0$En una baja: escuchar, ofrecer alternativas y derivar a Grupo de Riesgo sin prometer.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('ad0ba90e-ab9e-42bf-809d-ed3133cb0487'::uuid, 'opcion_multiple', $pea0$Una estudiante tiene el beneficio familiar y le otorgan una beca. ¿Qué pasa?$pea0$, $pea0$Una beca y un beneficio no se acumulan: se aplica el que más conviene.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('94c4ec78-92d0-42c6-8bb6-b99383db7f90'::uuid, 'opcion_multiple', $pea0$Una postulación a beca llegó completa. ¿Qué hacés?$pea0$, $pea0$Completa, se deriva a Becas sin tocar el formulario; incompleta, se cierra y la pide de nuevo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid, 'verdadero_falso', $pea0$Las becas son retroactivas al inicio del semestre.$pea0$, $pea0$Becas y beneficios duran un semestre y no son retroactivos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid and not public.pregunta_en_uso('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('8bd075f1-d096-41b6-8f8e-baeaff84f98b'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('0d13a145-9f6f-4c0a-8eb7-5a63676f5265'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('0b9d9e5b-f015-45eb-8c10-12bbb2997600'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('2f03f221-402e-4cfe-84f7-bd784963bed4'::uuid, 'opcion_multiple', $pea0$Un estudiante con promedio 9 tiene una sola materia para recibirse. ¿Qué beneficio le corresponde?$pea0$, $pea0$Persistencia: 30 % del arancel, promedio 8 y 1 o 2 materias por cursar, una vez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('3093d264-e25d-4002-8470-c22705b0086c'::uuid, 'opcion_multiple', $pea0$¿Qué piden las becas de ayuda económica?$pea0$, $pea0$Ayuda económica: promedio 8, 2 aprobadas y vulnerabilidad comprobable.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('216e57e1-f3cd-4bd9-8aac-f9133cbc61c3'::uuid, 'opcion_multiple', $pea0$Una ingresante quiere rendir su primer parcial virtual desde el celular porque no tiene computadora. ¿Qué le decís?$pea0$, $pea0$Para rendir virtual hace falta una notebook que cumpla los requisitos; tablet y celular no sirven.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('3d619862-2725-46d7-841e-fcf9f33f0527'::uuid, 'opcion_multiple', $pea0$Un estudiante cargó su documentación en Digital Admin hace dos días hábiles y no la ve en Documentos Digitales. ¿Qué hacés?$pea0$, $pea0$Lo cargado en Digital Admin puede tardar hasta 7 días hábiles en verse en Documentos Digitales.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('671e01ac-0e95-4501-84fa-673ca3d5c9d1'::uuid, 'opcion_multiple', $pea0$Una aspirante de 35 años sin el secundario terminado aprobó hasta segundo año. ¿Puede ingresar por el régimen de mayores de 25?$pea0$, $pea0$El régimen de mayores de 25 exige el ciclo básico del secundario aprobado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid, 'verdadero_falso', $pea0$Con cinco o más materias aprobadas en el legajo, el estudiante queda eximido de Universitarios 21.$pea0$, $pea0$Con 5 o más aprobadas en el legajo queda eximido de las dos materias.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid and not public.pregunta_en_uso('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('dbefdfce-0dc8-4f1a-8daa-384bb9840c59'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('b3194b5d-c001-466d-8d7d-23bf48cbcc2d'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('61c51886-ef6c-47fc-8524-8208ed1b7d15'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('47b2137b-1d4f-4d00-8c82-3a6aae0c2e8f'::uuid, 'opcion_multiple', $pea0$Un estudiante perdió el DNI y tiene que completar el legajo. ¿Qué puede presentar mientras tanto?$pea0$, $pea0$Con el DNI perdido o robado, presenta el comprobante del trámite y después el DNI definitivo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('ce42833d-3cf1-438d-8fef-c916932dde59'::uuid, 'opcion_multiple', $pea0$Una estudiante de PD pregunta si tiene que inscribirse a los parciales. ¿Qué le decís?$pea0$, $pea0$En PD los parciales son automáticos; en ED y EDH requieren inscripción.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('1b2ba38c-4bfd-4d9f-8e46-c32372eac28f'::uuid, 'opcion_multiple', $pea0$¿En qué modalidad se rinde el EFIP?$pea0$, $pea0$El EFIP es para carreras de grado en ED y EDH; en PD sigue la Defensa Oral.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('2f69ba99-35ab-4802-8667-0e73e4e4902f'::uuid, 'opcion_multiple', $pea0$Un estudiante pide cambiar de CAU pero tiene un final anotado para la semana que viene. ¿Qué hacés?$pea0$, $pea0$Para cambiar de CAU no puede tener deuda ni un final anotado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid, 'verdadero_falso', $pea0$En EDH se exige el 75 % de asistencia.$pea0$, $pea0$EDH es todo en la plataforma y no tiene asistencia; ED y PD sí exigen 75 %.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid and not public.pregunta_en_uso('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('01410fcb-fad6-4061-8086-36505beb9a4e'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('01b8d52e-93de-403a-8306-fcbbafa25acf'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('401c275b-cd38-41b1-84b0-4b01bcfacbef'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('805d5c7f-5402-4cae-8012-14b37802df19'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene un dato mal en su legajo. ¿Cómo se corrige?$pea0$, $pea0$Los datos se corrigen con la copia del DNI físico, a Gestiones N2.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('4f8efd2c-7c19-4adb-8558-5da18716e479'::uuid, 'opcion_multiple', $pea0$Un estudiante promocionó una materia pero tiene pendiente la correlativa anterior. ¿Qué pasa?$pea0$, $pea0$Con una correlativa pendiente, tiene 60 días para aprobarla; si no, la materia queda Regular.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('ed9336b8-f785-4cc5-82c4-5056e2cffa99'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere renunciar a la regularidad de una materia. ¿Qué es lo más importante que le decís?$pea0$, $pea0$La renuncia a la regularidad es autogestiva e irreversible.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('fe2c8d11-63d9-48d8-8ac5-6e619bc405f1'::uuid, 'opcion_multiple', $pea0$Un ingresante de grado a distancia quiere sumar una materia extra. ¿Qué le decís?$pea0$, $pea0$Los ingresantes no cursan materias extras.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid, 'verdadero_falso', $pea0$El Placement Test de Inglés se puede repetir si el estudiante no está conforme con el nivel.$pea0$, $pea0$Se hace una sola vez por licencia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid and not public.pregunta_en_uso('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('f31e8be8-6ac2-4eea-8e54-02d7bb4f8e5c'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('00a89880-b391-45b1-8c5f-2d2dabad5d3e'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('528eaa8a-a7ef-49ea-810c-da2be635699a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('914dce3b-027d-42e6-8c66-aa084a26e45c'::uuid, 'opcion_multiple', $pea0$Un estudiante le escribió al docente por la mensajería del aula hace tres días y no tuvo respuesta. ¿Qué hacés?$pea0$, $pea0$Pasadas 48 horas sin respuesta por la mensajería del aula, se deriva a SGEA con la captura.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'e3a09525-da75-41c0-827b-bb9e91335610'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('c0320cb7-7061-4ea6-83d6-16a929024ede'::uuid, 'opcion_multiple', $pea0$Un estudiante de Seminario Final quiere cambiar la temática después de la entrega 2. ¿Qué le decís?$pea0$, $pea0$La Línea Temática del TFG no se puede modificar una vez elegida.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('051ed72c-e3aa-4d9c-8092-398d7400eaee'::uuid, 'opcion_multiple', $pea0$¿Cuánto tiempo tiene la CAE para evaluar el TFG?$pea0$, $pea0$La CAE tiene hasta 60 días corridos; la primera devolución, en los primeros 15.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('2b78f637-7b8a-4479-8ca1-48f1037e6dc4'::uuid, 'opcion_multiple', $pea0$Una estudiante con la CAE aprobada vive en otra provincia y pide la Defensa Oral por Zoom. ¿Qué le decís?$pea0$, $pea0$La Defensa Oral es presencial, salvo residencia en el exterior o privación de la libertad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid, 'verdadero_falso', $pea0$Se puede extender la regularidad del Seminario Final para rendir el EFIP II.$pea0$, $pea0$La extensión necesita aprobación del Director y nunca es para el EFIP II.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e056f31b-2649-4a16-888a-e9e306595a6b'::uuid and not public.pregunta_en_uso('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e056f31b-2649-4a16-888a-e9e306595a6b'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('0a7fe758-c4a3-4a5c-80c3-830d43602600'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('c4a555f5-b2db-4794-813a-3bb41644026e'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e056f31b-2649-4a16-888a-e9e306595a6b'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('480af981-8bf2-432b-87e6-307c14a883e3'::uuid, 'opcion_multiple', $pea0$¿Cómo se compone la nota final del TFG?$pea0$, $pea0$La nota final pondera 60 % Seminario + CAE y 40 % Defensa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('63217d13-b3f3-4d31-89ca-82c05d526bdd'::uuid, 'opcion_multiple', $pea0$Un egresado pregunta cuándo le llega el título. ¿Qué le decís?$pea0$, $pea0$El título está "en proceso": tarda unos 120 días; no se comprometen plazos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('fbb20cc0-35b5-48fe-8377-a6bacc19b010'::uuid, 'opcion_multiple', $pea0$Un certificado con firma digital le figura Finalizado al estudiante, pero dice que no le llegó. ¿Qué hacés?$pea0$, $pea0$Los trámites finalizados o no recibidos se reenvían desde la plataforma, sin derivar.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('e99988e3-067f-4ea8-8040-a5651279a878'::uuid, 'verdadero_falso', $pea0$Un documento con firma digital impreso conserva su validez como original.$pea0$, $pea0$Vale como original solo en formato digital.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e99988e3-067f-4ea8-8040-a5651279a878'::uuid and not public.pregunta_en_uso('e99988e3-067f-4ea8-8040-a5651279a878'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e99988e3-067f-4ea8-8040-a5651279a878'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('97ff0f45-bb90-4cc4-8c8b-b043e1e11eae'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d43b4a16-06aa-4724-80a2-090dc50aa8d1'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e99988e3-067f-4ea8-8040-a5651279a878'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('efc707bb-99e1-4c66-8523-f573b01ccbff'::uuid, 'opcion_multiple', $pea0$El check de visado no aparece en el legajo de un estudiante. ¿Qué hacés?$pea0$, $pea0$Si el visado no aparece, se esperan 72 horas y después se deriva a Operación Títulos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('71f3f667-bc5e-4b0d-846d-c1d4d54872aa'::uuid, 'opcion_multiple', $pea0$Para enviar un título al CAU, ¿qué tiene que figurar?$pea0$, $pea0$Para el envío: SIDCer finalizado y SGU "Disponible para Retirar/Enviar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('6fedf1d8-1eed-4496-8cc1-9b0e765108ee'::uuid, 'opcion_multiple', $pea0$Una estudiante sacó 7 en el primer parcial y 4 en el segundo. ¿Qué puede recuperar?$pea0$, $pea0$Se recupera con menos de 5, ausente, o para llegar a 7; un 7 nunca se recupera.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('6b3afa95-80a5-4f8b-824d-01d0a8dd197a'::uuid, 'opcion_multiple', $pea0$Un estudiante entregó tarde un TP de una materia MEC. ¿Qué pasa con la nota?$pea0$, $pea0$En MEC y MAP, la entrega tarde descuenta 5 puntos por día, sin bajar de 5.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('ee98a708-8905-4a3c-86e4-a361a481b66b'::uuid, 'opcion_multiple', $pea0$Un estudiante quiere anular la inscripción a un final que es en 5 días. ¿Puede?$pea0$, $pea0$El final se pide con 4 días corridos y se anula hasta 8 días antes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('faf73d8a-dbc1-479d-8a79-6dd7ddfaf018'::uuid, 'opcion_multiple', $pea0$Un estudiante empezó el final, Klarway se cerró y le quedó un 2. ¿Qué corresponde?$pea0$, $pea0$Si empezó y Klarway lo cortó, se pide la anulación; si no pudo entrar, se reprograma.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid, 'verdadero_falso', $pea0$En PD los finales se pueden reprogramar por formulario.$pea0$, $pea0$En PD los finales no se reprograman; el resto, por formulario del supervisor.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'd2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid and not public.pregunta_en_uso('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'd2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('e322a5da-42d6-46b4-826a-1e3f122cbc81'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('affc4c51-58ef-475e-8fbc-1e866c011fd7'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('d2030eff-26f9-4e5f-8cc7-0e51003bfef1'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('077960fb-f933-4db8-8945-de5c510f524b'::uuid, 'opcion_multiple', $pea0$¿Cuántas oportunidades tiene un estudiante con una materia Regular?$pea0$, $pea0$Regular: final de 30 preguntas, 18 meses y 3 oportunidades.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('e129c4f5-6b51-40bd-8a15-68dc16ef1dcb'::uuid, 'opcion_multiple', $pea0$Un estudiante quedó Libre por nota. ¿Cómo es su final?$pea0$, $pea0$Libre por nota: 50 preguntas, 3 meses y una oportunidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('8f131ee0-57d9-46fd-8439-2a24e3b0e1ce'::uuid, 'opcion_multiple', $pea0$¿Qué es la promoción directa?$pea0$, $pea0$Promoción directa: todo con 7 o más.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid, 'verdadero_falso', $pea0$Con 5 o 6 en los dos parciales, el estudiante puede ir al integrador para promocionar.$pea0$, $pea0$Si saca 7 en el integrador, promociona; su nota reemplaza aunque baje.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid and not public.pregunta_en_uso('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('9068b4c5-504a-44aa-864e-c4153e477e35'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('8c242470-8856-4f2c-81b1-b574831395fc'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('b11ca051-acf6-4f45-87c6-aa77ab233c6a'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('cef76224-e90a-4cb4-84bf-246ed9c89c7d'::uuid, 'opcion_multiple', $pea0$El final de una materia Regular se aprueba con:$pea0$, $pea0$El final regular se aprueba con 4.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('ccf419d1-cf05-4e93-81f9-fc885e3b0e3f'::uuid, 'opcion_multiple', $pea0$Un estudiante de Práctica Profesional pidió organización y en Soy Siglo le figura "Aprobado". ¿Ya tiene organización?$pea0$, $pea0$En el pedido de asignación, "Aprobado" no es asignación: se confirma con los datos en "Revisar".$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('90d60392-8ffb-4e24-866a-f5ac7dc604be'::uuid, 'opcion_multiple', $pea0$Una estudiante quiere hacer la Práctica Solidaria en una protectora de animales. ¿Qué le decís?$pea0$, $pea0$La organización tiene que trabajar en forma directa con personas, en derechos humanos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid, 'verdadero_falso', $pea0$Las materias de proceso se pueden rendir libres si el estudiante no cumple.$pea0$, $pea0$No se promocionan ni se rinden libres: si no cumple, recursa.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid and not public.pregunta_en_uso('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('41006d2d-6a15-42f8-84af-a4149dd34fba'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('9ee6679e-b45b-49f4-8316-da4253d7cde5'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('1f5154c0-113d-426f-85ee-a22c9ce48ebc'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('3b1ace29-465b-41eb-8fd0-205a0281609e'::uuid, 'opcion_multiple', $pea0$¿Quiénes rinden el EFIP?$pea0$, $pea0$El EFIP es solo para grado a distancia.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('524023c1-0fdc-4fde-862a-2d80f23a01c7'::uuid, 'opcion_multiple', $pea0$La organización le pide al estudiante que firme el convenio de la Práctica Profesional. ¿Qué le decís?$pea0$, $pea0$El estudiante no firma ni presenta convenios: se firman de forma digital en Soy Siglo.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('868a66bf-6d3e-4fcf-86ad-774210b72da2'::uuid, 'opcion_multiple', $pea0$Un estudiante tiene un 0 en un parcial que rindió hace tres días y no recibió nada. ¿Qué hacés?$pea0$, $pea0$Hay 10 días hábiles de auditoría y 7 para notificar; en ese lapso no se deriva.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('93dac230-8b0b-4076-80f6-482a00722c4e'::uuid, 'opcion_multiple', $pea0$¿En qué instancia puede el estudiante ofrecer prueba?$pea0$, $pea0$El descargo es la única instancia para ofrecer prueba.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('d2321667-0c37-4fad-87e7-cf111343f540'::uuid, 'opcion_multiple', $pea0$¿Qué consecuencia tiene un apercibimiento (falta grave)?$pea0$, $pea0$Falta grave: 0, materia libre y registro.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid, 'verdadero_falso', $pea0$El recurso jerárquico se ofrece de entrada a cualquier estudiante sancionado.$pea0$, $pea0$No se ofrece de entrada; solo se interviene si ya lo presentó.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid and not public.pregunta_en_uso('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('7374d2d1-77bf-44c2-886f-9ce34458f0c4'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('36879f09-c572-4540-8b8d-b2941bef8881'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('4f98afbb-6dd6-4c2e-8b92-617dcc82cfdd'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('61f38a66-eb21-4a79-869d-f7c46e98a620'::uuid, 'opcion_multiple', $pea0$Un estudiante copió más del 50 % de un TP. ¿Qué tipo de falta es?$pea0$, $pea0$Copia de más del 50 %: falta grave y materia libre.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('f2ca6f84-0e52-45a9-8ce3-8cec370dfbeb'::uuid, 'opcion_multiple', $pea0$Una estudiante con discapacidad visual pide más tiempo en los exámenes por primera vez. ¿Qué hacés?$pea0$, $pea0$La primera vez: CUD en Digital Admin y derivación a Accesibilidad.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('fb41fbab-f2b7-4f6f-8185-aba267237214'::uuid, 'opcion_multiple', $pea0$Un estudiante con el check de discapacidad necesita más tiempo en su próximo final. ¿Cómo se pide?$pea0$, $pea0$Con el check, la extensión de tiempo de cada examen va a Sistema Q.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('e42e25ac-5766-436e-86a1-453579d93d31'::uuid, 'verdadero_falso', $pea0$Los ajustes razonables pueden incluir recortar contenidos del programa.$pea0$, $pea0$Nunca se recortan contenidos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'e42e25ac-5766-436e-86a1-453579d93d31'::uuid and not public.pregunta_en_uso('e42e25ac-5766-436e-86a1-453579d93d31'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'e42e25ac-5766-436e-86a1-453579d93d31'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('85c2f910-831d-408c-8760-8fe5141a33ca'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('03a5169e-616f-46b0-823e-d0e135f0b025'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('e42e25ac-5766-436e-86a1-453579d93d31'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('59f2c9ee-3187-41e6-8db9-f17da23e673e'::uuid, 'opcion_multiple', $pea0$Un estudiante está muy angustiado con los finales. ¿A dónde lo orientás?$pea0$, $pea0$El Gabinete de Bienestar tiene encuentros individuales que se piden desde La Nube.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('093f3533-907c-4977-8804-5486999913e6'::uuid, 'opcion_multiple', $pea0$¿Cuál de estos ajustes existe para estudiantes con discapacidad?$pea0$, $pea0$Los ajustes incluyen hasta el 100 % más de tiempo y otros apoyos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('8b57be0d-d33e-4f8f-8b70-ee1ad6367a50'::uuid, 'opcion_multiple', $pea0$Un estudiante de viaje ve "No tienes permiso para acceder a este recurso" en Canvas. ¿Qué le decís?$pea0$, $pea0$Ese mensaje lo genera Microsoft por inicios desde distintos lugares: se resuelve restableciendo la contraseña.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('e0887aeb-6d69-41f5-800e-68df95974e39'::uuid, 'opcion_multiple', $pea0$Un estudiante no puede recuperar su contraseña. ¿Quién hace el recupero?$pea0$, $pea0$El recupero de contraseña lo hace siempre el estudiante.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('549df374-09a8-4ccb-823f-0eb46f3744d3'::uuid, 'opcion_multiple', $pea0$Una materia no aparece en Canvas: se inscribió hace un día y el cursado empezó. ¿Qué hacés?$pea0$, $pea0$Se deriva recién pasadas 72 horas desde la inscripción o el inicio del cursado.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid, 'verdadero_falso', $pea0$En un TP autocorregible, entrar solo a mirar el TP no cambia la nota.$pea0$, $pea0$Cuenta como un nuevo intento: vale el último.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '5fb30a34-20e3-4244-8811-f7a506438eea'::uuid and not public.pregunta_en_uso('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '5fb30a34-20e3-4244-8811-f7a506438eea'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('91400bdc-8515-4d12-8215-109f71143741'::uuid, $pea0$Verdadero$pea0$, false, 1, null, null::int, null),
  ('d797fbc6-39c0-4fec-82e0-c0931ec3de8b'::uuid, $pea0$Falso$pea0$, true, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('5fb30a34-20e3-4244-8811-f7a506438eea'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('9b70690c-65c2-4859-87cd-02310092bdb1'::uuid, 'opcion_multiple', $pea0$Un estudiante no entra a eBook21 pero sí al Portal y a Canvas. ¿Qué corresponde?$pea0$, $pea0$Si solo falla eBook21, se pide el blanqueo de la biblioteca.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('270b7328-cf9e-453a-8354-1a680f15951b'::uuid, 'opcion_multiple', $pea0$Una estudiante rinde mañana y no se registró en Klarway. ¿Qué le decís?$pea0$, $pea0$Klarway se usa en PC o Mac y el registro tarda hasta 24 horas hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('fdb58703-be37-4941-8ae1-b57fe0260743'::uuid, 'opcion_multiple', $pea0$Un estudiante de ED no se inscribió al parcial en el plazo. ¿Qué pasa?$pea0$, $pea0$Fuera de plazo, el sistema asigna una fecha automáticamente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid, 'verdadero_falso', $pea0$Desde la primera semana se puede inscribir a los dos parciales.$pea0$, $pea0$No hace falta esperar a rendir el primero.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = 'f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid and not public.pregunta_en_uso('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, 'f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('412116b4-63e7-4fb1-8ffd-1abbede32a0a'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('08c7023e-43da-4291-85f3-1928e94d16bb'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('f975a48e-262f-4d53-86c4-14beda1ca0de'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('9d69dc4f-8ca6-4ff0-8da5-85124680736c'::uuid, 'opcion_multiple', $pea0$Durante un examen online algo falla. ¿Qué tiene que hacer el estudiante?$pea0$, $pea0$Si algo falla, captura con fecha y hora.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('cc42715a-62f7-4260-88f2-cade2d79bd59'::uuid, 'opcion_multiple', $pea0$¿Qué hace falta durante el examen en Klarway?$pea0$, $pea0$Klarway pide programas cerrados, rostro validado, buena luz y micrófono encendido.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('cd19251c-cc8b-4585-88aa-305731c79c8f'::uuid, 'opcion_multiple', $pea0$Una estudiante de ED quiere pasarse a EDH y tiene un final anotado. ¿Qué le decís?$pea0$, $pea0$El cambio de modalidad se pide en fecha, sin deuda y sin finales pendientes.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('f36b9982-d293-4d68-80da-e8d0b8d24321'::uuid, 'opcion_multiple', $pea0$En un cambio de modalidad, ¿qué pasa con las materias que está cursando?$pea0$, $pea0$Aprobadas y regulares se conservan; cursando y libres por nota se recursan.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('1ecbd581-7673-4986-8931-5c00320c7cd7'::uuid, 'opcion_multiple', $pea0$¿Cómo se analiza una equivalencia?$pea0$, $pea0$Se comparan programas, no nombres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('fa573e29-fcbc-401c-8056-ce97faba976f'::uuid, 'opcion_multiple', $pea0$Un pedido de equivalencia con regla, ¿cuánto tarda?$pea0$, $pea0$Con regla, 3 días hábiles; sin regla, programas, tutor y 30 días hábiles.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid, 'verdadero_falso', $pea0$Si la equivalencia es condicional, la documentación se completa hasta la quinta semana de cursado.$pea0$, $pea0$Si no, las materias quedan libres.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', null)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);

delete from public.opciones where pregunta_id = '83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid and not public.pregunta_en_uso('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid);

insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, '83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
  ('17f03012-150c-44c1-83e9-86cf1c7a6ccd'::uuid, $pea0$Verdadero$pea0$, true, 1, null, null::int, null),
  ('74ade634-20d9-4557-8c2c-2e2fa55ee3a2'::uuid, $pea0$Falso$pea0$, false, 2, null, null::int, null)
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso('83dbcc04-5cc7-426e-86af-55f48a603a1e'::uuid)
on conflict do nothing;

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('c93104ee-a480-4adc-811c-0e6a98a8e882'::uuid, 'opcion_multiple', $pea0$El tutor rechazó la materia que sugirió el estudiante, pero le reconoció otra. ¿Es un error?$pea0$, $pea0$El tutor decide la equivalencia y puede otorgar otra materia distinta de la sugerida.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('dced14af-02d7-4c7b-8331-73fa589741c5'::uuid, 'opcion_multiple', $pea0$Un estudiante pide la baja. ¿Qué le aclarás?$pea0$, $pea0$La baja no devuelve lo pagado ni cancela la deuda.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('c8ad6ed9-43ab-4503-8432-5f375ddf1af4'::uuid, 'opcion_multiple', $pea0$Un estudiante necesita un certificado de alumno regular. ¿Cuál le sirve?$pea0$, $pea0$El certificado de alumno regular del Portal tiene plena validez.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('3c0cb440-ed9c-4676-8e34-09c3ad2936c2'::uuid, 'opcion_multiple', $pea0$Para una segunda carrera, ¿qué tiene que estar listo antes de derivar a Equivalencias?$pea0$, $pea0$Segunda carrera: legajo de destino creado, sin duplicados, y derivación con los dos legajos.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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

insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values ('9da0402a-f354-44a9-820c-441cf4fa4860'::uuid, 'opcion_multiple', $pea0$¿Qué necesita un analítico parcial?$pea0$, $pea0$El analítico parcial necesita documentación completa y tasa vigente.$pea0$, (select id from public.categorias where slug = 'reglamento'),
        '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid, 'publicado', 'global', 'examen', $pea0${"una":true}$pea0$::jsonb)
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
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
