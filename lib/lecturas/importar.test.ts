import { describe, expect, it } from "vitest";
import { idDe } from "../lecciones/importar";
import { armarSqlLecturas, leerLectura } from "./importar";

const ARCHIVO = `---
titulo: "Repaso: Ingreso"
curso: "cursado"
modulo: "Ingreso"
---

## Lo que tenés que saber

- El legajo completo es requisito.

> **Tip:** Revisá siempre el calendario vigente.
`;

describe("leerLectura", () => {
  it("lee el encabezado y deja el cuerpo en Markdown", () => {
    const l = leerLectura("contenido/lecturas/cursado-ingreso.md", ARCHIVO);
    expect(l).toMatchObject({ titulo: "Repaso: Ingreso", curso: "cursado", modulo: "Ingreso" });
    expect(l.cuerpo.startsWith("## Lo que tenés que saber")).toBe(true);
  });

  it("rechaza un módulo que no es del curso", () => {
    expect(() => leerLectura("x.md", ARCHIVO.replace('modulo: "Ingreso"', 'modulo: "Inventado"'))).toThrow(/Inventado/);
  });

  it("rechaza una lectura vacía", () => {
    expect(() => leerLectura("x.md", ARCHIVO.split("---\n\n")[0] + "---\n\n")).toThrow(/vacía/);
  });
});

describe("armarSqlLecturas", () => {
  const sql = armarSqlLecturas([leerLectura("x.md", ARCHIVO)]);

  it("crea un ítem de tipo página al final del módulo, con id estable", () => {
    expect(sql).toContain(`'${idDe("pea-lectura:cursado:Ingreso")}'::uuid`);
    expect(sql).toContain(`'${idDe("pea-modulo:cursado:Ingreso")}'::uuid`);
    expect(sql).toContain("'pagina'");
    expect(sql).toContain("1000");
    expect(sql).toContain("Revisá siempre el calendario vigente.");
  });

  it("solo pisa lo que sigue en borrador", () => {
    expect(sql).toMatch(/where exists \(select 1 from public\.modulos m join public\.cursos c[\s\S]*c\.estado = 'borrador'\)/);
  });
});
