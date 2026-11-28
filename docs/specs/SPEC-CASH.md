# SPEC-CASH: Caja, pagos y cierre de turno

## Contexto

Cada cobro debe ocurrir dentro de un turno de caja abierto. Al cerrar, el cajero cuenta el efectivo y el sistema compara el efectivo esperado con el contado. Un pago puede cobrar una cuenta de mesa (tiempo) o una venta de productos, nunca ambas.

## Alcance

- Abrir un turno de caja por sucursal.
- Cerrar turno con efectivo contado.
- Registrar pagos en efectivo, QR y transferencia.
- Permitir pagos parciales y combinados.
- Vincular cada pago al turno abierto.
- Cobrar cuentas de mesa y ventas de productos.
- Registrar movimientos de caja: ingreso, retiro, gasto y devolución.
- Calcular efectivo esperado y diferencia.
- Reporte de cierre por método y por concepto: tiempo y productos.
- Idempotencia de pagos con `Idempotency-Key`.
- Consultar la cuenta de una sesión.

## Fuera de alcance

- Gastos completos con comprobantes.
- Compras.
- Prepago y créditos.
- Conciliación bancaria de QR.
- Reportes históricos avanzados.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-CASH-01 | Abrir y cerrar turno de caja |
| SPEC-CASH-02 | Un solo turno abierto por sucursal |
| SPEC-CASH-03 | Pagos en efectivo, QR y transferencia |
| SPEC-CASH-04 | Movimientos de caja y efectivo esperado |
| SPEC-CASH-05 | Efectivo esperado contra contado |
| SPEC-CASH-06 | Reporte por método y concepto |
| SPEC-CASH-07 | Cada pago pertenece al turno en que se cobra |
| SPEC-CASH-08 | Un pago aplica a una cuenta o a una venta, nunca a ambas |

## Contrato

- `POST /api/v1/cash/shifts`
- `POST /api/v1/cash/shifts/{shiftId}/close`
- `POST /api/v1/cash/payments`
- `POST /api/v1/cash/movements`
- `GET /api/v1/cash/accounts/{sessionId}`

## Reglas

- El turno abre con un monto inicial mayor o igual a cero.
- Solo puede haber un turno abierto por sucursal.
- Un usuario compartido debe indicar `responsibleName` al abrir.
- Todo pago requiere un turno abierto.
- El pago no puede superar el saldo de la cuenta o de la venta.
- Una cuenta pagada no acepta más pagos.
- Una venta anulada no acepta pagos.
- Una cuenta anulada no acepta pagos.
- Si el pago completa el total, la cuenta o venta pasa a pagada; si no, queda pendiente.
- Un pago en efectivo genera un movimiento de caja tipo `income`.
- QR y transferencia no afectan el efectivo esperado.
- La devolución requiere `accountId` o `saleId`, nunca ambos.
- El cierre usa `expected = opening + income - withdrawal - expense - refund`.
- El reporte suma pagos por método y pagos por concepto: cuenta = tiempo, venta = productos.
- Un reintento con la misma `Idempotency-Key` devuelve el mismo pago.

## Criterios de aceptación

- Abrir un turno de 50 funciona.
- Abrir un segundo turno en la misma sucursal devuelve 409.
- Pagar 5 en efectivo deja la cuenta pagada y registra un ingreso de caja.
- Pagar 2 en efectivo y 3 por QR deja la cuenta pagada y suma 5 al reporte.
- Cobrar una venta de productos de 6.00 con `saleId` la deja pagada.
- Un pago mayor al saldo devuelve 409.
- Un pago sin turno abierto devuelve 409.
- Un pago con `accountId` y `saleId` devuelve 400.
- Un retiro de 10 reduce el efectivo esperado.
- Cerrar con 47 cuando el esperado es 47 deja diferencia 0.
- El reporte muestra efectivo 7, QR 3, tiempo de mesa 7 y ventas de productos 10.
- Repetir un pago con la misma clave devuelve el mismo ID.
- Cerrar dos veces devuelve 409.

## Pruebas

- Unitarias del servicio: apertura, cierre, método inválido, devolución sin cuenta o venta y consulta de cuenta.
- Integración: pagos parciales de cuenta y venta, idempotencia, movimientos y cierre.
- Handlers: 200, 201, 400, 403, 404 y 409.
- Prueba de efectivo esperado con ingresos y retiros.
- Regresión: el reporte separa tiempo de productos y no suma una venta a la cuenta.

## Decisiones relacionadas

- D-09: `cash_movements` es el libro de efectivo.
- D-10: reporte de cierre por método y concepto.
- D-15: ventas de productos independientes de la mesa.

## Trazabilidad

- `docs/architecture.md` 5.5, 5.6 y 11.3.
- `docs/billiards_modelo.dbml` turnos, cuentas, ventas, pagos y movimientos.
- `docs/decisiones/ADR-010-libro-de-caja.md`.
- `docs/decisiones/ADR-011-reporte-de-cierre.md`.
- `docs/decisiones/ADR-012-ventas-independientes.md`.
- `docs/IMPLEMENTATION_PLAN.md` Fase 5.
