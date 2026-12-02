-- Generado por scripts/importar-lecturas.mts a partir de contenido/lecturas. No editar a mano.

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '004355de-4c7e-4d3f-8f9d-0aa7d72f5e0a'::uuid, m.id, 1000, $pea0$Repaso: Aranceles y pagos$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página. Leela de corrido y volvé a la tabla de derivaciones cuando tengas un caso.

## Las reglas que no cambian

- **La matrícula es semestral** y tiene que estar paga y activa para rendir parciales, finales o la defensa.
- **Primero la deuda.** Con deuda anterior no puede pagar lo del período actual: todo pago se aplica primero a la deuda.
- **El pago tarda unas 72 horas hábiles** en acreditarse. Que pague con anticipación y guarde el comprobante.
- **La matrícula no se reintegra**: cubre la vinculación (usuario, legajo, accesos y licencias).
- **El asesor no ofrece** reintegros, anulaciones de pagos, traspasos entre alumnos ni excepciones arancelarias: eso lo analiza Grupo de Riesgo.

## Cuánto paga en grado (ED y EDH)

| Materias en el semestre | Qué paga |
|---|---|
| 1 a 3 | Matrícula + paquete de hasta 3 |
| 4 a 6 | Matrícula + semestre completo (Ticket A + Ticket B) |
| Empieza en el Subperíodo B | Matrícula + Ticket B, hasta 3 materias |
| Extras | Hasta 2 por semestre, sin becas ni beneficios |

En PD hay paquetes de 1, 3, 4 o 6 materias. Pregrado y ciclos de complementación tienen paquete de hasta 4 materias.

## Paso a paso: Garantía de Adaptación

1. Validá los requisitos: ingresante, al menos una matrícula y un ticket pagos, sin materias aprobadas del primer semestre, hasta 2 años desde el ingreso y una sola vez por legajo.
2. Avisale que las materias Regulares o Libres vuelven a Cursando.
3. La pide el estudiante en el Portal: Gestiones, Iniciar Trámites, "Garantía de Adaptación". El asesor no la hace por él.
4. Si va con un pase o tiene varios legajos, es manual por N2: primero la garantía y después el pase, nunca al revés.

## Paso a paso: anular un pago

1. Antes de las 18 h del mismo día: se anula y no aparece en el resumen.
2. Hasta 48 horas después: se devuelve con una nota de crédito por el mismo importe.
3. Pasadas las 48 horas: no es anulación, es un Riesgo de Baja.

> **Error común:** pensar que anular un pago "deja todo como estaba". Salvo en el pago duplicado, genera deuda (el arancel ya está facturado), da de baja administrativa el legajo y se pierde el descuento por medio de pago.

## A quién derivar

| Caso | Área | Plazo |
|---|---|---|
| Pago no imputado (pasadas 72 h hábiles) | SOPER, según el medio de pago | 3 días hábiles |
| Pago imputado en otro concepto, período o legajo | SOPER: "Traspaso de aranceles por pago imputado erróneamente" | 3 días hábiles |
| Traspaso entre alumnos (solo los casos previstos) | SOPER: "Traspaso de aranceles entre alumnos" | 10 días hábiles |
| El Portal no genera un ticket | Cobranzas | 3 días hábiles |
| Anulación de ticket por excepción | Cobranzas | 2 días hábiles |
| Deuda que no podés explicar | SOPER: "Análisis motivo de deuda" | 3 días hábiles |
| Libre deuda con error y sin deuda real | Tesorería: "Libre Deuda Administrativo" | 72 horas hábiles |
| Baja o reintegro asociado a una baja | Grupo de Riesgo: "Riesgo de baja" | Contacto en 72 h hábiles |

> **Tip:** antes de derivar un ticket que no se genera, intentá generarlo desde el Portal. Y antes de anular un ticket, probá desde la botonera del Portal, SGU o Campus.

## Para recordar

- Recupero: dos o más matrículas sin pagar, solo ED y EDH, y el 60 % de descuento solo si paga el semestre completo de una vez.
- Nota de crédito por período no cursado: reconoce aranceles de cursado, nunca la matrícula; se pide desde el botón.
- Con dos tarjetas, si la segunda operación falla, se anula el pago entero.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '76245ecd-e9fa-4ed3-80a7-b09b0791dd31'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select 'c4031f21-ed41-493b-8f0d-1deb124d6501'::uuid, m.id, 1000, $pea0$Repaso: Becas y beneficios$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Beca o beneficio

