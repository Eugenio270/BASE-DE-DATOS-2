-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: Replicacion/Scripts_Replicacion.cql (Estrategia NetworkTopologyStrategy)
-- ============================================================================

ALTER KEYSPACE tucanchaya_analitica
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'datacenter1': 3
};

-- Verificación de estado del anillo y réplicas (ejecutar en terminal SO):
-- nodetool status
