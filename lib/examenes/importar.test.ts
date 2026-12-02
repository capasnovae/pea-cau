import { describe, expect, it } from "vitest";
import { idDe } from "../lecciones/importar";
import { armarSqlExamenes, leerExamen } from "./importar";

const ARCHIVO = `---
titulo: "Examen final: Cursado y modalidades"
curso: "cursado"
preguntas: 10
nota: 80
intentos: 3
espera: 24
tiempo: 20
---

## Ingreso

### unica: Un estudiante subió el DNI de Mi Argentina. ¿Qué le decís?

- [ ] Que está bien.
  > No trae el lugar de nacimiento.
- [x] Que cargue el DNI con frente y dorso.
  > Es lo que pide el legajo.

> El DNI de Mi Argentina no sirve.

### vf: La ficha médica se reemplaza con un certificado de buena salud.

- [ ] Verdadero
- [x] Falso

> Solo vale el modelo oficial.

## Modalidades

### unica: ¿Qué modalidad no tiene asistencia?

- [ ] ED
- [x] EDH
- [ ] PD

> EDH es todo virtual.
`;

describe("leerExamen", () => {
  it("lee la configuración y las preguntas de cada módulo", () => {
    const e = leerExamen("contenido/examenes/cursado.md", ARCHIVO);
    expect(e.titulo).toBe("Examen final: Cursado y modalidades");
    expect(e.curso).toBe("cursado");
    expect(e).toMatchObject({ preguntas: 10, nota: 80, intentos: 3, espera: 24, tiempo: 20 });
    expect(e.modulos.map((m) => [m.modulo, m.preguntas.length])).toEqual([
      ["Ingreso", 2],
      ["Modalidades", 1],
    ]);
    expect(e.modulos[0]!.preguntas[0]!.opciones[1]).toMatchObject({ correcta: true, explicacion: "Es lo que pide el legajo." });
  });

  it("rechaza un módulo que no existe en el curso", () => {
    expect(() => leerExamen("x.md", ARCHIVO.replace("## Modalidades", "## Inventado"))).toThrow(/Inventado/);
  });
});

describe("armarSqlExamenes", () => {
  const sql = armarSqlExamenes([leerExamen("contenido/examenes/cursado.md", ARCHIVO)]);

  it("crea el examen final publicado, con el curso como fuente", () => {
    const examen = idDe("pea-examen:cursado");
    expect(sql).toContain(`'${examen}'::uuid`);
    expect(sql).toMatch(/'integrador'/);
    expect(sql).toMatch(/'publicado'/);
    expect(sql).toContain(`'${idDe("pea-curso:cursado")}'::uuid`);
    expect(sql).toContain("insert into public.examen_fuentes");
  });

  it("carga las preguntas como de examen, con su módulo", () => {
    expect(sql).toMatch(/'examen'/);
    expect(sql).toContain(`'${idDe("pea-modulo:cursado:Ingreso")}'::uuid`);
    expect(sql).toContain(`'${idDe("pea-examen-pregunta:cursado:Ingreso:1")}'::uuid`);
    expect(sql).not.toMatch(/'practica'/);
  });

  it("toma la cantidad de preguntas del archivo, sin pasarse del pozo", () => {
    expect(sql).toMatch(/cantidad_preguntas[\s\S]*?\b3\b/);
  });
});

const COMPLEJAS = ARCHIVO.replace(
  "## Modalidades",
  `### varias: ¿Qué documentos van al legajo? Marcá todos los que correspondan.

- [x] DNI frente y dorso
- [ ] DNI de Mi Argentina
  > No trae el lugar de nacimiento.
- [x] Título secundario

> Son los documentos del legajo.

### completar: Completá el reclamo.

- Área que lo recibe: [Tesorería | SOPER | Cobranzas] = SOPER
- Plazo en días hábiles: ___ = 10 | diez

> SOPER responde en 10 días hábiles.

### ordenar: Ordená los pasos.

1. Abrir el caso
2. Derivar
3. Cerrar

## Modalidades`,
);

