--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 05-06-2024
--@Descripción: Creacion de vistas

--VISTA 1: Vista de usuarios
create or replace view v1_info_usuarios (
  usuario_id, correo, nombre_usuario, nombre_real, ap_paterno, ap_materno
) as
select usuario_id, correo, nombre_usuario, nombre_real, ap_paterno, ap_materno
from usuario;

prompt vista1

--VISTA 2 Vista de Viviendas con su Estado Actual
create or replace view v2_viviendas_estado (
  vivienda_id, ubicacion, direccion_completa, capacidad_personas, descripcion, estado_clave, estado_descripcion
) as
select
  v.vivienda_id,
  v.ubicacion,
  v.direccion_completa,
  v.capacidad_personas,
  v.descripcion,
  s.clave as estado_clave,
  s.descripcion as estado_descripcion
from vivienda v
  join status_vivienda s on v.status_vivienda_id = s.status_vivienda_id;


prompt vista2

--VISTA 3 Vista de Contratos de Renta
create or replace view v3_contratos_renta (
  contrato_renta_id, folio, fecha_contrato, nombre_inquilino, ubicacion, direccion_completa
) as
select
  c.contrato_renta_id,
  c.folio,
  c.fecha_contrato,
  u.nombre_usuario as nombre_inquilino,
  v.ubicacion,
  v.direccion_completa
from contrato_renta c
  join usuario u on c.usuario_id = u.usuario_id
  join vivienda v on c.vivienda_id = v.vivienda_id;


prompt vista3

--VISTA 4 Vista de Servicios Generales por Vivienda
create or replace view v4_servicios_vivienda (
  vivienda_id, ubicacion, servicio_nombre, servicio_descripcion
) as
select
  v.vivienda_id,
  v.ubicacion,
  sg.nombre as servicio_nombre,
  sg.descripcion as servicio_descripcion
from vivienda v
  join servicio_vivienda sv on v.vivienda_id = sv.vivienda_id
  join servicio_general sg on sv.servicio_general_id = sg.servicio_general_id;

prompt vista4