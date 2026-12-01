# SPEC-LOCAL-SESSION: Sesiones de juego

## Contexto

Una sesión representa el uso real de una mesa. El dispositivo es la fuente de verdad del tiempo. La sesión no incluye productos.

## Objetivo

Permitir abrir, pausar, reanudar, cambiar de mesa y finalizar una sesión, recuperando el estado después de reiniciar la app.

## Alcance

- Abrir sesión en mesa libre.
- Modalidad libre y tiempo definido.
- Pausar y reanudar.
- Cambiar de mesa.
- Finalizar y generar cuenta.
- Recuperación de sesiones abiertas.
- Bloqueo de doble sesión por mesa.
- Historial de pausas y cambios.

## Fuera de alcance

- Productos en la sesión.
- Reservas.
- Clientes.
- Promociones.
- Descuentos automáticos.

## Modelo de datos

Tablas:

- `sesiones_juego`
- `pausas_sesion`
- `cambios_mesa`
- `cuentas` como salida al finalizar.

Reglas de integridad:

- Sin índices explícitos.
- Una sesión activa o en pausa por mesa: validar en aplicación con transacción/bloqueo local.
- `precio_hora` es snapshot.
- Cada cambio de mesa genera un tramo.
- Finalizar crea una cuenta pendiente.

## Módulos

```text
domain/sessions/entities/sesion_juego.dart
domain/sessions/entities/pausa_sesion.dart
domain/sessions/entities/cambio_mesa.dart
domain/sessions/repositories/session_repository.dart
domain/sessions/rules/session_state.dart

application/sessions/usecases/iniciar_sesion.dart
application/sessions/usecases/pausar_sesion.dart
application/sessions/usecases/reanudar_sesion.dart
application/sessions/usecases/cambiar_mesa.dart
application/sessions/usecases/finalizar_sesion.dart
application/sessions/usecases/recuperar_sesiones.dart

infrastructure/sessions/drift/session_dao.dart
infrastructure/sessions/repositories/session_repository_impl.dart

presentation/salon/pages/salon_page.dart
presentation/salon/widgets/salon_table_card.dart
presentation/sessions/widgets/live_session_panel.dart
presentation/sessions/providers/session_providers.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-SESSION-01 | Abrir sesión en mesa libre |
| SPEC-LOCAL-SESSION-02 | Modalidad libre y tiempo definido |
| SPEC-LOCAL-SESSION-03 | Pausar y reanudar |
| SPEC-LOCAL-SESSION-04 | Cambiar de mesa conservando tiempo |
| SPEC-LOCAL-SESSION-05 | Finalizar y crear cuenta |
| SPEC-LOCAL-SESSION-06 | Recuperar sesiones al reiniciar |
| SPEC-LOCAL-SESSION-07 | Una sesión activa/en pausa por mesa |
| SPEC-LOCAL-SESSION-08 | Snapshot de tarifa por sesión y tramo |
| SPEC-LOCAL-SESSION-09 | Historial de pausas y cambios |

## Reglas

- No se abre una sesión en mesa en mantenimiento o inactiva.
- No se abre si la mesa ya tiene sesión activa o en pausa.
- No se abre sin turno de caja abierto.
- En tiempo fijo se muestra el tiempo restante; al llegar a cero se avisa y se pausa la sesión mientras la app está abierta.
- Al reanudar una sesión fija cuyo tiempo ya se cumplió, pasa a tiempo libre.
- El cambio de mesa solo va a una mesa libre.
- La sesión conserva el tiempo total al cambiar de mesa.
- Finalizar una sesión cerrada devuelve conflicto.
- La UI se reconstruye desde la base al iniciar la app.
- El temporizador se calcula con `Clock`, no con `DateTime.now()` disperso.

## UI

- Mapa de mesas con estado, tiempo y total estimado.
- Panel lateral con inicio, pausa, cambio, finalización.
- Diálogo de tiempo definido.
- Confirmación de cierre.
- Estado vacío y error.

## Criterios de aceptación

- Se abre una sesión y la mesa pasa a ocupada.
- No se puede abrir dos veces la misma mesa.
- Pausar detiene el cobro.
- El tiempo fijo muestra el restante y se pausa automáticamente al cumplirse si la app está abierta.
- Reanudar después del límite fijo convierte la sesión a tiempo libre.
- Cambiar de mesa conserva el tiempo.
- Finalizar libera la mesa y crea la cuenta.
- Al reiniciar, el tiempo continúa correctamente.
- La sesión no contiene productos.

## Pruebas

- Dominio: transiciones válidas e inválidas.
- Aplicación: abrir, pausar, reanudar, cambiar, finalizar.
- Integración Drift: persistencia y recuperación.
- Concurrencia local: doble apertura de mesa.
- Widget: mapa, panel y confirmaciones.

## Dependencias

- F0, F1.
- `SPEC-LOCAL-PRICING`.

## Decisiones abiertas

- Tiempo máximo de sesión.
- Si se permite pausa en tiempo definido.
- Comportamiento si el equipo se apaga con una sesión activa.

## Definition of Done

- SPEC aprobado.
- Sesiones y recuperación implementadas.
- Tests verdes.
- Sin SQL en UI ni colores hardcodeados.
