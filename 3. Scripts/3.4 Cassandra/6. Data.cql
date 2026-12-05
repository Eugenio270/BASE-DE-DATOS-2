-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 6. Data.cql (Carga de Contadores y Registros Analíticos)
-- ============================================================================

USE tucanchaya_analitica;

UPDATE metricas_demanda_horaria SET total_reservas = total_reservas + 15
WHERE id_cancha = 1 AND fecha = '2026-11-15' AND hora = '20:00';

UPDATE metricas_demanda_horaria SET total_reservas = total_reservas + 8
WHERE id_cancha = 1 AND fecha = '2026-11-15' AND hora = '18:00';

INSERT INTO historico_transacciones_sede (id_complejo, anio_mes, id_reserva, monto, metodo_pago)
VALUES (1, '2026-11', 101, 80.00, 'YAPE');

INSERT INTO historico_transacciones_sede (id_complejo, anio_mes, id_reserva, monto, metodo_pago)
VALUES (1, '2026-11', 102, 100.00, 'TARJETA');

INSERT INTO ranking_jugadores_activos (ciudad, partidos_jugados, id_jugador, nombre_jugador)
VALUES ('Lima', 24, 1, 'Miguel Eduardo Condor Tomas');

INSERT INTO ranking_jugadores_activos (ciudad, partidos_jugados, id_jugador, nombre_jugador)
VALUES ('Lima', 19, 2, 'Brandom Cesar Vera Piñas');
