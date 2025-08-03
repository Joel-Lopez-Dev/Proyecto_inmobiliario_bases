



prompt conectando como sys
connect sys/system as sysdba

prompt creando objecto directory
create or replace directory tmp_dir as
  '/unam-bd/proyecto_bases/proyecto/tablas-externas';
grant read,write on directory tmp_dir to lruz_proy_admin;

prompt conectando como adminxd para crear la tabla externa
connect lruz_proy_admin/lru

create table mensualidad_vivienda_ext (
  mensualidad_vivienda_id number(10,0),
  fecha_pago date,
  importe_pago number(12,2),
  pdf blob,
  vivienda_id number(10,0),
  usuario_id number(10,0)
) organization external (
  type oracle_loader
  default directory tmp_dir
  access parameters (
    records delimited by newline
    badfile tmp_dir:'mensualidad_vivienda_ext_bad.log'
    logfile tmp_dir:'mensualidad_vivienda_ext.log'
    fields terminated by '|'
    lrtrim
    missing field values are null
    (
      mensualidad_vivienda_id,
      fecha_pago date mask "dd/mm/yyyy",
      importe_pago,
      pdf char(2000),
      vivienda_id,
      usuario_id
    )
  )
  location ('mensualidad_vivienda_ext.csv')
)
reject limit unlimited;


prompt Creación del directorio a nivel s.o.
!mkdir -p /unam-bd/proyecto_bases/proyecto/tablas-externas
!chmod 777 /unam-bd/proyecto_bases/proyecto/tablas-externas

prompt creando un archivo csv de prueba
# Crear el archivo CSV de prueba
!touch /unam-bd/proyecto_bases/proyecto/tablas-externas/mensualidad_vivienda_ext.csv

--# Insertar datos en el archivo CSV
--!echo "1|01/05/2023|1000.00|path_to_pdf_file|101|202" > /unam-bd/proyecto_bases/proyecto/tablas-externas/mensualidad_vivienda_ext.csv
--!echo "2|01/06/2023|1000.00|path_to_pdf_file|101|202" >> /unam-bd/proyecto_bases/proyecto/tablas-externas/mensualidad_vivienda_ext.csv
--!echo "3|01/07/2023|1000.00|path_to_pdf_file|101|202" >> /unam-bd/proyecto_bases/proyecto/tablas-externas/mensualidad_vivienda_ext.csv
--!echo "4|01/08/2023|1000.00|path_to_pdf_file|101|202" >> /unam-bd/proyecto_bases/proyecto/tablas-externas/mensualidad_vivienda_ext.csv
--!echo "5|01/09/2023|1000.00|path_to_pdf_file|101|202" >> /unam-bd/proyecto_bases/proyecto/tablas-externas/mensualidad_vivienda_ext.csv




prompt consultando los datos de la tabla externa
col nombre format a20
set linesize window
select * from mensualidad_vivienda_ext;
