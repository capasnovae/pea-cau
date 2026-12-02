// Genera supabase/seed-examenes.sql: el banco de preguntas de examen y un examen final por curso
// (contenido/examenes/*.md).
// Uso: node --experimental-strip-types scripts/importar-examenes.mts
import { readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { armarSqlExamenes, leerExamen } from "../lib/examenes/importar.ts";

const raiz = join(import.meta.dirname, "..");
const dir = join(raiz, "contenido", "examenes");
const examenes = readdirSync(dir)
  .filter((n) => n.endsWith(".md"))
  .sort()
  .map((n) => leerExamen(`contenido/examenes/${n}`, readFileSync(join(dir, n), "utf8")));
writeFileSync(join(raiz, "supabase", "seed-examenes.sql"), armarSqlExamenes(examenes));
const preguntas = examenes.reduce((n, e) => n + e.modulos.reduce((k, m) => k + m.preguntas.length, 0), 0);
console.log(`${examenes.length} exámenes finales y ${preguntas} preguntas de examen generados`);
