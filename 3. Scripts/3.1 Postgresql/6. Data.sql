-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: 6. Data.sql (Carga Inicial y Volumen para Pruebas de Índices)
-- ============================================================================

INSERT INTO UsuarioSistema (nombre_completo, correo, contrasenia) VALUES
('Miguel Eduardo Condor Tomás', 'mcondor@tucanchaya.com', 'hash_sha256_miguel'),
('Brandom Cesar Vera Piñas', 'bvera@tucanchaya.com', 'hash_sha256_brandom')
ON CONFLICT DO NOTHING;

INSERT INTO Rol (nombre_rol, descripcion) VALUES
('Administrador', 'Control total sobre seguridad y auditoría'),
('Auditor', 'Solo lectura sobre bitácoras y sesiones')
ON CONFLICT DO NOTHING;

INSERT INTO Permiso (nombre_permiso, modulo) VALUES
('LEER_BITACORA', 'AUDITORIA'),
('GESTIONAR_USUARIOS', 'SEGURIDAD')
ON CONFLICT DO NOTHING;

INSERT INTO RolPermiso VALUES (1, 1), (1, 2), (2, 1) ON CONFLICT DO NOTHING;
INSERT INTO UsuarioRol VALUES (1, 1), (2, 2) ON CONFLICT DO NOTHING;

INSERT INTO SesionActiva (id_usuario, token_sesion, ip_conexion, fecha_expiracion) VALUES
(1, 'tok_jwt_miguel_2026_001', '192.168.1.10', '2026-12-31 23:59:59'),
(2, 'tok_jwt_brandom_2026_002', '192.168.1.11', '2026-12-31 23:59:59')
ON CONFLICT DO NOTHING;

-- Inserción masiva de 10,000 registros distribuidos en F1 (2025) y F2 (2026)
DO $$
BEGIN
    FOR i IN 1..5000 LOOP
        INSERT INTO BitacoraSeguridad (id_usuario, accion, detalles, fecha_registro)
        VALUES (1, 'LOGIN_HISTORICO', 'Acceso histórico ' || i, '2025-06-15 10:00:00'::timestamp + (i || ' minutes')::interval);
    END LOOP;
    FOR i IN 1..5000 LOOP
        INSERT INTO BitacoraSeguridad (id_usuario, accion, detalles, fecha_registro)
        VALUES (2, 'LOGIN_EXITOSO', 'Acceso 2026 numero ' || i, '2026-11-01 08:00:00'::timestamp + (i || ' seconds')::interval);
    END LOOP;
END $$;