| | Beca | Beneficio |
|---|---|---|
| Se otorga por | Mérito: nivel académico y regularidad | Una situación o cualidad del estudiante |
| Mira lo académico | Sí | No |
| Ejemplos | Talentos en situación vulnerable, mejor promedio, alto rendimiento | Familiar directo, segunda carrera, doble titulación, empresa amiga, persistencia |

## Las reglas que valen para todas

- **Valen por un semestre** y se renuevan a pedido del estudiante.
- **No son retroactivas**: aplican desde que se verifica la documentación completa.
- **No se suman entre sí** (beca con beca, beca con beneficio): se aplica la que más conviene.
- **Sí se suman con una promoción**: primero la beca y después la promoción.

## Paso a paso: un ticket de "Solicitud de beca"

1. Mirá en el listado de becas de SGU si ya está aplicada: si lo está, lo resolvés en el momento.
2. Revisá la documentación y los requisitos académicos.
3. Si falta algo, cerrá el ticket con un comentario público que diga qué corregir y que vuelva a postularse.
4. Si está todo bien, derivá a Becas completando solo la nota interna. La respuesta final la da Becas.

> **Error común:** derivar a Becas la Beca Santander, la Beca Empresa de Negocio o las becas de CAU Social. No son de Becas de Siglo 21 o se gestionan en esos CAU.

## Las becas en números

| Beca | Descuento | Horas de retribución |
|---|---|---|
| Talentos en situación vulnerable | 50 % o 70 % | 8 o 10 horas semanales |
| Mejor promedio del colegio | 50 % de los aranceles | 8 horas semanales |
| Alto rendimiento | 30 % de los aranceles | 4 horas semanales |

## Beneficio de persistencia

- **Sobre los aranceles, 30 %:** promedio general de 8 o más (con aplazos) y 1 o 2 materias por cursar. Una sola vez en la carrera. Lo pide el estudiante en el Portal; el asesor no puede pedirlo con el botón de imitar.
- **Sobre la matrícula, 50 %:** automático con el check de validación académica en SGU.

## Para recordar

- Los beneficios van por HubSpot a Becas y tardan 3 días hábiles.
- Segunda carrera nunca aplica a egresados de otras instituciones.
- Quien tiene beca debe informar cualquier cambio en su situación económica o académica.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '7dd9fd98-5e03-4d1b-8cea-6b5288e2a78b'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '92eef66d-7e7c-4b16-811c-e5a1d8e60519'::uuid, m.id, 1000, $pea0$Repaso: Ingreso$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Las reglas que no cambian

- **El correo registrado es el canal oficial.** Mantenerlo actualizado es responsabilidad del estudiante.
- **Para rendir virtual hace falta una notebook** con cámara y micrófono que cumpla todos los requisitos: la tablet o el celular no sirven.
- **El legajo completo es requisito**: solicitud de inscripción firmada, DNI vigente, secundario completo, 2 fotos color 3x3 y ficha médica.
- **Universitarios 21** son dos materias que hay que aprobar para inscribirse a materias de cuarto cuatrimestre.

## Plazos para completar el legajo

| Nivel | Plazo | Si no lo completa |
|---|---|---|
| Grado | 1 año y medio | No se reinscribe al 4.º período |
| Pregrado | 1 año | No se reinscribe al 3.º período |

## Lo que se rechaza al cargar la documentación

- El DNI descargado de Mi Argentina: no tiene el lugar de nacimiento. Va el DNI físico, frente y dorso.
- Un certificado de buena salud: solo vale la ficha médica del modelo oficial, firmada por un profesional matriculado.
- El secundario sin legalizar por el ministerio, la institución y la Universidad.

> **Tip:** cuando te pidan la solicitud de inscripción o la ficha médica, compartí siempre el enlace oficial de La Nube.

## Paso a paso: cargar la documentación

1. El estudiante la carga en Digital Admin, siguiendo el instructivo de La Nube.
2. Puede tardar hasta 7 días hábiles en verse en Documentos Digitales.
3. Las copias las certifica el CAU o la sede, un juez de paz, el registro civil o un escribano público.

> **Error común:** aceptar una copia certificada por la secretaría de un juzgado. No sirve.

## Casos especiales

- **Extranjeros:** convalidar el título secundario es obligatorio; la documentación del exterior va legalizada y, si no está en español, traducida por Traductor Público Nacional.
- **Mayores de 25 sin secundario:** presentan una carta a la Rectora con su documentación; recibirla no implica la admisión.
- **Eximición de Universitarios 21:** llegar a 5 o más materias aprobadas en el legajo. Una equivalencia externa por una de esas dos materias no alcanza.

## Para recordar

