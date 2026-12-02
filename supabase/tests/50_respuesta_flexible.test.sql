-- Formularios: con un número vale ese número aunque esté escrito con otras palabras (igual que respuestaCoincide en TS)
begin;
select plan(14);
select ok(public.f_coincide('A partir de 72 horas hábiles se puede reclamar', '72'), 'número dentro de una frase');
select ok(public.f_coincide('30%', '30'), 'número con %');
select ok(public.f_coincide('30 % de descuento', '30'), 'número con % y texto');
select ok(public.f_coincide('tres', '3'), 'número en palabras');
select ok(public.f_coincide('7,2', '7.2'), 'decimal con coma');
select ok(public.f_coincide('un año y medio', '1,5'), 'un año y medio');
select ok(public.f_coincide('1 año y medio', '1,5'), '1 año y medio');
select ok(not public.f_coincide('5 a 7 días hábiles', '3'), 'un rango no vale');
select ok(not public.f_coincide('48 horas', '72'), 'otro número no vale');
select ok(not public.f_coincide('1 año', '1,5'), 'un año no es un año y medio');
select ok(not public.f_coincide('', '3'), 'vacío no vale');
select ok(public.f_coincide('se deriva a SOPER', 'SOPER'), 'texto dentro de una frase');
select ok(not public.f_coincide('Cobranzas', 'SOPER'), 'otro texto no vale');
select ok(not public.f_coincide('SOPERA', 'SOPER'), 'solo palabras enteras');
select * from finish();
rollback;
