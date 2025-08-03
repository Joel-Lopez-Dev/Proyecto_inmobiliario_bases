--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: Creacion de sinonimos

--Sinonimos publicos del Usuario Admin
connect lruz_proy_admin/lru
create public synonym status_vivienda for status_vivienda;
create public synonym clabes_de_renta for clabe_vivienda;
create public synonym pagos_compra_vivienda for mensualidad_vivienda;
create public synonym vivienda_vacaciones_alquilada for aquiler;

--Otorgando permisos de Lectura a Invitado
grant select on status_vivienda to lruz_proy_invitado;
grant select on clabe_vivienda to lruz_proy_invitado;
grant select on mensualidad_vivienda to lruz_proy_invitado;
grant select on alquiler to lruz_proy_invitado;

--Sinonimos privados del Usuario Invitado
connect lruz_proy_invitado/lruz
create synonym status_vivienda for lruz_proy_admin.status_vivienda;
create synonym clabe_vivienda for lruz_proy_admin.clabe_vivienda;
create synonym mensualidad_vivienda for lruz_proy_admin.mensualidad_vivienda;
create synonym alquiler for lruz_proy_admin.aquiler;

--Creacion de sinonimos para software externo
connect lruz_proy_admin/lru
create synonym admin_mensaje for mensaje;
create synonym admin_mensualidad_vivienda for mensualidad_vivienda;
create synonym admin_vivienda_venta for vivienda_venta;
create synonym admin_servicio_sms for servicio_sms;
create synonym admin_servicio_calificacion for servicio_calificacion;
create synonym admin_alquiler for alquiler;
create synonym admin_vivienda_vacaciones for vivienda_vacaciones;
create synonym admin_clabe_vivienda for clabe_vivienda;
create synonym admin_vivienda_renta for vivienda_renta;
create synonym admin_imagen_vivienda for imagen_vivienda;
create synonym admin_servicio_vivienda for servicio_vivienda;
create synonym admin_historico_status_vivienda for historico_status_vivienda;
create synonym admin_vivienda for vivienda;
create synonym admin_tarjeta for tarjeta;
create synonym admin_servicio_general for servicio_general;
create synonym admin_status_vivienda for status_vivienda;
create synonym admin_usuario for usuario;








