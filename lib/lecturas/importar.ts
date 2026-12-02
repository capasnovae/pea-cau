// Convierte las lecturas de repaso (contenido/lecturas/*.md) en SQL: una página al final de cada módulo.
// Sin imports con alias: lo usa también el script de línea de comandos.
import { CURSOS, idDe, literal } from "../lecciones/importar.ts";

export type LecturaArchivo = { titulo: string; curso: string; modulo: string; cuerpo: string };

const id = (clave: string) => `'${idDe(clave)}'::uuid`;

/** Formato: front matter con titulo, curso y modulo; el resto es el Markdown de la lectura. */
export function leerLectura(ruta: string, texto: string): LecturaArchivo {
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
  const modulo = meta.get("modulo") ?? "";
  if (!(curso.modulos as readonly string[]).includes(modulo)) throw new Error(`El módulo "${modulo}" no es del curso ${curso.slug} (${ruta})`);
  const cuerpo = m[2]!.trim();
  if (!cuerpo) throw new Error(`Lectura vacía en ${ruta}`);
  return { titulo: meta.get("titulo") ?? "", curso: curso.slug, modulo, cuerpo };
}

/** Un ítem "página" al final de cada módulo (orden 1000). Solo se pisa mientras el curso sigue en borrador. */
export function armarSqlLecturas(lecturas: LecturaArchivo[]): string {
  const s = ["-- Generado por scripts/importar-lecturas.mts a partir de contenido/lecturas. No editar a mano."];
  for (const l of lecturas) {
    const modulo = id(`pea-modulo:${l.curso}:${l.modulo}`);
    s.push(`insert into public.items (id, modulo_id, orden, titulo, tipo, contenido_md, requisito)
select ${id(`pea-lectura:${l.curso}:${l.modulo}`)}, m.id, 1000, ${literal(l.titulo)}, 'pagina', ${literal(l.cuerpo)}, 'ver'
from public.modulos m where m.id = ${modulo}
on conflict (id) do update set titulo = excluded.titulo, contenido_md = excluded.contenido_md, orden = excluded.orden
where exists (select 1 from public.modulos m join public.cursos c on c.id = m.curso_id
              where m.id = ${modulo} and c.estado = 'borrador');`);
  }
  return s.join("\n\n") + "\n";
}