- Sin analítico, sirve una constancia de título en trámite que diga que no adeuda materias.
- El Módulo 0 se habilita un mes antes del inicio de clases; las dudas van al tutor virtual por Canvas.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = 'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = 'c07fdef2-d72d-4f2c-8aa6-1b2ba9d7227f'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select 'ce990843-f470-4311-83d5-705e1dd0d90d'::uuid, m.id, 1000, $pea0$Repaso: Modalidades$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página. En el CAU trabajamos con ED, EDH y PD.

## Las tres modalidades de un vistazo

| | ED | EDH | PD |
|---|---|---|---|
| Cursado | Canvas + encuentros en el CAU | Todo en la plataforma | Presencial con telepresencia |
| Asistencia | 4 encuentros obligatorios por materia, 75 % | No aplica | 75 %, con la App Siglo 21 |
| Parciales | Con inscripción | Con inscripción | Automáticos |
| Final | Escrito | Escrito | Escrito online + oral |
| Después del Seminario Final | EFIP | EFIP | Defensa Oral, sin EFIP |

> **Tip:** quienes necesitan ajustes razonables rinden en su sede o CAU, aunque cursen EDH.

## Paso a paso: cambio de CAU

1. Verificá que no tenga deuda administrativa ni una mesa de final pedida.
2. Revisá con él que su carrera se dicte en el CAU de destino.
3. El estudiante completa el formulario de cambio de CAU, dentro del calendario de trámites.
4. El ticket va a Gestiones N2, "Cambio de CAU". Tarda 3 días hábiles.

> **Error común:** prometer un pase a un CAU Social (Maldonado, Asunción y Warmi, Abra Pampa). Están excluidos.

## Paso a paso: corregir datos del legajo

1. Verificá si ya mandó la copia del DNI físico, frente y dorso; si no, pedísela.
2. Derivá a Gestiones N2 como "Modificación de datos en el legajo".
3. Se corrigen todos los datos del DNI, no solo el que pidió. Si a un campo no le corresponde cambio, va "S/D".

## A quién derivar

| Caso | Área | Plazo |
|---|---|---|
| Cambio de CAU | Gestiones N2 | 3 días hábiles |
| Cambio de carrera | Trámites: "Cambio de carrera" | Hasta 5 días hábiles |
| Cambio de plan de estudio | Trámites | — |
| Corrección de datos o reapertura de legajo | Gestiones N2 | — |

## Para recordar

- En un cambio de carrera queda registrado que acepta perder las materias Cursando y Libre por Nota.
- Si quiere dejar de estudiar, no es una baja de legajo: es el circuito de Riesgo de Baja.
- El Seminario Final mantiene la regularidad siempre.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '4b76d45b-9828-41e8-8e9f-c2cd2148e1b0'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '20cb0063-deab-421c-89b8-bd9e7709e9c6'::uuid, m.id, 1000, $pea0$Repaso: Cursado$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Las reglas que no cambian

- **Se inscribe en el período del Calendario Académico**: cerrado el período, no hay inscripción.
- **Correlativas:** regulares para inscribirse; aprobadas para aprobar o promocionar.
- **Para materias de cuarto cuatrimestre**, además, Universitarios 21 aprobado.
- **Conocer las fechas es responsabilidad del estudiante**: el calendario se publica cada año en el Portal y en La Nube.

## Cuántas materias por semestre

| | Al inicio | Extras |
|---|---|---|
| Grado, ED y EDH | Hasta 6 | + 2 |
| Pregrado, ED y EDH | Hasta 4 | + 2 |
| PD | Hasta 8 | — |
| Ingresantes | Sin extras | — |

## Cómo se organiza Distancia

- 2 semestres con 2 subperíodos de 9 semanas cada uno.
- 1.er parcial entre las semanas 1 y 4; 2.º parcial entre la 5 y la 8; semana 9, recuperatorios e integradores.

## Paso a paso: renunciar a la regularidad

1. Contale que pierde la regularidad para siempre.
2. En el Portal: Materias, Inscripción a Materias, pestaña Habilitadas, elige la materia Regular.
3. "Inscribirme", ingresa el código de conformidad y "Dar de baja".
4. No se deriva: solo registrás la tipificación "Renuncia de Regularidad de Materia".

> **Error común:** pedir antes de tiempo el reproceso de una condición. Se reprocesa sola a las 72 horas del fin del cursado.

## A quién derivar

| Caso | Área | Plazo |
|---|---|---|
| Condición que no cambió pasadas 72 h | Operativo SOA | 3 días hábiles |
| Extensión de regularidad por fuerza mayor | Operativo SOA | 5 días hábiles |
| Inscripción por excepción (ED y EDH) | Gestiones N2 | 3 días hábiles |
| Anular una inscripción fuera de período, sin actividad | Gestiones N2 | 3 días hábiles |
| El docente no responde en 48 h hábiles | SGEA | 3 días hábiles |
| Materia "SIN TUTORÍA" con inscripciones cerradas | SGEA | — |
| Reproceso de Idioma | SGEA | — |

