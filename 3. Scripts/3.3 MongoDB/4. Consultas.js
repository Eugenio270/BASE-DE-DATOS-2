// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: 4. Consultas.js (Consultas de Negocio NoSQL)
// ============================================================================

use tucanchaya_documental;

// Autor: Brandom Cesar Vera Piñas
// Identificar canchas con reseñas menores a 3 estrellas para mantenimiento preventivo
db.resenas_canchas.find(
    { calificacion: { $lt: 3 } },
    { _id: 0, id_cancha: 1, comentario: 1, calificacion: 1 }
);

// Autor: Miguel Eduardo Condor Tomás
// Listar tickets de soporte abiertos con prioridad ALTA
db.tickets_soporte.find(
    { estado: "ABIERTO", prioridad: "ALTA" },
    { _id: 0, id_ticket: 1, id_jugador: 1, asunto: 1 }
);
