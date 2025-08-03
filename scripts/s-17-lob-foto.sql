--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 04-06-2024
--@Descripción: Creacion de insercion de foto
create or replace function lee_foto(p_nombre_archivo varchar2) 
return blob 
is
v_bfile bfile;
v_imagen blob;
begin
-- Crear un BFILE desde el nombre del archivo
v_bfile := bfilename('FOTOS_DIRECTORY', p_nombre_archivo);
-- Abrir el archivo BFILE
dbms_lob.fileopen(v_bfile, dbms_lob.file_readonly);
-- Crear un BLOB vacío
dbms_lob.createtemporary(v_imagen, true);
-- Leer el contenido del BFILE y escribirlo en el BLOB
dbms_lob.loadfromfile(v_imagen, v_bfile, dbms_lob.getlength(v_bfile));
-- Cerrar el archivo BFILE
dbms_lob.fileclose(v_bfile);
-- Devolver el BLOB
return v_imagen;
end lee_foto;
/