## Para recordar

- Verano: solo reinscriptos, hasta 4 materias, mínimo 15 inscriptos para abrir y sin becas.
- Inglés: 10 niveles, avance y Final Test con 70 %; salir con "log out" para guardar el progreso.
- Electivas: solo las habilitadas para su carrera; idiomas y Práctica Solidaria no cuentan.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = 'e3a09525-da75-41c0-827b-bb9e91335610'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = 'e3a09525-da75-41c0-827b-bb9e91335610'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '020ef268-8574-4775-8503-98c9dfa941ce'::uuid, m.id, 1000, $pea0$Repaso: Trabajo final$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Las tres etapas del TFG

1. **Seminario Final:** un cuatrimestre con 4 entregas parciales por Canvas. Regulariza con 2 de las 3 primeras aprobadas con 50 % o más y la Entrega 4 aprobada.
2. **Comisión Académica Evaluadora (CAE):** empieza cuando Seminario Final queda Regular. Dura hasta 60 días corridos y la primera devolución llega en los primeros 15.
3. **Defensa Oral:** presencial en el Campus, ante un tribunal.

## Paso a paso: pedir la Defensa Oral

1. La CAE habilita la defensa.
2. Paga la Tasa de Graduación y arranca el visado solo (hasta 10 días hábiles).
3. En ED y EDH, necesita el EFIP II aprobado (salvo Licenciatura en Educación).
4. Pide la mesa con el formulario dentro de los 30 días corridos de la habilitación.
5. TFG coordina la mesa en hasta 10 días hábiles.

> **Error común:** pensar que la fecha se puede cambiar. Una vez pedida, la defensa no se anula ni se reprograma.

## La nota final

| Instancia | Peso |
|---|---|
| Seminario Final + CAE | 60 % |
| Defensa Oral | 40 % |

Las dos tienen que estar aprobadas, en una escala de 4 a 10. Con menos de 4, recursa Seminario Final con un nuevo TFG.

> **Tip:** las citas van con normas APA. Omitirlas es una falta por plagio, no un error de formato.

## Para recordar

- En pregrado, la evaluación integral es Integración Profesional - Estudio del Caso.
- El TFG es individual.
- Defensa virtual solo para privados de la libertad o residentes en el exterior, con documentación.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = 'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = 'd51876dc-9913-421a-8cf0-44f5895e5c2b'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '884be470-0310-4c04-873a-66b31efb56c0'::uuid, m.id, 1000, $pea0$Repaso: Título y colación$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Las reglas que no cambian

- **El trámite de titulación empieza solo** a los 15 días hábiles del egreso: no se pide por ticket.
- **El título tarda unos 120 días** desde que el legajo queda como Egresado, con la documentación completa.
- **Si pregunta cómo va**, le decís que está en proceso: no comprometés plazos por tu cuenta.

## Las etapas que muestra el Portal

| Etapa | Mensaje en el Portal | Tiempo aproximado |
|---|---|---|
| Validación | "Tu trámite de titulación está en curso" | 75 días |
| Legalización | "Tu título está en proceso de legalización" | 40 días |
| Despacho | "Título disponible para enviar/retirar" | 5 días |

Desde la legalización lo sigue en SIDCer con su DNI. Si SIDCer y el Portal no coinciden, vale SIDCer.

## Los cuatro visados del analítico

| Visado | Qué revisa |
|---|---|
| Documental | Datos personales y documentación |
| Administrativo | Tasa de graduación pagada y Libre Deuda Administrativo |
| Biblioteca | Sin material pendiente |
| Proceso CAE | Trabajo final aprobado |

> **Error común:** mandar todos los reclamos de visado a Operación Títulos. Allí van solo los del visado documental; los otros, a su área.

## A quién derivar

| Caso | Área |
|---|---|
| Pasaron 15 días hábiles y no arrancó la titulación | Operación Títulos: "Inicio de trámite de titulación" |
| Título intermedio | Operación Títulos: "Título Intermedio" |
| Envío del título al CAU | Correo: "Envío de Título" |
| Duplicado, reimpresión o rectificación | Operación Títulos |
| Sin check de validación académica pasadas 72 h | Operación Títulos: "Carga de validación académica" |

> **Tip:** antes de pedir el envío, en SGU el título tiene que figurar "Título Disponible para Retirar/Enviar". No alcanza con que SIDCer diga "Trámite Finalizado".

