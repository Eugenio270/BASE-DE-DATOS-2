-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 1. Base_datos.sql (Creación de Esquema Dedicado TUCANCHAYA)
-- ============================================================================

ALTER SESSION SET "_ORACLE_SCRIPT"=true;

CREATE USER TUCANCHAYA IDENTIFIED BY "TuCancha2026!"
    DEFAULT TABLESPACE USERS
    TEMPORARY TABLESPACE TEMP
    QUOTA UNLIMITED ON USERS;

GRANT CONNECT, RESOURCE, CREATE VIEW, CREATE PROCEDURE, CREATE ROLE, CREATE USER TO TUCANCHAYA;

-- Conectarse como TUCANCHAYA antes de ejecutar 2. Tablas.sql:
-- ALTER SESSION SET CURRENT_SCHEMA = TUCANCHAYA;
