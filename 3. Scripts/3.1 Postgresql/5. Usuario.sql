-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: 5. Usuario.sql (Roles y Privilegios)
-- ============================================================================

-- Usuario 1: Administrador de Seguridad (Miguel Condor)
CREATE ROLE rol_admin_seguridad;
GRANT ALL PRIVILEGES ON DATABASE tucanchaya_seguridad TO rol_admin_seguridad;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO rol_admin_seguridad;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO rol_admin_seguridad;

CREATE USER mcondor_admin WITH PASSWORD 'Admin123!';
GRANT rol_admin_seguridad TO mcondor_admin;

-- Usuario 2: Auditor de Seguridad de Solo Lectura (Brandom Vera)
CREATE ROLE rol_auditor_seguridad;
GRANT CONNECT ON DATABASE tucanchaya_seguridad TO rol_auditor_seguridad;
GRANT SELECT ON BitacoraSeguridad, SesionActiva, UsuarioSistema TO rol_auditor_seguridad;

CREATE USER bvera_auditor WITH PASSWORD 'Auditor123!';
GRANT rol_auditor_seguridad TO bvera_auditor;
