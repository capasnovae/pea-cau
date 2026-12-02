// Convierte los exámenes escritos a mano (contenido/examenes/*.md) en SQL: el banco de preguntas de examen
// y un examen final por curso.
// Sin imports con alias: lo usa también el script de línea de comandos.
import { CURSOS, idDe, leerPregunta, literal, type PreguntaProbalo } from "../lecciones/importar.ts";

export type ExamenArchivo = {
  titulo: string;
  curso: string;
  /** Cuántas preguntas se sortean en cada intento. */
  preguntas: number;
  /** Porcentaje para aprobar. */
  nota: number;
  intentos: number;
  /** Horas de espera después de agotar los intentos. */
  espera: number;
  /** Minutos para responder. */
  tiempo: number;
  modulos: { modulo: string; preguntas: PreguntaProbalo[] }[];
};

const id = (clave: string) => `'${idDe(clave)}'::uuid`;
const moduloId = (curso: string, modulo: string) => id(`pea-modulo:${curso}:${modulo}`);

function numero(meta: Map<string, string>, clave: string, ruta: string): number {
  const v = Number(meta.get(clave));
  if (!Number.isInteger(v) || v <= 0) throw new Error(`Falta "${clave}" (número entero) en ${ruta}`);
  return v;
}

/** Formato: front matter con la configuración; "## Módulo" y, debajo, preguntas con el formato del Probalo. */
export function leerExamen(ruta: string, texto: string): ExamenArchivo {
  const m = /^---\n([\s\S]*?)\n---\n([\s\S]*)$/.exec(texto);
  if (!m) throw new Error(`Falta el encabezado en ${ruta}`);
  const meta = new Map(
    m[1]!.split("\n").map((l) => {
      const i = l.indexOf(":");
      return [l.slice(0, i).trim(), l.slice(i + 1).trim().replace(/^"(.*)"$/, "$1")] as [string, string];
    }),
  );
  const curso = CURSOS.find((c) => c.slug === meta.get("curso"));
  if (!curso) throw new Error(`Curso desconocido en ${ruta}: ${meta.get("curso")}`);
  const modulos = m[2]!
    .split(/^## /m)
    .slice(1)
    .map((bloque) => {
      const [cabeza, ...resto] = bloque.split("\n");
      const modulo = cabeza!.trim();
      if (!(curso.modulos as readonly string[]).includes(modulo)) throw new Error(`El módulo "${modulo}" no es del curso ${curso.slug} (${ruta})`);
      const preguntas = resto
        .join("\n")
        .split(/^### /m)
        .slice(1)
        .map((q) => leerPregunta(ruta, q.trim()));
      return { modulo, preguntas };
    });
  return {
    titulo: meta.get("titulo") ?? "",
    curso: curso.slug,
    preguntas: numero(meta, "preguntas", ruta),
    nota: numero(meta, "nota", ruta),
    intentos: numero(meta, "intentos", ruta),
    espera: numero(meta, "espera", ruta),
    tiempo: numero(meta, "tiempo", ruta),
    modulos,
  };
}

const valor = (v: string | number | undefined) => (v === undefined ? "null" : typeof v === "number" ? String(v) : literal(v));

/** Una pregunta y sus opciones. Si ya tiene intentos ("en uso"), no se toca: lo rendido no cambia. */
function sqlPregunta(pid: string, claveOpcion: (k: number) => string, p: PreguntaProbalo, modulo: string): string[] {
  const config = p.columnas
    ? `${literal(JSON.stringify({ columnas: p.columnas }))}::jsonb`
    : p.tipo === "opcion_multiple"
      ? `${literal(JSON.stringify({ una: true }))}::jsonb`
      : "null";
  const filas = p.opciones
    .map(
      (o, k) =>
        `  (${id(claveOpcion(k + 1))}, ${literal(o.texto)}, ${o.correcta}, ${k + 1}, ${valor(o.explicacion)}, ${valor(o.posicion)}::int, ${valor(o.grupo)})`,
    )
    .join(",\n");
  return [
    `insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config)
values (${pid}, '${p.tipo}', ${literal(p.enunciado)}, ${literal(p.explicacion)}, (select id from public.categorias where slug = 'reglamento'),
        ${modulo}, 'publicado', 'global', 'examen', ${config})
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config
where not public.pregunta_en_uso(excluded.id);`,
    `delete from public.opciones where pregunta_id = ${pid} and not public.pregunta_en_uso(${pid});`,
    `insert into public.opciones (id, pregunta_id, texto, es_correcta, orden, explicacion, posicion_correcta, grupo)
select x.id, ${pid}, x.texto, x.correcta, x.orden, x.explicacion, x.posicion, x.grupo from (values
${filas}
) as x(id, texto, correcta, orden, explicacion, posicion, grupo)
where not public.pregunta_en_uso(${pid})
on conflict do nothing;`,
  ];
}

/** El banco de preguntas de examen y un examen final por curso (integrador con el curso como fuente). */
export function armarSqlExamenes(examenes: ExamenArchivo[]): string {
  const s: string[] = ["-- Generado por scripts/importar-examenes.mts a partir de contenido/examenes. No editar a mano."];
  for (const e of examenes) {
    const examen = id(`pea-examen:${e.curso}`);
    const pozo = e.modulos.reduce((n, m) => n + m.preguntas.length, 0);
    s.push(`insert into public.examenes (id, titulo, tipo, curso_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values (${examen}, ${literal(e.titulo)}, 'integrador', ${id(`pea-curso:${e.curso}`)}, ${Math.min(e.preguntas, pozo)}, ${e.nota}, ${e.intentos},
        ${e.espera}, ${e.tiempo}, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;`);
    s.push(`insert into public.examen_fuentes (id, examen_id, curso_id)
values (${id(`pea-examen-fuente:${e.curso}`)}, ${examen}, ${id(`pea-curso:${e.curso}`)})
on conflict do nothing;`);
    for (const m of e.modulos) {
      m.preguntas.forEach((p, n) => {
        const clave = `${e.curso}:${m.modulo}:${n + 1}`;
        s.push(...sqlPregunta(id(`pea-examen-pregunta:${clave}`), (k) => `pea-examen-opcion:${clave}:${k}`, p, moduloId(e.curso, m.modulo)));
      });
    }
  }
  return s.join("\n\n") + "\n";
}
