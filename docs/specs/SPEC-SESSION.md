# SPEC-SESSION: Sesiones de juego

## Contexto

Una sesión representa el uso real de una mesa. Debe registrar inicio, pausas, cambios de mesa, fin y la tarifa aplicada. El servidor es la fuente de verdad del tiempo.

## Alcance

- Iniciar sesión en una mesa libre.
- Modo tiempo libre y tiempo fijo.
- Pausar y reanudar.
- Cambiar de mesa sin perder tiempo acumulado.
- Finalizar y generar la cuenta.
- Listar sesiones activas o en pausa de la sucursal.
- Bloquear doble sesión por mesa con el índice único parcial.
- Conservar snapshot de tarifa por sesión y por tramo de cambio de mesa.

## Fuera de alcance

- Ventas de productos.
- Pagos.
- Descuentos y promociones.
- Reservas.
- Clientes.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-SESSION-01 | Iniciar, pausar, reanudar, cambiar mesa y finalizar |
| SPEC-SESSION-02 | Modalidades tiempo libre y tiempo fijo |
| SPEC-SESSION-03 | Cambio de mesa sin perder tiempo acumulado |
| SPEC-SESSION-04 | Una sola sesión activa o en pausa por mesa |
| SPEC-SESSION-05 | El tiempo se calcula en el servidor con reloj controlable |
| SPEC-SESSION-06 | Historial y tarifa aplicada conservados |

## Contrato

- `GET /api/v1/sessions`
- `POST /api/v1/sessions`
- `POST /api/v1/sessions/{sessionId}/pause`
- `POST /api/v1/sessions/{sessionId}/resume`
- `POST /api/v1/sessions/{sessionId}/change-table`
- `POST /api/v1/sessions/{sessionId}/finish`

## Reglas

- La mesa debe existir, estar activa y no estar en mantenimiento.
- La tarifa de la mesa debe estar activa y pertenecer a la sucursal.
- La sesión guarda `rate_id` y `hourly_rate` al iniciar.
- Un cambio de mesa actualiza la tarifa de la sesión a la de la mesa destino.
- Cada tramo de cambio de mesa guarda minutos jugados y precio por hora del tramo.
- Una mesa no puede tener dos sesiones activas o en pausa.
- Una sesión finalizada no se puede pausar, reanudar, cambiar ni finalizar de nuevo.
- Finalizar crea una cuenta pendiente con el monto de tiempo.
- La cuenta no se duplica aunque se repita la solicitud.
- El tiempo se calcula sin contar pausas.
- El total se redondea una sola vez a dos decimales.

## Criterios de aceptación

- Una sesión de 30 minutos a 15 Bs por hora genera 7.50 Bs.
- Una sesión de 20 minutos a 15 Bs y 10 minutos a 20 Bs genera 8.33 Bs.
- Una sesión de 30 minutos con 10 minutos de pausa genera 5.00 Bs.
- Abrir dos veces la misma mesa devuelve 409.
- Finalizar dos veces la misma sesión devuelve 409.
- La mesa queda libre al finalizar.
- Una sesión en mantenimiento devuelve 409.
- `fixed_time` sin minutos contratados devuelve 400.

## Pruebas

- Unitarias de pricing: 30 minutos, pausas, cambio de mesa y redondeo único.
- Unitarias de servicio: modo libre, modo fijo sin minutos y finalización.
- Integración: inicio, pausa, reanudación, cambio de mesa y fin contra PostgreSQL.
- Concurrencia: dos inicios simultáneos en la misma mesa.
- Handlers: 201, 200, 400, 403, 404 y 409.

## Decisiones relacionadas

- D-02: índices únicos parciales para sesión y turno.
- D-04: tiempo fijo cobra minutos jugados.

## Trazabilidad

- `docs/architecture.md` 5.2, 5.3, 10.3.
- `docs/billiards_modelo.dbml` sesiones, pausas y cambios de mesa.
- `docs/decisiones/ADR-001-dinero-y-cobro.md`.
- `docs/decisiones/ADR-005-concurrencia.md`.
- `docs/decisiones/ADR-006-tiempo-fijo.md`.
