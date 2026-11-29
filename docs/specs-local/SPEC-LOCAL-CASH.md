# SPEC-LOCAL-CASH: Caja, pagos y cierre

## Contexto

Todo cobro ocurre dentro de un turno de caja abierto. Un pago pertenece a una cuenta de mesa o a una venta de productos, nunca a ambas. El efectivo esperado se calcula desde el libro de movimientos.

## Objetivo

Operar la caja local de apertura a cierre, con pagos parciales, movimientos y reporte de diferencias.

## Alcance

- Abrir turno.
- Cerrar turno.
- Un turno abierto por local.
- Pagos en efectivo, QR y transferencia.
- Pagos parciales y combinados.
- Pago de cuenta o venta.
- Movimientos de caja: ingreso, retiro, gasto, devolución.
- Efectivo esperado, contado y diferencia.
- Reporte por método y concepto.
- Historial del turno.

## Fuera de alcance

- Pasarela QR.
- Conciliación bancaria.
- Gastos con comprobantes.
- Prepago y créditos.
- Sincronización.

## Modelo de datos

- `turnos_caja`
- `cuentas`
- `ventas`
- `pagos`
- `movimientos_caja`

Invariantes:

- Sin índices explícitos.
- Un turno abierto por local: validar en aplicación.
- `pagos.cuenta_id` o `pagos.venta_id`, nunca ambos.
- `movimientos_caja.cuenta_id` o `venta_id` solo en devolución.
- El efectivo esperado usa `movimientos_caja`.
- Los totales por concepto usan pagos del turno.

## Módulos

```text
domain/cash/entities/turno_caja.dart
domain/cash/entities/pago.dart
domain/cash/entities/movimiento_caja.dart
domain/cash/repositories/cash_repository.dart
domain/cash/rules/cash_rules.dart

application/cash/usecases/abrir_turno.dart
application/cash/usecases/cerrar_turno.dart
application/cash/usecases/registrar_pago.dart
application/cash/usecases/registrar_movimiento.dart
application/cash/usecases/calcular_cierre.dart

infrastructure/cash/drift/cash_dao.dart
infrastructure/cash/repositories/cash_repository_impl.dart

presentation/cash/pages/cash_page.dart
presentation/cash/widgets/payment_dialog.dart
presentation/cash/widgets/close_shift_dialog.dart
presentation/cash/providers/cash_providers.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-CASH-01 | Abrir turno con fondo |
| SPEC-LOCAL-CASH-02 | Un solo turno abierto |
| SPEC-LOCAL-CASH-03 | Pagos efectivo, QR y transferencia |
| SPEC-LOCAL-CASH-04 | Pagos parciales y combinados |
| SPEC-LOCAL-CASH-05 | Pago de cuenta o venta |
| SPEC-LOCAL-CASH-06 | Movimientos de caja |
| SPEC-LOCAL-CASH-07 | Efectivo esperado y diferencia |
| SPEC-LOCAL-CASH-08 | Reporte por método y concepto |
| SPEC-LOCAL-CASH-09 | Idempotencia local por operación |
| SPEC-LOCAL-CASH-10 | Historial del turno |

## Reglas

- No se cobra sin turno abierto.
- Un pago no supera el saldo del sujeto.
- Una cuenta o venta pagada no acepta más pagos.
- Una cuenta o venta anulada no acepta pagos.
- Efectivo genera movimiento `income`.
- QR y transferencia no afectan efectivo esperado.
- Una devolución requiere cuenta o venta y genera `refund`.
- El cierre usa `apertura + ingresos - retiros - gastos - devoluciones`.
- Los totales por concepto separan tiempo y productos.
- Las ventas anuladas no suman a ingresos.
- El cierre es transaccional.

## UI

- Estado del turno.
- Apertura con fondo.
- Tabla de pagos con origen Cuenta/Mostrador.
- Movimientos de caja.
- Cierre con efectivo contado y diferencia.
- Resumen por método y concepto.

## Criterios de aceptación

- Abrir turno de 50.
- No abrir un segundo turno.
- Cobrar cuenta y venta por separado.
- Rechazar pago con cuenta y venta a la vez.
- Un pago parcial deja pendiente; el final paga.
- Un retiro reduce el esperado.
- Cerrar 47 contra 47 deja diferencia cero.
- El reporte separa tiempo y productos.
- Una venta anulada no suma ingresos.

## Pruebas

- Unitarias: apertura, cierre, métodos, devoluciones.
- Aplicación: pagos parciales, sujeto, cierre.
- Integración Drift: turno, pagos, movimientos y reporte.
- Concurrencia local: doble apertura.
- Widget: caja, pago y cierre.

## Dependencias

- F0-F2.
- `SPEC-LOCAL-PRICING`.
- Los pagos y devoluciones de ventas se integran al completar F3.

## Decisiones abiertas

- Si se permite caja abierta sin usuario compartido.
- Redondeo de pagos combinados.
- Cómo se maneja una devolución parcial.

## Definition of Done

- SPEC aprobado.
- Caja completa implementada.
- Reporte de cierre correcto.
- Tests y transacciones verdes.
