-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: PostgreSQL 16
-- ARCHIVO: 7. Backups_Restore.sql (Comandos de Respaldo y Restauración)
-- ============================================================================

-- 1. GENERAR BACKUP LÓGICO COMPLETO (Ejecutar en terminal / CMD):
-- pg_dump -U postgres -h localhost -p 5432 -F p -f "backup_tucanchaya_seguridad.sql" tucanchaya_seguridad

-- Con Docker:
-- docker exec postgres_tucanchaya pg_dump -U postgres -F p -f /backups/backup_tucanchaya_seguridad.sql tucanchaya_seguridad

-- 2. RESTAURAR BACKUP EN CASO DE FALLO:
-- psql -U postgres -h localhost -p 5432 -d tucanchaya_seguridad -f "backup_tucanchaya_seguridad.sql"
