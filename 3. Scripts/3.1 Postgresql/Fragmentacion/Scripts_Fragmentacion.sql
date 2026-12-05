-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: Fragmentacion/Scripts_Fragmentacion.sql
-- CRITERIO: Fragmentación Horizontal por Rango de Fecha (fecha_registro)
-- ============================================================================

-- Fragmento F1: Registros históricos (Año 2025 y anteriores)
CREATE TABLE IF NOT EXISTS BitacoraSeguridad_F1 PARTITION OF BitacoraSeguridad
    FOR VALUES FROM (MINVALUE) TO ('2026-01-01 00:00:00');

-- Fragmento F2: Registros operativos actuales (Año 2026 en adelante)
CREATE TABLE IF NOT EXISTS BitacoraSeguridad_F2 PARTITION OF BitacoraSeguridad
    FOR VALUES FROM ('2026-01-01 00:00:00') TO (MAXVALUE);

-- Consulta de verificación de poda de particiones (Partition Pruning)
EXPLAIN ANALYZE
SELECT * FROM BitacoraSeguridad
WHERE fecha_registro >= '2026-06-01 00:00:00';
