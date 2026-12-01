# SPEC-LOCAL-HISTORY: Historial operativo

## Contexto

El cajero necesita consultar sus ventas y atenciones de mesa; el administrador necesita auditar toda la operación del establecimiento. La consulta es local, de solo lectura y no altera caja ni stock.

## Objetivo

Permitir consultar el historial de ventas y sesiones de mesa con filtros por fecha y búsqueda, respetando el rol del usuario.

## Alcance

- Pestaña Historial en la navegación.
- Vista combinada de ventas y mesas.
- Filtros Todos, Ventas y Mesas.
- Historial de ventas.
- Historial de atenciones de mesa.
- Filtros por hoy, 7 días, 30 días y rango personalizado.
- Búsqueda por producto, mesa, cajero o número.
- Cajero: solo sus propios registros.
- Administrador: todos los registros del establecimiento.

## Fuera de alcance

- Modificar ventas, cuentas o turnos desde el historial.
- Exportación o impresión.
- Reportes agregados avanzados.
- Sincronización remota.

## Modelo de datos

Lectura de:

- `ventas`
- `detalle_ventas`
- `sesiones_juego`
- `mesas`
- `cuentas`
- `usuarios`

No crea tablas nuevas.

## Módulos

```text
domain/history/entities/history_filter.dart
domain/history/entities/history_result.dart
domain/history/entities/history_sale.dart
domain/history/entities/history_session.dart
domain/history/repositories/history_repository.dart

application/history/usecases/cargar_historial.dart

infrastructure/history/repositories/history_repository_impl.dart

presentation/history/pages/history_page.dart
presentation/history/providers/history_providers.dart
```

## Reglas

- El cajero solo consulta ventas creadas por él y sesiones abiertas por él.
- El administrador consulta todo el establecimiento.
- El filtro de fechas usa días locales y bordes inclusivos.
- La búsqueda no distingue mayúsculas y minúsculas.
- El historial es de solo lectura.
- Las ventas anuladas y las cuentas pendientes se muestran con su estado.

## Criterios de aceptación

- La vista Todos muestra ventas y mesas ordenadas por fecha.
- El cajero no ve registros de otro usuario.
- El administrador ve ventas y sesiones de todos.
- “Hoy”, “7 días”, “30 días” y rango personalizado filtran correctamente.
- La búsqueda por producto, mesa, cajero o número funciona.
- La UI es usable en escritorio y móvil.
