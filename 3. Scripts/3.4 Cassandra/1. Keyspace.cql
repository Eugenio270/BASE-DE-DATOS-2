-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 1. Keyspace.cql
-- ============================================================================

CREATE KEYSPACE IF NOT EXISTS tucanchaya_analitica
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE tucanchaya_analitica;
