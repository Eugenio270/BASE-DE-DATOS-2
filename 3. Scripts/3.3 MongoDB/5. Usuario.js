// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: 5. Usuario.js (Administración de Usuarios)
// ============================================================================

use tucanchaya_documental;

// Usuario 1: Administrador Documental (Brandom Vera)
db.createUser({
    user: "bvera_admin",
    pwd: "Brandom2026!",
    roles: [ { role: "dbOwner", db: "tucanchaya_documental" } ]
});

// Usuario 2: Operador de Soporte y Lectura/Escritura (Miguel Condor)
db.createUser({
    user: "mcondor_soporte",
    pwd: "Miguel2026!",
    roles: [ { role: "readWrite", db: "tucanchaya_documental" } ]
});
