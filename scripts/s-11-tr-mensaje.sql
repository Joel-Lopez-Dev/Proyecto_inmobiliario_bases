--@Autor: López Ramírez Joel, Ulises Zavala Rodrigo
--@Fecha creación: 05-06-2024
--@Descripción: Creacion de triggers



--Trigger 1: Registro de Notificaciones de Mensajes
--Este trigger se activa después de cada inserción en la tabla mensaje. 
-- Objetivo es registrar automáticamente la notificación de mensaje para 
-- el destinatario en la tabla servicio_sms, enviando un SMS al número de celular asociado al usuario.
CREATE OR REPLACE TRIGGER trg_registro_notificacion_sms
AFTER INSERT ON mensaje
FOR EACH ROW
DECLARE
    v_num_celular number(12,0);
BEGIN
    -- Obtener el número de celular del destinatario del mensaje
    SELECT num_celular INTO v_num_celular
    FROM servicio_sms
    WHERE usuario_id = :NEW.cliente_id
    AND vivienda_id = :NEW.vivienda_id;

    -- Registrar la notificación SMS
    INSERT INTO servicio_sms (vivienda_id, usuario_id, num_celular, notificacion)
    VALUES (:NEW.vivienda_id, :NEW.cliente_id, v_num_celular, 1);
END;
/

prompt trigger 1

--Trigger 6: Actualización de Calificación Promedio de la Vivienda
--Este trigger se activa después de cada inserción en la tabla servicio_calificacion. 
--  Objetivo es actualizar automáticamente la calificación promedio de la vivienda 
--  en la tabla vivienda_vacaciones, calculando el promedio de todas las calificaciones recibidas.

CREATE OR REPLACE TRIGGER trg_actualizacion_calificacion_promedio
AFTER INSERT ON servicio_calificacion
FOR EACH ROW
DECLARE
    v_promedio_calificacion NUMBER;
BEGIN
    -- Calcular el promedio de calificación de la vivienda
    SELECT AVG(calificacion) INTO v_promedio_calificacion
    FROM servicio_calificacion
    WHERE vivienda_id = :NEW.vivienda_id;

    -- Actualizar la calificación promedio en la tabla vivienda_vacaciones
    UPDATE vivienda_vacaciones
    SET calificacion_promedio = v_promedio_calificacion
    WHERE vivienda_id = :NEW.vivienda_id;
END;
/
