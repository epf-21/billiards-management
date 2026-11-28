# SPEC-SALES: Ventas de productos

## Contexto

Los productos se venden en el mostrador de forma independiente de las mesas. Comprar una Coca-Cola no abre ni modifica una sesión de juego: se registra en una venta propia, se descuenta stock y se cobra por separado. La cuenta de una mesa solo cobra tiempo.

## Alcance

- Registrar una venta con una o varias líneas de producto.
- Guardar snapshot de nombre, precio unitario y cantidad.
- Descontar stock y registrar movimientos de inventario por línea.
- Cobrar la venta con uno o varios pagos.
- Anular una venta completa y devolver el stock.
- Listar y consultar ventas de la sucursal.
- Rechazar stock insuficiente.
- Soportar productos de servicio sin stock.
- Mantener la venta separada de sesiones y cuentas de mesa.

## Fuera de alcance

- Asociar productos a una mesa o sesión.
- Sumar productos a la cuenta de una mesa.
- Quitar o editar líneas individuales después de registrar la venta.
- Compras y proveedores.
- Ajustes manuales de inventario.
- Variantes de producto.
- Descuentos e impuestos.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-SALES-01 | La venta es independiente de mesas y sesiones |
| SPEC-SALES-02 | Descontar stock y registrar movimiento por línea |
| SPEC-SALES-03 | Total de venta = suma de subtotales de líneas |
| SPEC-SALES-04 | Snapshot de nombre y precio al momento de la venta |
| SPEC-SALES-05 | La cuenta de mesa solo cobra tiempo |
| SPEC-SALES-06 | Anular una venta devuelve el stock completo |
| SPEC-SALES-07 | Un pago pertenece a una cuenta o a una venta, nunca a ambas |

## Contrato

- `GET /api/v1/sales`
- `POST /api/v1/sales`
- `GET /api/v1/sales/{saleId}`
- `POST /api/v1/cash/payments` con `saleId` para cobrar una venta.
- `POST /api/v1/sessions/{sessionId}/finish` devuelve la cuenta de tiempo.

Una venta creada sin pago queda registrada y pendiente de cobro. El pago se registra contra el turno de caja abierto.

## Reglas

- La venta puede existir sin mesa, sin sesión y sin cliente.
- La venta debe tener al menos una línea.
- La cantidad debe ser mayor que cero.
- El producto debe existir, estar activo y pertenecer a la sucursal.
- Si el producto no es servicio, el stock debe alcanzar.
- El mismo producto se agrupa en una sola línea por venta.
- La línea guarda `product_name`, `unit_price` y `quantity`; no cambia si el producto cambia después.
- `sale_items.subtotal = quantity * unit_price`.
- `sales.total_amount` es la suma de subtotales y no cambia.
- Cada línea genera un movimiento de inventario tipo `sale`.
- Anular una venta cambia su estado a `voided`, registra motivo y devuelve el stock con movimientos tipo `return`.
- Una venta anulada no acepta pagos.
- Un pago debe indicar exactamente un `accountId` o un `saleId`.
- La cuenta de una sesión guarda `time_amount`, `discount_amount` y `total_amount = time_amount - discount_amount`.
- La cuenta nunca incluye productos.

## Criterios de aceptación

- Vender 2 Coca-Colas de 3.00 crea una venta de 6.00, descuenta 2 del stock y no modifica ninguna cuenta de mesa.
- Una sesión de 30 minutos a 15 Bs/h genera una cuenta de 7.50; vender una Coca-Cola de 3.00 no cambia esa cuenta.
- Vender 999 unidades con stock 10 devuelve 409.
- Anular la venta devuelve las 2 unidades al stock y deja la venta en `voided`.
- Cambiar el precio del producto después de la venta no altera el snapshot de la línea.
- Un pago con `accountId` y `saleId` a la vez devuelve 400.
- El cierre muestra tiempo 7.50 y ventas de productos 6.00 como conceptos separados.
- Una venta anulada no suma al reporte de ingresos.

## Pruebas

- Unitarias del servicio de ventas: línea vacía, cantidad inválida, producto inactivo y stock insuficiente.
- Integración: venta, stock, movimientos de inventario, pago y anulación.
- Concurrencia: dos ventas simultáneas no dejan stock negativo sin control.
- Handlers: 200, 201, 400, 403, 404 y 409.
- Regresión: el precio del producto cambia después de la venta y la línea conserva el snapshot.
- Regresión: finalizar una sesión no incorpora ventas de productos a la cuenta.

## Trazabilidad

- `docs/architecture.md` 5.4 y 5.7.
- `docs/billiards_modelo.dbml` ventas, detalle_ventas, productos y movimientos_inventario.
- `docs/decisiones/ADR-012-ventas-independientes.md`.
- `docs/IMPLEMENTATION_PLAN.md` Fase 4.
- `contracts/openapi.yaml` esquemas `Sale`, `SaleItem` y rutas `/sales`.
