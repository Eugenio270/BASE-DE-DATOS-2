// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: 7. Backups_Restore.js (mongodump / mongorestore)
// ============================================================================

// 1. GENERAR BACKUP LÓGICO COMPLETO (Ejecutar en consola SO):
// mongodump --db=tucanchaya_documental --out="./4. Backups/mongo_backup"

// Con Docker:
// docker exec mongo_tucanchaya mongodump --db=tucanchaya_documental --out=/backups/mongo_backup

// 2. RESTAURAR COLECCIONES:
// mongorestore --db=tucanchaya_documental "./4. Backups/mongo_backup/tucanchaya_documental"