## Para recordar

- Un documento con firma digital se comparte por medios digitales: impreso, pierde su validez como original.
- Título intermedio: materias del 1.° al 6.° semestre (con Inglés), EFIP I si cursa a distancia, tasa y legajo completo.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '8c20971f-24fa-4481-895a-3d84f2bc0384'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '501e6f84-ccb9-4196-84f2-24dfd6cd1e9d'::uuid, m.id, 1000, $pea0$Repaso: Trabajos y exámenes$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Los trabajos prácticos

- Cada materia tiene **4 TP obligatorios**: para regularizar aprueba al menos 3 con 5 o más.
- **MEC y MAP:** se rehacen sin límite dentro del cronograma y vale la última nota. La entrega tarde resta 5 puntos por día, sin bajar de 5.
- **MIA y MIP:** una sola entrega, en la fecha del calendario; si no entrega, es 0 y promedia. En MIP el TP4 es obligatorio.

## Parcial, recuperatorio e integrador

| | Preguntas | Duración | Quién lo rinde |
|---|---|---|---|
| Parcial | 20 | 40 min | Todos; aprueba con 5 (9 correctas) |
| Recuperatorio | — | 40 min | Menos de 5 o ausente en un parcial, o para llevar a 7 un parcial si el otro ya es 7 o más |
| Integrador | 30 | 60 min | Desaprobó o faltó a los dos, o los aprobó con 5 o 6 |

> **Error común:** pensar que la nota nueva solo cuenta si es mejor. En el recuperatorio y en el integrador la nota nueva reemplaza a la anterior, sea mayor o menor.

## Plazos de inscripción

| Instancia | Inscripción | Anulación |
|---|---|---|
| Recuperatorio o integrador | Hasta 24 h antes | Hasta 48 h antes |
| Final | Con al menos 4 días corridos | Hasta 8 días corridos antes |
| EFIP | Hasta 6 días corridos antes | Hasta 7 días antes |

> **Tip:** si se anota a un recuperatorio o integrador y no se presenta, la nota es 0 y cuenta para la materia. Recordale que anule a tiempo.

## ¿Reprogramación o anulación por excepción?

- **Reprogramación (ED y EDH):** no puede rendir en la fecha asignada y no inició el examen. Hasta 4 por examen, a Sistema Q.
- **Anulación por excepción:** inició el examen, la plataforma o la Universidad lo cortó y quedó una nota. A Sistema Q.
- **Ninguna de las dos:** motivos personales como enfermedad, viaje o mudanza.
- **PD:** los finales no se reprograman; lo demás, solo por motivos previstos y por el formulario del supervisor.

## Para recordar

- La revisión de preguntas se pide en Klarway al terminar: 10 minutos en parciales y 15 en finales.
- Para rendir: DNI vigente, matrícula paga, inscripción y 15 minutos de tolerancia.
- En ED y EDH la nota del sistema es la definitiva; en PD, la del oral.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '831fe14c-2f13-4c3f-872b-08ecde33344e'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select 'a0a2f2be-ae4a-464e-8243-297ca25df98c'::uuid, m.id, 1000, $pea0$Repaso: Aprobación$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Las tres condiciones

| Condición | TP | Parciales | Correlativas | Final |
|---|---|---|---|---|
| Regular | 3 de 4 con 5 o más | 2 con 5 o más | — | Sí |
| Promoción directa | 3 de 4 con 7 o más | 2 con 7 o más | Aprobadas | No |
| Promoción indirecta | 4 de 4 con 7 o más | Con 5 o 6 | Aprobadas | No |

En la condición regular puede mediar un recuperatorio o un integrador.

## El final

| | Preguntas | Para aprobar | Vigencia |
|---|---|---|---|
| Regular | 30 | 4 (14 correctas) | 18 meses y 3 oportunidades |
| Libre por nota | 50 | 24 correctas | 3 meses y 1 oportunidad |

## Paso a paso: ¿en qué condición queda?

1. Contá los TP aprobados y con qué nota.
2. Mirá la nota final de cada parcial, después de recuperatorio o integrador.
3. Revisá si las correlativas están aprobadas.
4. Compará con la tabla: si no llega a promoción pero cumple lo regular, rinde final.

> **Error común:** pedir el 75 % de asistencia en EDH. Se pide en ED y PD; en EDH no aplica.

## Para recordar

- En PD, en MEC, MIA y MAP, el final suma un oral si aprueba el escrito (en MIP no).
- Idiomas no tiene promoción indirecta.
- Si cumplió la promoción pero la correlativa sigue regular, tiene 60 días para aprobarla; si no, la materia queda Regular.

