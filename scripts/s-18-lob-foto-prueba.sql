--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: prueba de insercion de foto
declare
  v_imagen blob;
begin
  v_imagen := lee_foto('mifoto.png');

  insert into reporte_usuario(aparato_id, usuario_id, puntos, descripcion, imagenes)
  values (1, 1, 1000, 'se acabo la bateria', v_imagen);
end;
/


/*
sys@cursobd> CREATE OR REPLACE DIRECTORY FOTOS_DIRECTORY AS '/unam-bd/proyecto_v2/fotos';

Directory created.

sys@cursobd> GRANT READ ON DIRECTORY FOTOS_DIRECTORY TO lar_proy_admin;

*/