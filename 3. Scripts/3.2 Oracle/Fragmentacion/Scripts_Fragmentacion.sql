-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: Fragmentacion/Scripts_Fragmentacion.sql
-- CRITERIO: Particionamiento Horizontal por Rango de ID_CANCHA en ReservaTurno
-- ============================================================================

-- Definición de particiones aplicadas sobre ReservaTurno:
-- Fragmento P_SEDE_LIMA: id_cancha BETWEEN 1 AND 50 (Sedes Lima Metropolitana)
-- Fragmento P_SEDE_AREQUIPA: id_cancha > 50 (Sedes Provincias / Arequipa)

SELECT table_name, partition_name, high_value, num_rows
FROM user_tab_partitions
WHERE table_name = 'RESERVATURNO';

-- Consulta dirigida directamente a la partición de Lima:
SELECT * FROM ReservaTurno PARTITION (p_sede_lima);
