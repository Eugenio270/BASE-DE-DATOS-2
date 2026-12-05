-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: 2. Tablas.sql (7 Entidades de Seguridad y Auditoría)
-- ============================================================================

CREATE TABLE IF NOT EXISTS UsuarioSistema (
    id_usuario SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    contrasenia VARCHAR(255) NOT NULL,
    estado BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Rol (
    id_rol SERIAL PRIMARY KEY,
    nombre_rol VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT
);

CREATE TABLE IF NOT EXISTS Permiso (
    id_permiso SERIAL PRIMARY KEY,
    nombre_permiso VARCHAR(60) NOT NULL UNIQUE,
    modulo VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS RolPermiso (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    PRIMARY KEY (id_rol, id_permiso),
    CONSTRAINT fk_rp_rol FOREIGN KEY (id_rol) REFERENCES Rol(id_rol) ON DELETE CASCADE,
    CONSTRAINT fk_rp_permiso FOREIGN KEY (id_permiso) REFERENCES Permiso(id_permiso) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS UsuarioRol (
    id_usuario INT NOT NULL,
    id_rol INT NOT NULL,
    PRIMARY KEY (id_usuario, id_rol),
    CONSTRAINT fk_ur_usuario FOREIGN KEY (id_usuario) REFERENCES UsuarioSistema(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_ur_rol FOREIGN KEY (id_rol) REFERENCES Rol(id_rol) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS SesionActiva (
    id_sesion SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL,
    token_sesion VARCHAR(255) NOT NULL UNIQUE,
    ip_conexion VARCHAR(45) NOT NULL,
    fecha_expiracion TIMESTAMP NOT NULL,
    CONSTRAINT fk_sa_usuario FOREIGN KEY (id_usuario) REFERENCES UsuarioSistema(id_usuario) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS BitacoraSeguridad (
    id_bitacora SERIAL,
    id_usuario INT NOT NULL,
    accion VARCHAR(100) NOT NULL,
    detalles TEXT,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_bitacora, fecha_registro),
    CONSTRAINT fk_bs_usuario FOREIGN KEY (id_usuario) REFERENCES UsuarioSistema(id_usuario)
) PARTITION BY RANGE (fecha_registro);
