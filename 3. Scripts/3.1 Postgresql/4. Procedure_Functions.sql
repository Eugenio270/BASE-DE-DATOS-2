-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: 4. Procedure_Functions.sql
-- ============================================================================

-- Autor: Miguel Eduardo Condor Tomás
-- Procedimiento para registrar eventos de auditoría de forma transaccional
CREATE OR REPLACE PROCEDURE sp_registrar_bitacora_seguridad(
    p_id_usuario INT,
    p_accion VARCHAR(100),
    p_detalles TEXT
)
LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO BitacoraSeguridad (id_usuario, accion, detalles, fecha_registro)
    VALUES (p_id_usuario, p_accion, p_detalles, CURRENT_TIMESTAMP);
END;
$$;

-- Autor: Brandom Cesar Vera Piñas
-- Función para contabilizar los accesos totales registrados por un usuario
CREATE OR REPLACE FUNCTION fn_contar_accesos_usuario(p_id_usuario INT)
RETURNS INT LANGUAGE plpgsql AS $$
DECLARE
    v_total INT;
BEGIN
    SELECT COUNT(*) INTO v_total FROM BitacoraSeguridad WHERE id_usuario = p_id_usuario;
    RETURN v_total;
END;
$$;

-- Pruebas de ejecución
CALL sp_registrar_bitacora_seguridad(1, 'LOGIN_EXITOSO', 'Ingreso verificado desde IP local');
SELECT fn_contar_accesos_usuario(1) AS total_accesos_miguel;
