// Genera supabase/seed-lecturas.sql: una lectura de repaso al final de cada módulo (contenido/lecturas/*.md).
// Uso: node --experimental-strip-types scripts/importar-lecturas.mts
import { readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { armarSqlLecturas, leerLectura } from "../lib/lecturas/importar.ts";

const raiz = join(import.meta.dirname, "..");
const dir = join(raiz, "contenido", "lecturas");
const lecturas = readdirSync(dir)
  .filter((n) => n.endsWith(".md"))
  .sort()
  .map((n) => leerLectura(`contenido/lecturas/${n}`, readFileSync(join(dir, n), "utf8")));
writeFileSync(join(raiz, "supabase", "seed-lecturas.sql"), armarSqlLecturas(lecturas));
console.log(`${lecturas.length} lecturas generadas`);