_Borrador a validar. Fuente: las lecciones de este módulo y de Cursado._$pea0$, 'ver'
from public.modulos m where m.id = 'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = 'ded24f8c-0a3b-444b-8201-48f555f45573'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '62ba3c34-f356-4142-8f11-292ed38921f0'::uuid, m.id, 1000, $pea0$Repaso: Materias especiales$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Las materias de proceso

No se promocionan ni se rinden libres: si no se cumplen las condiciones, quedan Libres y se recursan.

| | Práctica Solidaria | Práctica Profesional |
|---|---|---|
| Organización | Social, con acción directa en derechos humanos | Organización o profesional independiente |
| Carga | Carga horaria completa | 250 horas |
| Nota de la organización | 5 o más | 7 o más |
| TP | 3 de 4, con el TP4 aprobado | 3 de 4, con el TP4 aprobado |
| Costo | Sin costo | — |

## Paso a paso: Práctica Profesional

1. Se inscribe antes del viernes anterior al inicio de clases, sin excepción.
2. Asiste al taller preparatorio, que es obligatorio.
3. Entra a Soy Siglo con su correo institucional, sin registrarse.
4. Pide que la Universidad le asigne una organización o propone una propia.
5. Confirma la asignación viendo la organización y el tutor en "Revisar": el estado "Aprobado" no alcanza.

> **Error común:** pedirle al estudiante que firme el convenio. Los convenios marco y anexo se firman de forma digital en Soy Siglo: el estudiante no firma ni presenta nada.

## El EFIP (solo grado en ED y EDH)

| | EFIP I | EFIP II |
|---|---|---|
| Para rendirlo | Seminario de Práctica Regular, o el Módulo EFIP I cursando o Regular, y correlativas aprobadas | Todas las materias aprobadas, Seminario Final Regular, visado del analítico y sin deuda |
| Para qué es requisito | Para cursar Seminario Final | Para la defensa del TFG |

> **Tip:** aprobar el Seminario de Práctica no aprueba el EFIP I: igual tiene que rendirlo.

## Para recordar

- Ciencias de la Salud (Nutrición, Psicología, Terapia Ocupacional y Kinesiología) no usa Soy Siglo: todo lo gestiona su coordinador.
- El seguro de la práctica rige del primer al último día de clases.
- Eximición de idiomas: solo con una certificación internacional comprobable.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '0ba24b95-30a6-4f75-88ec-f101f5bc73ed'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '140c9707-b970-41db-8693-93256ebde00c'::uuid, m.id, 1000, $pea0$Repaso: Normas$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Faltas y sanciones

| Sanción | Falta | Qué implica | Dónde queda |
|---|---|---|---|
| Advertencia | — | No es sanción, sin consecuencias académicas | — |
| Llamado de atención | Leve | 0 en la actividad | Solo en el legajo |
| Apercibimiento | Grave | 0 y la materia queda Libre | Legajo y analítico |
| Suspensión | Muy grave | Además, 6 o 12 meses sin cursar ni rendir | Legajo y analítico |
| Expulsión | Gravísima | Definitiva; se comunica a todo el Sistema Universitario Nacional | Legajo y analítico |

## Ejemplos que más llegan al CAU

- Copia menor al 50 % en un TP: falta leve.
- Copia mayor al 50 %: falta grave.
- En exámenes online, leer en voz alta, usar auriculares, desviar la mirada en forma sostenida, tapar la cámara o bajar el micrófono: falta leve. Si se suma otra anomalía leve en el mismo examen, pasa a grave.

## Paso a paso: procedimiento disciplinario

1. Después del examen, la Universidad tiene 10 días hábiles para auditarlo.
2. Si detecta una irregularidad, tiene hasta 7 días hábiles más para notificar al correo registrado.
3. El estudiante tiene 5 días hábiles para su descargo, por el medio que indica la notificación. Es la única instancia para ofrecer prueba.
4. La respuesta llega en 7 días hábiles.
5. Si no está de acuerdo: Recurso de Reconsideración y, después, Recurso Jerárquico.

> **Error común:** derivar un cambio de nota mientras corre la auditoría. No se deriva: que espere la notificación formal.

> **Tip:** el descargo nunca va por HubSpot, y el Recurso Jerárquico no se ofrece de manera proactiva.

## Para recordar

- Las sanciones las resuelve la Universidad, no el CAU.
- "Consulta sanciones" a SOA - Legalidad solo si tiene 0 sin motivo, pasó el plazo y no hay notificación en Tu Carpeta.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '2594b0a0-0047-4677-845e-19307b8d00ef'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '74a9fc77-0325-4063-8ae6-e1d41d55943f'::uuid, m.id, 1000, $pea0$Repaso: Acompañamiento$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Accesibilidad y ajustes razonables

