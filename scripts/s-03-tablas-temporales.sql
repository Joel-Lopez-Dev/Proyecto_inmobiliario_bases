--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: creacion de entidades temporales
create global temporary table carro_contrato_renta_temp(
  contrato_renta_id number(10,0) not null,
  folio             varchar2(8)  not null,
  fecha_contrato    date         not null,
  pdf               blob,
  usuario_id        number(10,0) not null,
  vivienda_id       number(10,0) not null
) on commit preserve rows;
prompt tabla 1 creado
create global temporary table carro_alquiler_temp(
  alquiler_id              number(10,0) not null,
  folio                    varchar2(8)  not null,
  periodo_ocupacion_inicio date not null,
  periodo_ocupacion_fin    date not null,
  usuario_id               number(10,0) not null,
  tarjeta_id               number(10,0) not null,
  vivienda_id              number(10,0) not null
) on commit preserve rows;
prompt tabla 2 creada
create global temporary table carro_mensualidad_temp(
  mensualidad_vivienda_id number(10,0) not null,
  fecha_pago              date         not null,
  importe_pago            number(12,2) not null,
  pdf                     blob         not null,
  vivienda_id             number(10,0) not null,
  usuario_id              number(10,0) not null
) on commit preserve rows;
prompt tabla 3 creado