describe("preguntas complejas", () => {
  const e = leerExamen("contenido/examenes/cursado.md", COMPLEJAS);
  const [varias, completar, ordenar] = e.modulos[0]!.preguntas.slice(2);
  if (completar?.tipo !== "formulario" || varias?.tipo === "formulario" || ordenar?.tipo === "formulario") throw new Error("tipos");

  it("varias: opción múltiple con más de una correcta", () => {
    expect(varias!.tipo).toBe("opcion_multiple");
    expect(varias!.varias).toBe(true);
    expect(varias!.opciones.filter((o) => o.correcta)).toHaveLength(2);
  });

  it("completar: formulario con campos de lista y de texto, y su solución", () => {
    expect(completar!.tipo).toBe("formulario");
    expect(completar!.campos).toEqual([
      { id: "c1", tipo: "select", etiqueta: "Área que lo recibe", opciones: ["Tesorería", "SOPER", "Cobranzas"] },
      { id: "c2", tipo: "texto", etiqueta: "Plazo en días hábiles" },
    ]);
    expect(completar!.solucion).toEqual({ c1: ["SOPER"], c2: ["10", "diez"] });
    expect(completar!.explicacion).toBe("SOPER responde en 10 días hábiles.");
  });

  it("completar: la respuesta de una lista tiene que estar entre sus opciones", () => {
    expect(() => leerExamen("x.md", COMPLEJAS.replace("= SOPER", "= Rectorado"))).toThrow(/Rectorado/);
  });

  it("el SQL guarda la solución del formulario, el config de cada tipo y no inserta opciones vacías", () => {
    const sql = armarSqlExamenes([e]);
    expect(sql).toContain('{"campos":[{"id":"c1"');
    expect(sql).toContain('$pea0${"c1":["SOPER"],"c2":["10","diez"]}$pea0$::jsonb');
    expect(sql).toContain('$pea0${"una":false}$pea0$::jsonb');
    expect(sql).toContain("'ordenar'");
    expect(ordenar!.opciones.map((o) => o.posicion)).toEqual([1, 2, 3]);
    expect(sql).not.toMatch(/from \(values\n\) as x/);
  });
});

describe("exámenes por módulo", () => {
  const conModulo = COMPLEJAS.replace("tiempo: 20\n", "tiempo: 20\nmodulo: 30\ntiempo_modulo: 60\n");
  const e = leerExamen("contenido/examenes/cursado.md", conModulo);
  const sql = armarSqlExamenes([e]);

  it("lee la configuración del examen de módulo", () => {
    expect(e.modulo).toEqual({ preguntas: 30, tiempo: 60 });
  });

  it("arma un examen de tipo módulo por cada módulo, con su propio pozo", () => {
    const ingreso = `'${idDe("pea-examen-modulo:cursado:Ingreso")}'::uuid`;
    expect(sql).toContain(ingreso);
    expect(sql).toContain(`'${idDe("pea-examen-modulo:cursado:Modalidades")}'::uuid`);
    expect(sql).toMatch(/\$pea0\$Examen del módulo: Ingreso\$pea0\$, 'modulo', '[0-9a-f-]+'::uuid, 5, 80/);
  });

  it("el final reparte un cupo de preguntas por módulo", () => {
    expect(sql).toContain(`'${idDe("pea-examen-fuente:cursado:Ingreso")}'::uuid`);
    expect(sql).toMatch(/examen_fuentes \(id, examen_id, modulo_id, cantidad\)/);
  });

  it("las preguntas complejas tienen dificultad 3 y las de una opción, 2", () => {
    expect(sql).toMatch(/'formulario', [\s\S]*?, 3\)\non conflict/);
    expect(sql).toMatch(/'verdadero_falso', [\s\S]*?, 2\)\non conflict/);
  });

  it("sin configuración de módulo no arma exámenes de módulo", () => {
    expect(armarSqlExamenes([leerExamen("x.md", ARCHIVO)])).not.toContain("'modulo'");
  });
});
