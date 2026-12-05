// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: 6. Data.js (Documentos de Prueba en las 7 Colecciones)
// ============================================================================

use tucanchaya_documental;

db.resenas_canchas.insertMany([
    { id_cancha: 1, id_jugador: 1, calificacion: 5, comentario: "Excelente cancha, muy buena iluminacion.", fecha: new Date("2026-11-15") },
    { id_cancha: 1, id_jugador: 2, calificacion: 2, comentario: "El cesped sintetico esta desgastado en el area.", fecha: new Date("2026-11-18") }
]);

db.chat_matches.insertOne({
    id_match: 1,
    id_reserva: 1,
    mensajes: [
        { id_jugador: 1, nombre: "Miguel", texto: "Faltan 2 para completar el 7vs7", hora: "18:30" },
        { id_jugador: 2, nombre: "Brandom", texto: "Yo llevo arquero", hora: "18:35" }
    ]
});

db.notificaciones_push.insertOne({
    id_jugador: 1,
    titulo: "Reserva Confirmada",
    mensaje: "Tu turno en Sede Santa Anita empieza en 1 hora.",
    leido: false,
    fecha_envio: new Date("2026-11-20T17:00:00Z")
});

db.preferencias_jugador.insertOne({
    id_jugador: 1,
    posicion_favorita: "Mediocampista",
    pierna_habil: "Derecha",
    horarios_preferidos: ["19:00", "20:00", "21:00"],
    distritos: ["Santa Anita", "La Molina"]
});

db.tickets_soporte.insertOne({
    id_ticket: "TCK-001",
    id_jugador: 2,
    asunto: "Problema con division de pago Yape",
    estado: "ABIERTO",
    prioridad: "ALTA",
    fecha_creacion: new Date("2026-11-21")
});

db.equipamiento_adicional.insertOne({
    id_complejo: 1,
    id_reserva: 1,
    items_alquilados: [
        { item: "Chalecos deportivos", cantidad: 14, costo: 15.00 },
        { item: "Balon N5", cantidad: 1, costo: 10.00 }
    ]
});

db.promociones_dinamicas.insertOne({
    codigo: "NOCTURNO20",
    descuento_porcentaje: 20,
    dias_aplicables: ["Lunes", "Martes"],
    activo: true
});
