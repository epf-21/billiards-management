# ADR-012: Ventas de productos independientes de la mesa

## Decisión

La venta de productos es una operación independiente de la mesa y de la sesión de juego.

- Una venta (`sales`) agrupa una o varias líneas (`sale_items`).
- La venta no se asocia a `sessions` ni a `accounts`.
- Comprar una Coca-Cola se registra en `sales`; no aumenta el total de la cuenta de ninguna mesa.
- La cuenta de una sesión cobra únicamente tiempo de mesa: `total_amount = time_amount - discount_amount`.
- Cada línea guarda snapshot de `product_name`, `unit_price` y `quantity`; el detalle es inmutable.
- La venta descuenta stock y registra un movimiento de inventario por línea.
- Una venta anulada devuelve el stock; no se editan líneas individuales.
- Un pago se aplica exactamente a una cuenta o a una venta, nunca a ambas.
- Los conceptos del cierre de caja pasan a ser **tiempo** y **ventas de productos**.

## Motivo

Un cliente puede comprar una bebida sin estar jugando, pagar en el mostrador y retirarse. Si el producto se modela como consumo de una sesión, la venta queda contaminada por la mesa, obliga a abrir una sesión inexistente y mezcla dos cobros que el cliente puede querer separados.

Separar la venta permite:

- Cobrar productos sin mesa.
- Cerrar la cuenta de tiempo sin arrastrar productos.
- Reportar ventas de mostrador y tiempo de mesa como conceptos distintos.
- Anular una venta sin afectar la sesión.
- Mantener trazabilidad de stock por venta y por producto.

## Consecuencias

- `consumptions` se reemplaza por `sales` y `sale_items`.
- `accounts.consumptions_amount` desaparece.
- `inventory_movements` referencia `sale_item_id`, no `consumption_id`.
- `payments`, `cash_movements`, `balance_movements` y `credits` aceptan una cuenta o una venta como origen.
- Los reportes de cierre separan tiempo y productos.
- Las filas históricas de consumos se migran como ventas legacy anuladas para conservar detalle y trazabilidad de inventario, mientras el importe histórico permanece en la cuenta.
- El backend implementa ventas independientes: `sales`, pagos por venta, anulación con reposición de stock y reporte de caja por tiempo/productos.
- OpenAPI, DBML, SPECs y migraciones deben actualizarse en el mismo cambio.
