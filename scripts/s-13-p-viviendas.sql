--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 05-06-2024
--@Descripción: Creacion de procedimientos

--Procedimiento 1: Creación de Nueva Vivienda
--Este procedimiento permite a un usuario crear una nueva vivienda en el sistema. 
--  Objetivo: Toma como entrada los datos necesarios para crear una vivienda y realiza 
--  varias inserciones en las tablas vivienda, servicio_vivienda, imagen_vivienda, entre otras. 

-- NOTA:El procedimiento oculta las operaciones necesarias para ejecutar esta funcionalidad del caso de estudio.

CREATE OR REPLACE PROCEDURE crear_nueva_vivienda(
    p_ubicacion           IN VARCHAR2,
    p_direccion_completa  IN VARCHAR2,
    p_capacidad_personas  IN NUMBER,
    p_descripcion         IN VARCHAR2,
    p_es_renta            IN NUMBER,
    p_es_vacaciones       IN NUMBER,
    p_es_venta            IN NUMBER,
    p_servicios           IN SYS.ODCIVARCHAR2LIST,
    p_imagenes            IN SYS.ODCIVARCHAR2LIST
) AS
    v_vivienda_id NUMBER;
BEGIN
    -- Insertar datos en la tabla vivienda
    INSERT INTO vivienda (vivienda_id, ubicacion, direccion_completa, capacidad_personas, descripcion, es_renta, es_vacaciones, es_venta)
    VALUES (SEQ_VIVIENDA.NEXTVAL, p_ubicacion, p_direccion_completa, p_capacidad_personas, p_descripcion, p_es_renta, p_es_vacaciones, p_es_venta)
    RETURNING vivienda_id INTO v_vivienda_id;

    -- Insertar servicios asociados a la vivienda
    FOR i IN 1..p_servicios.COUNT LOOP
        INSERT INTO servicio_vivienda (servicio_vivienda_id, vivienda_id, servicio_general_id)
        VALUES (SEQ_SERVICIO_VIVIENDA.NEXTVAL, v_vivienda_id, p_servicios(i));
    END LOOP;

    -- Insertar imágenes asociadas a la vivienda
    FOR j IN 1..p_imagenes.COUNT LOOP
        INSERT INTO imagen_vivienda (imagen_vivienda_id, vivienda_id, imagen)
        VALUES (SEQ_IMAGEN_VIVIENDA.NEXTVAL, v_vivienda_id, utl_raw.cast_to_raw(p_imagenes(j)));
    END LOOP;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END crear_nueva_vivienda;
/

prompt procedimiento 1


-- Procedimiento 2: Exportar Datos de Vivendas a un Archivo de Texto para tener respaldo
-- Este procedimiento realiza una consulta utilizando un cursor para obtener los datos de todas las viviendas en el sistema. 
-- Objetivo: Exporta estos datos a un archivo de texto, donde cada línea del archivo representa una vivienda.

CREATE OR REPLACE PROCEDURE exportar_datos_viviendas(
    p_file_path IN VARCHAR2
) AS
    v_file UTL_FILE.FILE_TYPE;
BEGIN
    -- Abrir el archivo para escritura
    v_file := UTL_FILE.FOPEN('EXPORT_DIR', p_file_path, 'W');

    -- Declarar un cursor para obtener los datos de las viviendas
    FOR rec IN (SELECT * FROM vivienda) LOOP
        -- Escribir los datos de la vivienda en el archivo
        UTL_FILE.PUT_LINE(v_file, rec.vivienda_id || ',' || rec.ubicacion || ',' || rec.capacidad_personas || ',' || rec.descripcion);
    END LOOP;

    -- Cerrar el archivo
    UTL_FILE.FCLOSE(v_file);
EXCEPTION
    WHEN OTHERS THEN
        IF UTL_FILE.IS_OPEN(v_file) THEN
            UTL_FILE.FCLOSE(v_file);
        END IF;
        RAISE;
END exportar_datos_viviendas;
/
