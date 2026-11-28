# SPEC-LOCAL-SALES: Ventas de productos

## Contexto

Los productos se venden en el mostrador sin abrir ni modificar una mesa. La venta es una operación independiente con su propio comprobante, stock y pago.

## Objetivo

Registrar ventas directas, descontar stock y anular ventas completas sin afectar cuentas de mesa.

## Alcance

- Vitrina de productos.
- Comanda/carrito.
- Venta con una o más líneas.
- Snapshot de nombre y precio.
- Descuento de stock.
- Movimiento de inventario.
- Cobro de venta.
- Anulación completa con reposición.
- Historial básico de ventas.

## Fuera de alcance

- Asociar productos a sesiones o mesas.
- Editar líneas después de vender.
- Compras y proveedores.
- Descuentos en ventas.
- Facturación electrónica.

## Modelo de datos

- `ventas`
- `detalle_ventas`
- `productos`
- `movimientos_inventario`
- `pagos`

Invariantes:

- `ventas.monto_total = suma(detalle_ventas.subtotal)`.
- `detalle_ventas.subtotal = cantidad * precio_unitario`.
- `nombre_producto` y `precio_unitario` son snapshots.
- La venta no referencia `sesiones_juego` ni `cuentas`.
- Una venta anulada repone stock.
- El mismo producto se agrupa en una línea.

## Módulos

```text
domain/sales/entities/venta.dart
domain/sales/entities/detalle_venta.dart
domain/sales/repositories/sale_repository.dart
domain/sales/rules/sale_rules.dart
domain/inventory/entities/movimiento_inventario.dart

application/sales/usecases/crear_venta.dart
application/sales/usecases/anular_venta.dart
application/sales/usecases/listar_ventas.dart

infrastructure/sales/drift/sale_dao.dart
infrastructure/sales/repositories/sale_repository_impl.dart
infrastructure/inventory/drift/inventory_dao.dart

presentation/sales/pages/counter_page.dart
presentation/sales/widgets/product_shelf.dart
presentation/sales/widgets/sale_ticket.dart
presentation/sales/providers/sale_providers.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-SALES-01 | Venta independiente de mesa |
| SPEC-LOCAL-SALES-02 | Una o varias líneas por venta |
| SPEC-LOCAL-SALES-03 | Snapshot de nombre y precio |
| SPEC-LOCAL-SALES-04 | Descontar stock |
| SPEC-LOCAL-SALES-05 | Movimiento de inventario por línea |
| SPEC-LOCAL-SALES-06 | Cobro de venta |
| SPEC-LOCAL-SALES-07 | Anulación completa |
| SPEC-LOCAL-SALES-08 | Reposición de stock al anular |
| SPEC-LOCAL-SALES-09 | Rechazar stock insuficiente |
| SPEC-LOCAL-SALES-10 | Sin productos o servicios fuera de stock cuando aplique |

## Reglas

- No se vende un producto inactivo.
- Un producto de servicio no valida stock.
- El stock se descuenta al confirmar la venta, no al agregar a la comanda.
- Si el stock cambió, la venta se rechaza y se pide revisar.
- El total se calcula en centavos.
- La venta se cobra en el turno abierto.
- Una venta pagada no se edita.
- Anular una venta pagada requiere registrar la devolución de caja correspondiente.
- Los reportes excluyen ventas anuladas.

## UI

- Vitrina con categorías, búsqueda y stock.
- Comanda tipo ticket.
- Cantidades y eliminación de línea.
- Cobrar venta.
- Comprobante.
- Historial de ventas.

## Criterios de aceptación

- Vender 2 Coca-Colas de 3.00 genera 6.00.
- La cuenta de mesa no cambia.
- El stock baja en 2.
- Anular repone el stock.
- No se vende stock insuficiente.
- El comprobante muestra venta sin mesa.
- La venta pagada aparece en caja como origen Mostrador.

## Pruebas

- Dominio: cantidades, stock, agrupación y total.
- Aplicación: crear, cobrar y anular.
- Integración: venta + líneas + inventario + pago atómicos.
- Concurrencia local: dos ventas no dejan stock negativo.
- Widget: vitrina, comanda, cobro y comprobante.

## Dependencias

- F0, F1.
- `SPEC-LOCAL-CASH` para cobrar y anular.

## Decisiones abiertas

- Si se permite venta pendiente sin pago inmediato.
- Si se permite vender con stock negativo por configuración.
- Si se imprime ticket en F3 o se difiere a F5.

## Definition of Done

- SPEC aprobado.
- Venta y anulación implementadas.
- Stock e inventario consistentes.
- Tests verdes.
- Sin relación con mesas.
