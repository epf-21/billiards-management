# ADR-005: Índices únicos parciales para sesiones y turnos

## Decisión

Se agregan dos índices únicos parciales en PostgreSQL:

- Una sesión activa o en pausa por mesa.
- Un turno de caja abierto por sucursal.

No se agregan otros índices en esta fase.

## Motivo

La regla de negocio no puede depender solo del backend: dos solicitudes simultáneas pueden pasar la validación y crear dos sesiones o dos turnos. Estos dos índices son restricciones de integridad, no índices de rendimiento. La base debe impedir el estado inválido aunque el código tenga un error.

## Consecuencias

- La base devuelve un error de unicidad si se intenta abrir dos veces la misma mesa o la misma caja.
- El backend traduce ese error a 409.
- La política general de no agregar índices de rendimiento sigue vigente.
- Los índices se pueden revertir con la migración `00010_session_and_shift_guards.sql`.
