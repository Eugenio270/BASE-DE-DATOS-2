-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 6. Data.sql (Datos Maestros y Transaccionales de Prueba)
-- ============================================================================

INSERT INTO Ciudad (nombre_ciudad, codigo_postal) VALUES ('Lima - Santa Anita', '15011');
INSERT INTO Ciudad (nombre_ciudad, codigo_postal) VALUES ('Arequipa - Yanahuara', '04013');

INSERT INTO ComplejoDeportivo (nombre, direccion, id_ciudad, telefono) VALUES ('Sede Santa Anita', 'Av. Central 123', 1, '0123456');
INSERT INTO ComplejoDeportivo (nombre, direccion, id_ciudad, telefono) VALUES ('Sede Yanahuara', 'Av. Ejército 456', 2, '0549876');

INSERT INTO CanchaSintetica (id_complejo, tipo_cancha, precio_hora) VALUES (1, 'Fútbol 7', 80.00);
INSERT INTO CanchaSintetica (id_complejo, tipo_cancha, precio_hora) VALUES (2, 'Fútbol 11', 140.00);

INSERT INTO JugadorUsuario (nombre_completo, celular, correo) VALUES ('Miguel Eduardo Condor Tomas', '999888777', 'miguel@tucanchaya.com');
INSERT INTO JugadorUsuario (nombre_completo, celular, correo) VALUES ('Brandom Cesar Vera Piñas', '988777666', 'brandom@tucanchaya.com');

INSERT INTO ReservaTurno (id_cancha, id_jugador, fecha_reserva, hora_inicio, hora_fin, monto_total, estado_pago)
VALUES (1, 1, DATE '2026-11-15', TIMESTAMP '2026-11-15 20:00:00', TIMESTAMP '2026-11-15 21:00:00', 80.00, 'PAGADO');

INSERT INTO DividirCuentaPago (id_reserva, id_jugador, monto_pagado, metodo_pago) VALUES (1, 1, 40.00, 'YAPE');
INSERT INTO DividirCuentaPago (id_reserva, id_jugador, monto_pagado, metodo_pago) VALUES (1, 2, 40.00, 'PLIN');

INSERT INTO MatchIncompleto (id_reserva, jugadores_faltantes, nivel_requerido, estado)
VALUES (1, 2, 'Intermedio', 'ABIERTO');

COMMIT;
