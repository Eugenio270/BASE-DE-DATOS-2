-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 4. Procedure_Functions.sql
-- ============================================================================

-- Autor: Miguel Eduardo Condor Tomás
-- Registra una nueva reserva de cancha en estado PENDIENTE
CREATE OR REPLACE PROCEDURE prc_registrar_reserva (
    p_id_cancha IN NUMBER,
    p_id_jugador IN NUMBER,
    p_fecha IN DATE,
    p_hora_inicio IN TIMESTAMP,
    p_hora_fin IN TIMESTAMP,
    p_monto IN NUMBER
) AS
BEGIN
    INSERT INTO ReservaTurno (id_cancha, id_jugador, fecha_reserva, hora_inicio, hora_fin, monto_total, estado_pago)
    VALUES (p_id_cancha, p_id_jugador, p_fecha, p_hora_inicio, p_hora_fin, p_monto, 'PENDIENTE');
    COMMIT;
END;
/

-- Autor: Brandom Cesar Vera Piñas
-- Registra un pago fraccionado y actualiza automáticamente la reserva a PAGADO al cubrir el total
CREATE OR REPLACE PROCEDURE prc_registrar_pago_fraccionado (
    p_id_reserva IN NUMBER,
    p_id_jugador IN NUMBER,
    p_monto IN NUMBER,
    p_metodo IN VARCHAR2
) AS
    v_total_pagado NUMBER(10,2);
    v_monto_reserva NUMBER(10,2);
BEGIN
    INSERT INTO DividirCuentaPago (id_reserva, id_jugador, monto_pagado, metodo_pago)
    VALUES (p_id_reserva, p_id_jugador, p_monto, p_metodo);

    SELECT SUM(monto_pagado) INTO v_total_pagado FROM DividirCuentaPago WHERE id_reserva = p_id_reserva;
    SELECT monto_total INTO v_monto_reserva FROM ReservaTurno WHERE id_reserva = p_id_reserva;

    IF v_total_pagado >= v_monto_reserva THEN
        UPDATE ReservaTurno SET estado_pago = 'PAGADO' WHERE id_reserva = p_id_reserva;
    END IF;
    COMMIT;
END;
/
