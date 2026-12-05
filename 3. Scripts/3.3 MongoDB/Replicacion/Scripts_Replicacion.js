// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: Replicacion/Scripts_Replicacion.js (Replica Set Asincrónico)
// ============================================================================

// Inicialización de Replica Set de 3 nodos (1 Primario + 2 Secundarios)
rs.initiate({
    _id: "rs0",
    members: [
        { _id: 0, host: "mongo_tucanchaya:27017", priority: 2 },
        { _id: 1, host: "mongo_sec1:27017", priority: 1 },
        { _id: 2, host: "mongo_sec2:27017", priority: 1 }
    ]
});

// Verificar estado de replicación y sincronización Oplog
rs.status();
