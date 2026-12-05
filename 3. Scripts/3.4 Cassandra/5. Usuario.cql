-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 5. Usuario.cql (Control de Acceso Basado en Roles)
-- ============================================================================

CREATE ROLE IF NOT EXISTS 'bvera_analista' WITH PASSWORD = 'Cassandra2026!' AND LOGIN = true;
GRANT SELECT, MODIFY ON KEYSPACE tucanchaya_analitica TO 'bvera_analista';

CREATE ROLE IF NOT EXISTS 'mcondor_auditor_nosql' WITH PASSWORD = 'Auditor2026!' AND LOGIN = true;
GRANT SELECT ON KEYSPACE tucanchaya_analitica TO 'mcondor_auditor_nosql';
