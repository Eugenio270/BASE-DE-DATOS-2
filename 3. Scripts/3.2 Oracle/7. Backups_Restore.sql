-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 7. Backups_Restore.sql (Oracle Data Pump expdp / impdp)
-- ============================================================================

-- 1. GENERAR BACKUP LÓGICO DEL ESQUEMA TUCANCHAYA (Ejecutar en consola SO):
-- expdp TUCANCHAYA/TuCancha2026!@localhost:1521/XEPDB1 schemas=TUCANCHAYA directory=DATA_PUMP_DIR dumpfile=backup_tucanchaya_oracle.dmp logfile=backup_oracle.log

-- 2. RESTAURAR ESQUEMA EN CASO DE DESASTRE:
-- impdp TUCANCHAYA/TuCancha2026!@localhost:1521/XEPDB1 schemas=TUCANCHAYA directory=DATA_PUMP_DIR dumpfile=backup_tucanchaya_oracle.dmp logfile=restore_oracle.log table_exists_action=REPLACE
