-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 4. Consultas.cql (Consultas Analíticas de Alta Concurrencia)
-- ============================================================================

USE tucanchaya_analitica;

-- Autor: Brandom Cesar Vera Piñas
-- Analizar horas pico de demanda por cancha y fecha para tarifas dinámicas
SELECT hora, total_reservas
FROM metricas_demanda_horaria
WHERE id_cancha = 1 AND fecha = '2026-11-15';

-- Autor: Miguel Eduardo Condor Tomás
-- Consultar el histórico mensual de transacciones por complejo deportivo
SELECT id_reserva, monto, metodo_pago
FROM historico_transacciones_sede
WHERE id_complejo = 1 AND anio_mes = '2026-11';
