--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 05-06-2024
--@Descripción: Creacion de consultas



--CONSULTA 1: Consulta con Joins (Inner Join y Outer Join)
--Motivo: Obtener la lista de viviendas junto con su estado y, si está disponible, el contrato de renta asociado.

-- Viviendas con su estado y contrato de renta (si existe)
select 
  v.vivienda_id,
  v.ubicacion,
  v.direccion_completa,
  s.clave as estado_clave,
  s.descripcion as estado_descripcion,
  cr.folio as contrato_folio,
  cr.fecha_contrato
from  vivienda v
  join status_vivienda s on v.status_vivienda_id = s.status_vivienda_id
  left join contrato_renta cr on v.vivienda_id = cr.vivienda_id;


--CONSULTA 2: Consulta con Funciones de Agregación (Group By y Having)
--Motivo: Obtener el número de viviendas por estado, filtrando por estados que tengan más de 2 viviendas.

-- Número de viviendas por estado con más de 2 viviendas
select 
  s.clave as estado_clave,
  count(v.vivienda_id) as num_viviendas
from vivienda v
  join status_vivienda s on v.status_vivienda_id = s.status_vivienda_id
group by s.clave
having count(v.vivienda_id) > 2;


--CONSULTA 3: Consulta con Operadores de Conjuntos (Union, Intersect, Minus)
--Motivo: Obtener los usuarios que han alquilado una vivienda pero no han firmado un contrato de renta. 

-- Usuarios que han alquilado una vivienda pero no han firmado un contrato de renta
select 
  u.usuario_id,
  u.nombre_usuario
from usuario u
  join alquiler a on u.usuario_id = a.usuario_id
minus
select 
  u.usuario_id,
  u.nombre_usuario
from usuario u
  join contrato_renta cr on u.usuario_id = cr.usuario_id;
