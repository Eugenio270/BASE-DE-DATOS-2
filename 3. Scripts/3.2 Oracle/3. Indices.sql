-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 3. Indices.sql
-- ============================================================================

-- Autor: Miguel Eduardo Condor Tomás
-- Justificación: Acelera las consultas de disponibilidad de turnos y reportes diarios por fecha
CREATE INDEX idx_reserva_fecha ON ReservaTurno(fecha_reserva);

-- Autor: Brandom Cesar Vera Piñas
-- Justificación: Optimiza la suma de aportes fraccionados asociados a una reserva específica
CREATE INDEX idx_pago_reserva ON DividirCuentaPago(id_reserva);

-- Verificación de plan de ejecución
EXPLAIN PLAN FOR
SELECT * FROM ReservaTurno WHERE fecha_reserva >= SYSDATE - 30;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
