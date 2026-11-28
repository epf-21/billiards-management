# ADR-011: Reporte de cierre por método y concepto

## Decisión

El cierre de turno devuelve:

- Efectivo esperado.
- Efectivo contado.
- Diferencia.
- Totales cobrados por método: efectivo, QR y transferencia.
- Totales cobrados por concepto: tiempo de mesa y ventas de productos.

El efectivo esperado es `apertura + ingresos - retiros - gastos - devoluciones`.

Los totales por método salen de `payments` del turno. Los totales por concepto salen de los pagos del turno agrupados por su origen: pagos con `account_id` suman tiempo de mesa; pagos con `sale_id` suman ventas de productos. Cada pago se aplica a una sola cuenta o venta.

## Motivo

El cajero necesita un número claro para cuadrar el cajón y el dueño necesita ver cuánto se cobró y por qué concepto. Mezclar efectivo con QR o sumar cuentas varias veces produce reportes que no coinciden.

## Consecuencias

- Un turno sin pagos muestra totales en cero.
- Una cuenta o venta con pagos en dos turnos aparece en el reporte de ambos turnos por el monto efectivamente cobrado en cada uno.
- La conciliación de QR y transferencia queda fuera del MVP.
- Las cuentas y ventas anuladas no entran al reporte de ingresos.
