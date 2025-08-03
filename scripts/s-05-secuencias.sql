--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: creacion de secuencias

--STATUS VIVIENDA
create sequence status_vivienda_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--USUARIO
create sequence usuario_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--HISTORICO STATUS VIVIENDA
create sequence historico_status_vivienda_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--IMAGEN
create sequence imagen_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--VIVIENDA
create sequence vivienda_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--MENSAJE
create sequence mensaje_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--SERVICIO VIVIENDA
create sequence servicio_vivienda_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--SERVICIO GENERAL
create sequence servicio_general_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--CLABE VIVIENDA
create sequence clabe_vivienda_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--CONTRATO RENTA
create sequence contrato_renta_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--ALQUILER
create sequence alquiler_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--MENSUALIDAD VIVIENDA
create sequence mensualidad_vivienda_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--TARJETA
create sequence tarjeta_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;

--SERVICIO CALIFICACION
create sequence servicio_calificacion_seq
    start with 1
    increment by 1
    nominvalue
    nomaxvalue
    cache 20
    noorder
;