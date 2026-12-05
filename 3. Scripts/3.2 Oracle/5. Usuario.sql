-- ============================================================================
-- PROYECTO: TuCanchaYa | MOTOR: Oracle 21c
-- ARCHIVO: 5. Usuario.sql (Roles y Privilegios Operativos)
-- ============================================================================

-- Usuario 1: Cajero de Reservas (Miguel Condor) - Sin permiso DELETE
CREATE ROLE rol_cajero_reserva;
GRANT SELECT, INSERT, UPDATE ON TUCANCHAYA.ReservaTurno TO rol_cajero_reserva;
GRANT SELECT ON TUCANCHAYA.CanchaSintetica TO rol_cajero_reserva;

CREATE USER rcondor_cajero IDENTIFIED BY "Cajero123!";
GRANT CREATE SESSION TO rcondor_cajero;
GRANT rol_cajero_reserva TO rcondor_cajero;

-- Usuario 2: Analista de Pagos Fraccionados (Brandom Vera)
CREATE ROLE rol_analista_pagos;
GRANT SELECT, INSERT ON TUCANCHAYA.DividirCuentaPago TO rol_analista_pagos;
GRANT SELECT ON TUCANCHAYA.ReservaTurno TO rol_analista_pagos;

CREATE USER bvera_pagos IDENTIFIED BY "Pagos123!";
GRANT CREATE SESSION TO bvera_pagos;
GRANT rol_analista_pagos TO bvera_pagos;
