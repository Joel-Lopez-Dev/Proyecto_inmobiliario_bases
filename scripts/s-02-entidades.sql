--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: creacion de usuario y roles admin e invitado

--USUARIO
create table usuario(
  usuario_id        number(10,0) not null,
  correo            varchar2(80) not null,
  nombre_usuario    varchar2(40) not null,
  nombre_real       varchar2(60) not null,
  ap_paterno        varchar2(40) not null,
  ap_materno        varchar2(40) null,
  password_user     varchar2(15) not null,
  constraint usuario_id_pk primary key(usuario_id)
);

--STATUS_VIVIENDA
create table status_vivienda(
  status_vivienda_id number(10,0)  not null,
  clave              varchar2(40)  not null,
  descripcion        varchar2(400) not null,
  constraint status_vivienda_id_pk primary key(status_vivienda_id)
);

--SERVICIO_GENERAL
create table servicio_general(
  servicio_general_id   number(10,0) not null,
  nombre                varchar2(40) not null,
  descripcion           varchar(80)  not null,
  icono                 blob         not null,
  constraint servicio_general_id_pk primary key(servicio_general_id)
);

--TARJETA
create table tarjeta(
  tarjeta_id     number(10,0) not null,
  num_tarjeta    number(16,0) not null,
  mes_expiracion number(2,0) not null,
  anio           number(4,0) not null,
  num_seguridad  number(4,0) not null,
  constraint tarjeta_id_pk primary key(tarjeta_id)
);

--VIVIENDA
create table vivienda(
  vivienda_id         number(10,0)   not null,
  ubicacion           varchar2(80)   not null,
  direccion_completa  varchar2(80)   not null,
  capacidad_personas  number(2,0)    not null,
  descripcion         varchar(2000)  not null,
  es_renta            number(1,0)    not null,
  es_vavciones        number(1,0)    not null,
  es_venta            number(1,0)    not null,
  usuario_dueno_id,
  status_vivienda_id,
  constraint vivienda_id_pk primary key(vivienda_id),
  constraint vivienda_usuario_dueno_id_fk
    foreign key (usuario_dueno_id) references usuario(usuario_id),
  constraint vivienda_status_vivienda_fk
    foreign key (status_vivienda_id) references status_vivienda(status_vivienda_id)
);

--HISTORICO_STATUS_VIVIENDA
create table historico_status_vivienda(
  historico_status_vivienda_id number(10,0) not null,
  fecha_status                 date         not null,
  vivienda_id,
  status_vivienda_id,
  constraint historico_status_vivienda_id_pk primary key(historico_status_vivienda_id),
  constraint historico_status_vivienda_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id),
  constraint historico_status_vivienda_status_vivienda_fk
    foreign key (status_vivienda_id) references status_vivienda(status_vivienda_id)
);

--SERVICIO VIVIENDA
create table servicio_vivienda(
  servicio_vivienda_id number(10,0) not null,
  vivienda_id,
  servicio_general_id,
  constraint servicio_vivienda_id_pk primary key(servicio_vivienda_id),
  constraint servicio_vivienda_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id),
  constraint servicio_vivienda_servicio_general_id_fk
    foreign key (servicio_general_id) references servicio_general(servicio_general_id)
);

--IMAGEN VIVIENDA
create table imagen_vivienda(
  imagen_vivienda_id number(10,0),
  vivienda_id,
  imagen blob not null,
  constraint imagen_vivienda_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id),
  constraint imagen_vivienda_id_pk primary key(vivienda_id,imagen_vivienda_id)
);

--VIVIENDA RENTA
create table vivienda_renta(
  vivienda_id,
  renta_mensual  number(12,2) not null,
  dia_pago       number(2,0)  not null,
  constraint vivienda_renta_vivienda_id_pk primary key(vivienda_id),
  constraint vivienda_renta_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id)
);

--CLABE VIVIENDA
create table clabe_vivienda(
  clabe_vivienda_id number(10,0) not null,
  clabe             varchar2(18) not null,
  vivienda_id,
  constraint clabe_vivienda_id_pk primary key(clabe_vivienda_id),
  constraint clabe_vivienda_vivienda_id_fk
    foreign key (vivienda_id) references vivienda_renta(vivienda_id)
);