- Para declarar una discapacidad presenta el **CUD o un certificado de un profesional idóneo**, cargado solo en Digital Admin, en un único PDF.
- Quien rinde con ajustes lo hace en la **sede o CAU asignado**, acompañado por el personal que designe la Universidad.

## Paso a paso: primera solicitud

1. Verificá que el CUD esté cargado en Digital Admin con su etiqueta.
2. Derivá a Accesibilidad con "Ajustes acordados por discapacidad": DNI, legajo, la solicitud detallada y el correo actualizado.
3. El especialista la contacta por mail. Plazo: 72 horas hábiles.

## ¿Adónde va el pedido?

| Situación | Área |
|---|---|
| Primera solicitud de ajustes | Accesibilidad |
| Ya tiene el check y pide extensión de tiempo para un examen | Sistema Q: "Extensión de tiempo del examen – Discapacidad" |
| Sin check ni tickets previos | Accesibilidad, con el CUD, un certificado o un informe |

## Qué ajustes existen

| Sí | No |
|---|---|
| Extensión de tiempo (hasta el 100 %) | Recorte de contenidos del programa |
| Cambios en la modalidad de examen | Apoyo terapéutico individual |
| Intérprete de Lengua de Señas, subtitulado, lectores de pantalla, lupas | |
| Reasignación de fechas, mobiliario adaptado, digitalización de contenidos | |

## Gabinete de Bienestar

- Acompaña la organización del estudio, aprender a estudiar y el manejo de las emociones.
- Tiene ciclos de preparación para el EFIP y la Defensa Oral.
- Se pide un encuentro individual desde la sección del Gabinete en La Nube.

> **Error común:** creer que el Gabinete es solo para presenciales. Es para todas las modalidades, también ED y EDH.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '68dfd532-3a2f-4662-8fc5-75c65d7f8f0a'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '77b9da08-80dd-4510-8d6e-fa64ea000b08'::uuid, m.id, 1000, $pea0$Repaso: Portal y aula$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Una sola cuenta para todo

Con el usuario institucional (usuario@soysiglo.21.edu.ar) y su contraseña entra al Portal, a Canvas y a Klarway. A los ingresantes los datos les llegan al mail que informaron, y pueden demorar hasta 48 horas hábiles.

## Paso a paso: no puede entrar

1. Impersoná desde SGU y verificá en Perfil el correo institucional. Si figura un "-", migrás con el botón Migrar.
2. Fijate si falla una plataforma o todas. Ante una caída masiva no se deriva: se espera.
3. Que borre cookies y caché, o pruebe otro navegador o una ventana de incógnito.
4. Si olvidó la contraseña, la recupera el propio estudiante desde el recupero institucional. El enlace llega al mail personal registrado.
5. Si sigue sin entrar, derivás "Error Plataformas" con plataforma, descripción, validaciones, DNI, legajo y captura.

> **Error común:** pedir la contraseña del estudiante o anotarla en un ticket. Nunca.

## Las reglas de la contraseña

- De 8 a 256 caracteres, con 3 de 4 tipos (mayúsculas, minúsculas, números, especiales).
- Sin el nombre ni el correo.
- Con 10 intentos fallidos en menos de 60 segundos se bloquea un minuto.

## A quién derivar

| Caso | Derivación |
|---|---|
| La materia no aparece en Canvas pasadas 72 h | "Descarga de materia en Nuevo SAM" |
| Materia vacía que no es de las que no tienen cápsula | Contenido: "Materias sin contenido" |
| Material que está en Canvas pero no funciona | Contenido: "Error en contenido" |
| Nota de TP autocorregible que cambió sin volver a entrar | "Carga de nota TP corrección automática" |
| Entra a todo menos a eBook21 | "Blanqueo de Contraseña E-Book" |

> **Tip:** en las MEC vale el último intento del TP. Entrar solo a mirarlo cuenta como un intento nuevo y reemplaza la nota.

## Para recordar

- Las dudas de contenido de una materia van al docente por la mensajería del Aula Virtual.
- El simulador de pagos es estimativo: la estimación vale 24 horas.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '30ea230c-fdc6-41a9-8eee-304ca7965041'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '5cb13170-f52d-4ebf-84b2-6669b2c5630a'::uuid, m.id, 1000, $pea0$Repaso: Exámenes online$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Klarway

