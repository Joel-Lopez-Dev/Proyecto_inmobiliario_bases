--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: creacion de usuario y roles admin e invitado

-- estas instrucciones las debe ejecutar el usuario sys
prompt Proporcionar el password del usuario sys:
connect sys as sysdba

--usuario la_proy_admin
prompt creando usuario la_proy_admin
create user lruz_proy_admin identified by lru quota unlimited on users;
grant create session, create table, create sequence , create procedure,create synonym,create public synonym, create view to lruz_proy_admin;
--usuario la_proy_invitado
Prompt creando al usuario la_proy_invitado
create user lruz_proy_invitado identified by lruz quota unlimited on users;
grant create session, create synonym, create table to lruz_proy_invitado;





