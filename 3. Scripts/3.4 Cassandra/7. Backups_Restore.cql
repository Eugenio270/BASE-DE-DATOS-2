-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 7. Backups_Restore.cql (nodetool snapshot)
-- ============================================================================

-- 1. CREAR SNAPSHOT INMUTABLE DEL KEYSPACE (Ejecutar en consola SO):
-- nodetool snapshot -t backup_tucanchaya_2026 tucanchaya_analitica

-- Con Docker:
-- docker exec cassandra_tucanchaya nodetool snapshot -t backup_tucanchaya_2026 tucanchaya_analitica

-- 2. LISTAR SNAPSHOTS DISPONIBLES:
-- nodetool listsnapshots