- Los exámenes online se rinden con la app Klarway, de escritorio, para PC y algunas Mac.
- Antes hay que **registrarse una vez** con DNI o pasaporte, en un lugar iluminado, con fondo liso y sin auriculares. El registro se valida en hasta 24 horas hábiles.

## Paso a paso: el día del examen

1. Cerrar los programas.
2. Entrar con las credenciales del Portal.
3. Validar el rostro.
4. Aceptar las condiciones.

Conviene buena luz, batería al 80 % o cargador, micrófono encendido y un lugar silencioso.

> **Error común:** pensar que los auriculares están permitidos si no habla con nadie. Usar auriculares, bajar el micrófono o tapar la cámara son faltas según el Régimen General de Sanciones.

## Paso a paso: inscribirse a un examen (ED y EDH)

1. Portal de Estudiantes: Exámenes, Nueva inscripción.
2. Elige la materia, el lugar, la fecha y la franja horaria.
3. Revisa el resumen y confirma con "Inscribirme al examen".

Si no se inscribe dentro del plazo, el sistema le asigna una fecha automáticamente: que la revise en el Portal. En PD los parciales se asignan según el cronograma.

## Si Klarway falla

- Rindiendo desde casa: una captura del error con fecha y hora visibles, enviada por Consulta Alumnos, Área Tecnológica, Sistema de Examen. También puede contactar a su CAU.
- Klarway y el empadronamiento van a Sistema Q, no a SITA.

> **Tip:** si falta a un parcial, recuperatorio o integrador queda Ausente y no se reprograma; en un final, además, pierde una oportunidad.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '8c4605a5-9df3-4fd3-8577-00afba728ba5'::uuid and c.estado = 'borrador');

insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select '010a5680-c963-444e-8820-6fdf6ce89a33'::uuid, m.id, 1000, $pea0$Repaso: Trámites$pea0$, 'pagina', $pea0$Lo esencial del módulo en una página.

## Cambio de modalidad: qué pasa con cada materia

| Materia | Después del pase |
|---|---|
| Aprobada | Sigue aprobada |
| Regular | Sigue regular, con las reglas de la modalidad nueva |
| Cursando o Libre por Nota | Libre por Pase: la recursa |
| Seminario de Práctica regular, entre ED y EDH | Conserva la regularidad |
| Seminario Final regular | Se mantiene siempre |

Para el CAU, el pase entre ED y EDH es un cambio de submodalidad: va a Gestiones N2 y tarda hasta 5 días hábiles. Se pide en las fechas del calendario de trámites, con libre deuda y legajo completo.

## Equivalencias

- Se comparan contenidos, objetivos, bibliografía y nivel, no solo el nombre.
- No hay reconocimiento parcial y se reconoce como máximo el 70 % del plan de destino.
- Práctica Solidaria, Práctica Profesional y Seminario Final no se dan por equivalencia externa.

| Tipo | Qué se presenta | Plazo |
|---|---|---|
| Con regla (con predictamen) | Analítico y plan legalizados | 3 días hábiles |
| Sin regla | Además, los programas legalizados; lo analiza un tutor | 30 días hábiles |

## Paso a paso: pedir equivalencias externas

1. En el Portal de Equivalencias elige "externas" y carga sus datos, la institución, la carrera y el plan de origen.
2. Marca las materias aprobadas; las que no figuran las agrega a mano.
3. En las materias sin regla adjunta el programa y los contenidos mínimos.
4. Carga la documentación, acepta los términos y recibe el número de solicitud por correo.

> **Error común:** inscribir a alguien dando por hecho que le van a otorgar las equivalencias. Una "Regular condicional" vence en la 5.ª semana si no completa la documentación.

## Certificados: a quién va cada uno

| Pedido | Área | Plazo |
|---|---|---|
| Alumno regular | Se descarga del Portal | En el momento |
| Alumno regular con firma digital | Trámites | 3 días hábiles |
| No sanción, porcentaje de avance o baja | Trámites | 10 días hábiles |
| Analíticos parciales | Secretaría Académica | 5 días hábiles |
| Título en trámite | Operación Títulos | 7 días hábiles |

> **Tip:** si pide un analítico para cambiarse de universidad, puede estar por darse de baja: aplicá el circuito de Riesgo de Baja.

## Para recordar

- La baja no devuelve dinero ni cancela la deuda del semestre.
- Segunda carrera y doble titulación van a Equivalencias, cada una con su tipificación.

_Borrador a validar. Fuente: las lecciones de este módulo._$pea0$, 'ver'
from public.modulos m where m.id = '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = '6e4190d9-c64f-44b2-86d1-aefc20de8215'::uuid and c.estado = 'borrador');
