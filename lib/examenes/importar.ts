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
  /** Examen de cada módulo: cuántas preguntas se sortean de su pozo y minutos para responder. */
  modulo?: { preguntas: number; tiempo: number };
  modulos: { modulo: string; preguntas: PreguntaExamen[] }[];
};

export type CampoCompletar = { id: string; tipo: "select" | "texto"; etiqueta: string; opciones?: string[] };

/** Las del Probalo más dos tipos solo de examen: "varias" (más de una correcta) y "completar" (formulario). */
export type PreguntaExamen =
  | (PreguntaProbalo & { varias?: boolean })
  | {
      tipo: "formulario";
      enunciado: string;
      opciones: PreguntaProbalo["opciones"];
      explicacion: string;
      campos: CampoCompletar[];
      solucion: Record<string, string[]>;
    };

/**
 * Pregunta de examen. Además del formato del Probalo:
 * - "### varias: …" con "- [x]" en todas las correctas (se elige con casillas).
 * - "### completar: …" con un campo por línea: "- Etiqueta: [A | B | C] = B" (lista) o "- Etiqueta: ___ = valor | otro" (texto).
 */
function leerPreguntaExamen(ruta: string, q: string): PreguntaExamen {
  const [cabeza, ...lineas] = q.split("\n");
  const c = /^(varias|completar):\s*(.+)$/.exec((cabeza ?? "").trim());
  if (!c) return leerPregunta(ruta, q);
  if (c[1] === "varias") return { ...leerPregunta(ruta, ["unica: " + c[2], ...lineas].join("\n")), varias: true };
  const campos: CampoCompletar[] = [];
  const solucion: Record<string, string[]> = {};
  const general: string[] = [];
  for (const cruda of lineas) {
    const l = cruda.trim();
    let m: RegExpExecArray | null;
    if ((m = /^- (.+?):\s*(\[(.+)\]|_{3,})\s*=\s*(.+)$/.exec(l))) {
      const id = `c${campos.length + 1}`;
      const aceptadas = m[4]!.split("|").map((v) => v.trim()).filter(Boolean);
      if (m[3]) {
        const opciones = m[3].split("|").map((v) => v.trim());
        const fuera = aceptadas.find((a) => !opciones.includes(a));
        if (fuera) throw new Error(`La respuesta "${fuera}" no está entre las opciones de "${m[1]}" (${ruta})`);
        campos.push({ id, tipo: "select", etiqueta: m[1]!.trim(), opciones });
      } else {
        campos.push({ id, tipo: "texto", etiqueta: m[1]!.trim() });
      }
      solucion[id] = aceptadas;
    } else if (l.startsWith("> ")) {
      general.push(l.slice(2));
    }
  }
  if (!campos.length) throw new Error(`"completar" sin campos en ${ruta}: ${c[2]}`);
  return { tipo: "formulario", enunciado: c[2]!.trim(), opciones: [], explicacion: general.join(" ").trim(), campos, solucion };
}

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
        .map((q) => leerPreguntaExamen(ruta, q.trim()));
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
    ...(meta.has("modulo") ? { modulo: { preguntas: numero(meta, "modulo", ruta), tiempo: numero(meta, "tiempo_modulo", ruta) } } : {}),
    modulos,
  };
}

const valor = (v: string | number | undefined) => (v === undefined ? "null" : typeof v === "number" ? String(v) : literal(v));

/** Una pregunta y sus opciones. Si ya tiene intentos ("en uso"), no se toca: lo rendido no cambia. */
function sqlPregunta(pid: string, claveOpcion: (k: number) => string, p: PreguntaExamen, modulo: string): string[] {
  const json = (v: unknown) => `${literal(JSON.stringify(v))}::jsonb`;
  const config =
    p.tipo === "formulario"
      ? json({ campos: p.campos })
      : p.columnas
        ? json({ columnas: p.columnas })
        : p.tipo === "opcion_multiple"
          ? json({ una: !p.varias })
          : "null";
  const solucion = p.tipo === "formulario" ? json(p.solucion) : "null";
  // Las de una sola respuesta piden reconocer; completar, ordenar, clasificar y varias piden reconstruir el proceso.
  const dificultad = (p.tipo === "opcion_multiple" && !p.varias) || p.tipo === "verdadero_falso" ? 2 : 3;
  const filas = p.opciones
    .map(
      (o, k) =>
        `  (${id(claveOpcion(k + 1))}, ${literal(o.texto)}, ${o.correcta}, ${k + 1}, ${valor(o.explicacion)}, ${valor(o.posicion)}::int, ${valor(o.grupo)})`,
    )
    .join(",\n");
  const sentencias = [
    `insert into public.preguntas (id, tipo, enunciado_md, explicacion_md, categoria_id, modulo_id, estado, alcance, uso, config, solucion, dificultad)
values (${pid}, '${p.tipo}', ${literal(p.enunciado)}, ${literal(p.explicacion)}, (select id from public.categorias where slug = 'reglamento'),
        ${modulo}, 'publicado', 'global', 'examen', ${config}, ${solucion}, ${dificultad})
on conflict (id) do update set tipo = excluded.tipo, enunciado_md = excluded.enunciado_md, explicacion_md = excluded.explicacion_md,
  modulo_id = excluded.modulo_id, config = excluded.config, solucion = excluded.solucion, dificultad = excluded.dificultad
where not public.pregunta_en_uso(excluded.id);`,
    `delete from public.opciones where pregunta_id = ${pid} and not public.pregunta_en_uso(${pid});`,
  ];
  if (!p.opciones.length) return sentencias;
  return [
    ...sentencias,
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
    // El final reparte su cantidad entre los módulos; lo que falte sale del curso entero.
    const cupo = Math.floor(e.preguntas / e.modulos.length);
    for (const m of e.modulos) {
      s.push(`insert into public.examen_fuentes (id, examen_id, modulo_id, cantidad)
values (${id(`pea-examen-fuente:${e.curso}:${m.modulo}`)}, ${examen}, ${moduloId(e.curso, m.modulo)}, ${Math.max(1, Math.min(cupo, m.preguntas.length))})
on conflict (id) do update set cantidad = excluded.cantidad;`);
      if (e.modulo) {
        s.push(`insert into public.examenes (id, titulo, tipo, modulo_id, cantidad_preguntas, nota_minima, max_intentos, espera_horas,
                             tiempo_limite_min, mezclar, alcance, estado)
values (${id(`pea-examen-modulo:${e.curso}:${m.modulo}`)}, ${literal(`Examen del módulo: ${m.modulo}`)}, 'modulo', ${moduloId(e.curso, m.modulo)}, ${Math.min(e.modulo.preguntas, m.preguntas.length)}, ${e.nota}, ${e.intentos},
        ${e.espera}, ${e.modulo.tiempo}, true, 'global', 'publicado')
on conflict (id) do update set titulo = excluded.titulo, cantidad_preguntas = excluded.cantidad_preguntas,
  nota_minima = excluded.nota_minima, max_intentos = excluded.max_intentos, espera_horas = excluded.espera_horas,
  tiempo_limite_min = excluded.tiempo_limite_min, estado = excluded.estado;`);
      }
    }
    for (const m of e.modulos) {
      m.preguntas.forEach((p, n) => {
        const clave = `${e.curso}:${m.modulo}:${n + 1}`;
        s.push(...sqlPregunta(id(`pea-examen-pregunta:${clave}`), (k) => `pea-examen-opcion:${clave}:${k}`, p, moduloId(e.curso, m.modulo)));
      });
    }
  }
  return s.join("\n\n") + "\n";
}
