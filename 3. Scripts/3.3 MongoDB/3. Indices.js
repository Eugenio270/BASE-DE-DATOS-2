// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: 3. Indices.js
// ============================================================================

use tucanchaya_documental;

// Índice compuesto para filtrar reseñas negativas por cancha
db.resenas_canchas.createIndex({ id_cancha: 1, calificacion: 1 });

// Índice único para códigos de tickets de soporte
db.tickets_soporte.createIndex({ id_ticket: 1 }, { unique: true });

db.resenas_canchas.getIndexes();
