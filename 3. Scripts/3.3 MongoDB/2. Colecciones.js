// ============================================================================
// PROYECTO: TuCanchaYa | MOTOR: MongoDB 7.0
// ARCHIVO: 2. Colecciones.js (7 Colecciones Documentales)
// ============================================================================

use tucanchaya_documental;

db.createCollection("resenas_canchas");
db.createCollection("chat_matches");
db.createCollection("notificaciones_push");
db.createCollection("preferencias_jugador");
db.createCollection("tickets_soporte");
db.createCollection("equipamiento_adicional");
db.createCollection("promociones_dinamicas");

show collections;
