import type { Metadata, Viewport } from "next";
import { Plus_Jakarta_Sans } from "next/font/google";
import localFont from "next/font/local";
import "./globals.css";

// Autoalojada por next/font: sin pedidos a Google desde el navegador ni salto de letra al cargar
const fuente = Plus_Jakarta_Sans({
  subsets: ["latin"],
  weight: ["400", "500", "600", "700", "800"],
  variable: "--fuente",
  display: "swap",
});

// Letras del estilo "cuaderno" de las lecciones (las mismas de los videos), todas con licencia OFL
const fuenteTitulo = localFont({ src: "./fuentes/anton.woff2", variable: "--fuente-titulo", display: "swap" });
const fuenteMono = localFont({ src: "./fuentes/jetbrains-mono-500.woff2", weight: "500", variable: "--fuente-mono", display: "swap" });
const fuenteSerif = localFont({
  src: "./fuentes/instrument-serif-italica.woff2",
  style: "italic",
  variable: "--fuente-serif",
  display: "swap",
});

export const metadata: Metadata = {
  title: "PEA · Perfil Evolutivo de Asesor",
  description: "Capacitación y base de conocimiento para asesores de los CAU",
};

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  // La plataforma se ve siempre en tema claro
  themeColor: "#1e1b4b",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html
      lang="es-AR"
      className={`${fuente.variable} ${fuenteTitulo.variable} ${fuenteMono.variable} ${fuenteSerif.variable} h-full antialiased`}
    >
      <body className="flex min-h-full flex-col">{children}</body>
    </html>
  );
}
