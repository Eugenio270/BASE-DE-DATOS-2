-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 3. Indices.cql (Índices Secundarios)
-- ============================================================================

USE tucanchaya_analitica;

CREATE INDEX IF NOT EXISTS idx_metodo_pago_transaccion
ON historico_transacciones_sede (metodo_pago);