--CONTRATO_RENTA
create table contrato_renta(
  contrato_renta_id number(10,0) not null,
  folio             varchar2(8)  not null,
  fecha_contrato    date         not null,
  pdf               blob,
  usuario_id,
  vivienda_id,
  constraint contrato_renta_id_pk primary key(contrato_renta_id),
  constraint contrato_renta_usuario_id_fk
    foreign key (usuario_id) references usuario(usuario_id),
  constraint contrato_renta_vivienda_id_fk
    foreign key (vivienda_id) references vivienda_renta(vivienda_id)
);

--VIVIENDA VAVACIONES
create table vivienda_vacaciones(
  vivienda_id,
  costo_dia       number(12,2) not null,
  dias_ocupacion  number(2,0)  not null,
  precio_apartado number(12,2) not null,
  constraint vivienda_vacaciones_vivienda_id_pk primary key(vivienda_id),
  constraint vivienda_vacaciones_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id)
);

--ALQUILER
create table alquiler(
  alquiler_id              number(10,0) not null,
  folio                    varchar2(8)  not null,
  periodo_ocupacion_inicio date not null,
  periodo_ocupacion_fin    date not null,
  usuario_id,
  tarjeta_id,
  vivienda_id,
  constraint alquiler_id_pk primary key(alquiler_id),
  constraint alquiler_usuario_id_fk
    foreign key (usuario_id) references usuario(usuario_id),
  constraint alquiler_tarjeta_id_fk
    foreign key (tarjeta_id) references tarjeta(tarjeta_id),
  constraint alquiler_vivienda_id
    foreign key (vivienda_id) references vivienda_vacaciones(vivienda_id)
);

--SERVICIO CALIFICACION
create table servicio_calificacion(
  servicio_calificacion_id number(10,0)  not null,
  calificacion             number(2,0)   not null,
  fecha_calificacion       date          not null,
  descripcion              varchar2(140) not null,
  alquiler_id,
  usuario_id,
  constraint servicio_calificacion_id_pk primary key(servicio_calificacion_id),
  constraint servicio_calificacion_alquiler_id_fk
    foreign key (alquiler_id) references alquiler(alquiler_id),
  constraint servicio_calificacion_usuario_id_fk
    foreign key (usuario_id) references usuario(usuario_id)
);

--SERVICIO SMS
create table servicio_sms(
  vivienda_id,
  usuario_id,
  num_celular  number(12,0) not null,
  notificacion number(1,0)  not null,
  constraint servicio_sms_vivienda_id_fk
    foreign key (vivienda_id) references vivienda_vacaciones(vivienda_id),
  constraint servicio_sms_usuario_id_fk
    foreign key (usuario_id) references usuario(usuario_id),
  constraint servicio_sms_pk primary key(vivienda_id,usuario_id)
);

--VIVIENDA RENTA
create table vivienda_venta(
  vivienda_id,
  castral_vivienda    number(10,0) not null,
  folio               varchar(18)  not null,
  pdf                 blob         not null,
  importe             number(12,2) not null,
  clabe_interbancaria varchar2(18) not null,
  constraint vivienda_venta_vivienda_id_pk primary key(vivienda_id),
  constraint vivienda_venta_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id)
);

--MENSUALIDAD VIVIENDA
create table mensualidad_vivienda(
  mensualidad_vivienda_id number(10,0) not null,
  fecha_pago              date         not null,
  importe_pago            number(12,2) not null,
  pdf                     blob         not null,
  vivienda_id,
  usuario_id,
  constraint mensualidad_vivienda_id_pk primary key(mensualidad_vivienda_id),
  constraint mensualidad_vivienda_vivienda_id_fk
    foreign key (vivienda_id) references vivienda_venta(vivienda_id),
  constraint mensualidad_vivienda_usuario_id_fk
    foreign key (usuario_id) references usuario(usuario_id)
);

--MENSAJE 
create table mensaje(
  mensaje_id     number(10,0) not null,
  titulo         varchar2(40) not null,
  cuerpo_mensaje varchar2(500) not null,
  leido          number(1,0)   not null,
  vivienda_id,
  dueno_id,
  cliente_id,
  mensaje_anterior_id,
  constraint mensaje_id_pk primary key(mensaje_id),
  constraint mensaje_vivienda_id_fk
    foreign key (vivienda_id) references vivienda(vivienda_id),
  constraint mensaje_dueno_id_fk
    foreign key (dueno_id) references usuario(usuario_id),
  constraint mensaje_cliente_id
    foreign key (cliente_id) references usuario(usuario_id),
  constraint mensaje_mensaje_anterior_id_fk
    foreign key (mensaje_anterior_id) references mensaje(mensaje_id)
);


