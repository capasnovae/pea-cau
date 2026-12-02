-- Formularios ("completar"): la corrección deja de pedir el texto exacto.
-- Si la respuesta aceptada tiene un número, vale escribir exactamente ese número con otras palabras
-- ("a partir de 72 horas" = 72, "30%" = 30, "tres" = 3); un rango o un número distinto no vale.
-- Sin números, vale la respuesta sola o dentro de una frase, por palabras enteras.
-- Misma regla que respuestaCoincide (lib/dominio/examenes.ts): mantenerlas iguales.

create or replace function public.f_con_cifras(texto text) returns text
language plpgsql immutable set search_path = '' as $$
declare
  t text := public.f_normalizar(texto);
  par text[];
begin
  t := regexp_replace(t, '\mun (ano|mes|dia|semana) y medio\M', '1.5', 'g');
  t := regexp_replace(t, '\m(\d+) (anos?|meses?|dias?|semanas?|horas?) y medio\M', '\1.5', 'g');
  foreach par slice 1 in array array[
    ['cero','0'],['uno','1'],['dos','2'],['tres','3'],['cuatro','4'],['cinco','5'],['seis','6'],['siete','7'],
    ['ocho','8'],['nueve','9'],['diez','10'],['once','11'],['doce','12'],['trece','13'],['catorce','14'],
    ['quince','15'],['dieciseis','16'],['diecisiete','17'],['dieciocho','18'],['diecinueve','19'],['veinte','20'],
    ['veinticuatro','24'],['treinta','30'],['cuarenta','40'],['cincuenta','50'],['sesenta','60'],['setenta','70'],
    ['ochenta','80'],['noventa','90'],['cien','100']] loop
    t := regexp_replace(t, '\m' || par[1] || '\M', par[2], 'g');
  end loop;
  return t;
end $$;

create or replace function public.f_cifras(texto text) returns numeric[]
language sql immutable set search_path = '' as $$
  select coalesce(array_agg(distinct replace(m[1], ',', '.')::numeric order by replace(m[1], ',', '.')::numeric), '{}')
  from regexp_matches(coalesce(texto, ''), '(\d+(?:[.,]\d+)?)', 'g') as m
$$;

create or replace function public.f_coincide(tuya text, aceptada text) returns boolean
language plpgsql immutable set search_path = '' as $$
declare
  t text := public.f_con_cifras(tuya);
  a text := public.f_con_cifras(aceptada);
begin
  if cardinality(public.f_cifras(a)) > 0 then
    return public.f_cifras(t) = public.f_cifras(a);
  end if;
  if t = '' then return false; end if;
  t := btrim(regexp_replace(regexp_replace(t, '[^a-z0-9/ ]', ' ', 'g'), '\s+', ' ', 'g'));
  a := btrim(regexp_replace(regexp_replace(a, '[^a-z0-9/ ]', ' ', 'g'), '\s+', ' ', 'g'));
  return position(' ' || a || ' ' in ' ' || t || ' ') > 0;
end $$;

create or replace function public.respuesta_correcta(p_pregunta uuid, p_opcion_ids uuid[], p_orden uuid[], p_valores jsonb)
returns boolean
language sql stable security definer set search_path = '' as $$
  select case p.tipo
    when 'ordenar' then coalesce(p_orden = (select array_agg(o.id order by o.posicion_correcta) from public.opciones o where o.pregunta_id = p.id), false)
    when 'clasificar' then p_valores is not null and not exists (
      select 1 from public.opciones o where o.pregunta_id = p.id and (p_valores ->> o.id::text) is distinct from o.grupo)
    when 'formulario' then p_valores is not null and p.solucion is not null and not exists (
      select 1 from jsonb_each(p.solucion) s(campo, aceptadas)
      where not exists (select 1 from jsonb_array_elements_text(s.aceptadas) a(valor)
                        where public.f_coincide(p_valores ->> s.campo, a.valor)))
    when 'libre' then null
    else coalesce((select array_agg(distinct x order by x) from unnest(p_opcion_ids) x)
                  = (select array_agg(o.id order by o.id) from public.opciones o where o.pregunta_id = p.id and o.es_correcta), false)
  end
  from public.preguntas p where p.id = p_pregunta
$$;
