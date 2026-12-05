-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 2. Tablas.sql (7 Entidades del Núcleo Transaccional)
-- ============================================================================

CREATE TABLE Ciudad (
    id_ciudad NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre_ciudad VARCHAR2(100) NOT NULL,
    codigo_postal VARCHAR2(20)
);

CREATE TABLE ComplejoDeportivo (
    id_complejo NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR2(100) NOT NULL,
    direccion VARCHAR2(150) NOT NULL,
    id_ciudad NUMBER NOT NULL,
    telefono VARCHAR2(20),
    CONSTRAINT fk_cd_ciudad FOREIGN KEY (id_ciudad) REFERENCES Ciudad(id_ciudad)
);

CREATE TABLE CanchaSintetica (
    id_cancha NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_complejo NUMBER NOT NULL,
    tipo_cancha VARCHAR2(50) NOT NULL,
    precio_hora NUMBER(10,2) NOT NULL,
    estado VARCHAR2(20) DEFAULT 'DISPONIBLE',
    CONSTRAINT fk_cs_complejo FOREIGN KEY (id_complejo) REFERENCES ComplejoDeportivo(id_complejo)
);

CREATE TABLE JugadorUsuario (
    id_jugador NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre_completo VARCHAR2(120) NOT NULL,
    celular VARCHAR2(15) NOT NULL UNIQUE,
    correo VARCHAR2(100) NOT NULL UNIQUE
);

-- Tabla principal particionada horizontalmente por sede (ID_CANCHA)
CREATE TABLE ReservaTurno (
    id_reserva NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cancha NUMBER NOT NULL,
    id_jugador NUMBER NOT NULL,
    fecha_reserva DATE NOT NULL,
    hora_inicio TIMESTAMP NOT NULL,
    hora_fin TIMESTAMP NOT NULL,
    monto_total NUMBER(10,2) NOT NULL,
    estado_pago VARCHAR2(20) DEFAULT 'PENDIENTE',
    CONSTRAINT fk_rt_cancha FOREIGN KEY (id_cancha) REFERENCES CanchaSintetica(id_cancha),
    CONSTRAINT fk_rt_jugador FOREIGN KEY (id_jugador) REFERENCES JugadorUsuario(id_jugador)
)
PARTITION BY RANGE (id_cancha) (
    PARTITION p_sede_lima VALUES LESS THAN (51),
    PARTITION p_sede_arequipa VALUES LESS THAN (MAXVALUE)
);

CREATE TABLE DividirCuentaPago (
    id_pago_fraccionado NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_reserva NUMBER NOT NULL,
    id_jugador NUMBER NOT NULL,
    monto_pagado NUMBER(10,2) NOT NULL,
    metodo_pago VARCHAR2(50),
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_dcp_reserva FOREIGN KEY (id_reserva) REFERENCES ReservaTurno(id_reserva),
    CONSTRAINT fk_dcp_jugador FOREIGN KEY (id_jugador) REFERENCES JugadorUsuario(id_jugador)
);

CREATE TABLE MatchIncompleto (
    id_match NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_reserva NUMBER NOT NULL,
    jugadores_faltantes NUMBER NOT NULL,
    nivel_requerido VARCHAR2(50),
    estado VARCHAR2(20) DEFAULT 'ABIERTO',
    CONSTRAINT fk_mi_reserva FOREIGN KEY (id_reserva) REFERENCES ReservaTurno(id_reserva)
);
