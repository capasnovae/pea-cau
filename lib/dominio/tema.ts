/** Lee las variables de color del bloque `:root` de globals.css (la plataforma tiene un solo tema, claro). */
export function leerTokens(css: string): Record<string, string> {
  const i = css.indexOf(":root {");
  if (i < 0) return {};
  const desde = css.indexOf("{", i) + 1;
  const hasta = css.indexOf("}", desde);
  const out: Record<string, string> = {};
  for (const m of css.slice(desde, hasta).matchAll(/(--[\w-]+)\s*:\s*([^;]+);/g)) out[m[1]!] = m[2]!.trim();
  return out;
}

function luminancia(hex: string): number {
  const n = Number.parseInt(hex.slice(1), 16);
  const canal = (c: number) => {
    const v = c / 255;
    return v <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4;
  };
  return 0.2126 * canal((n >> 16) & 255) + 0.7152 * canal((n >> 8) & 255) + 0.0722 * canal(n & 255);
}

/** Relación de contraste WCAG entre dos colores hex de 6 dígitos. */
export function contraste(a: string, b: string): number {
  const [x, y] = [luminancia(a), luminancia(b)].sort((p, q) => q - p) as [number, number];
  return (x + 0.05) / (y + 0.05);
}
