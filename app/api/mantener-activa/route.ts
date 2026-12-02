// Llamada diaria (cron de Vercel, ver vercel.json): hace una consulta mínima a la base para que el plan gratis
// de Supabase no pause el proyecto después de 7 días sin uso. No devuelve datos.
import { createClient } from "@supabase/supabase-js";
import { clavePublicable, urlSupabase } from "@/lib/supabase/env";

export const dynamic = "force-dynamic";

export async function GET() {
  const supabase = createClient(urlSupabase(), clavePublicable(), { auth: { persistSession: false } });
  // hoy_ar() solo devuelve la fecha de hoy: es la consulta más liviana que un visitante sin sesión puede hacer
  const { error } = await supabase.rpc("hoy_ar");
  return Response.json({ ok: !error }, { status: error ? 502 : 200 });
}
