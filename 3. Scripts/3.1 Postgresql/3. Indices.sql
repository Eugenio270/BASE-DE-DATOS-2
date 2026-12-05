-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: 3. Indices.sql
-- ============================================================================

-- Autor: Miguel Eduardo Condor Tomás
-- Justificación: Optimiza búsquedas de auditoría por rango de fechas en BitacoraSeguridad
CREATE INDEX IF NOT EXISTS idx_bitacora_fecha ON BitacoraSeguridad (fecha_registro);

-- Autor: Brandom Cesar Vera Piñas
-- Justificación: Acelera la validación de tokens activos en cada petición API
CREATE INDEX IF NOT EXISTS idx_sesion_token ON SesionActiva (token_sesion);

ANALYZE BitacoraSeguridad;
ANALYZE SesionActiva;

-- Prueba de rendimiento (Index Scan)
EXPLAIN ANALYZE SELECT * FROM BitacoraSeguridad WHERE fecha_registro = '2026-11-01 08:05:00';
