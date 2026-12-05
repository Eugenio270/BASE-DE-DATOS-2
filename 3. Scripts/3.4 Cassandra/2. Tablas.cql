-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Apache Cassandra 4.1
-- ARCHIVO: 2. Tablas.cql (7 Tablas Analíticas Query-Driven)
-- ============================================================================

USE tucanchaya_analitica;

CREATE TABLE IF NOT EXISTS metricas_demanda_horaria (
    id_cancha int,
    fecha date,
    hora text,
    total_reservas counter,
    PRIMARY KEY ((id_cancha, fecha), hora)
);

CREATE TABLE IF NOT EXISTS bitacora_accesos_tiempo_real (
    id_usuario int,
    fecha date,
    timestamp_evento timestamp,
    ip_origen text,
    dispositivo text,
    PRIMARY KEY ((id_usuario, fecha), timestamp_evento)
) WITH CLUSTERING ORDER BY (timestamp_evento DESC);

CREATE TABLE IF NOT EXISTS historico_transacciones_sede (
    id_complejo int,
    anio_mes text,
    id_reserva int,
    monto decimal,
    metodo_pago text,
    PRIMARY KEY ((id_complejo, anio_mes), id_reserva)
);

CREATE TABLE IF NOT EXISTS ranking_jugadores_activos (
    ciudad text,
    partidos_jugados int,
    id_jugador int,
    nombre_jugador text,
    PRIMARY KEY ((ciudad), partidos_jugados, id_jugador)
) WITH CLUSTERING ORDER BY (partidos_jugados DESC);

CREATE TABLE IF NOT EXISTS metricas_cancelaciones (
    id_complejo int,
    fecha date,
    motivo text,
    cantidad counter,
    PRIMARY KEY ((id_complejo, fecha), motivo)
);

CREATE TABLE IF NOT EXISTS telemetria_app_movil (
    pantalla text,
    fecha date,
    tiempo_carga_ms int,
    id_sesion uuid,
    PRIMARY KEY ((pantalla, fecha), id_sesion)
);

CREATE TABLE IF NOT EXISTS ingresos_por_tipo_cancha (
    tipo_cancha text,
    fecha date,
    ingresos_acumulados counter,
    PRIMARY KEY ((tipo_cancha), fecha)
);
