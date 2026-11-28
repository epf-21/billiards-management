# SPEC-CAT: Tarifas, mesas y productos

## Contexto

El administrador necesita configurar la operación del salón: cuánto cobra cada mesa por hora, qué mesas existen y qué productos se pueden vender. Todo el catálogo pertenece a una sucursal.

## Alcance

- CRUD de tarifas por sucursal.
- CRUD de mesas con tarifa y estado.
- CRUD de categorías y productos.
- Baja lógica con `active`.
- Validación de nombres únicos por sucursal.
- Validación de que la tarifa pertenece a la sucursal activa.
- Snapshot de precio en la venta, no en el catálogo.

## Fuera de alcance

- Tipos de mesa.
- Inventario completo, compras y proveedores.
- Variantes de producto.
- Impuestos.
- Borrado físico de registros usados.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-CAT-01 | Tarifas por sucursal con precio por hora |
| SPEC-CAT-02 | Mesas con nombre, tarifa y estado |
| SPEC-CAT-03 | Categorías y productos con precio y stock |
| SPEC-CAT-04 | Snapshots de precios y tarifas |
| SPEC-CAT-05 | El administrador configura sin ayuda del desarrollador |
| SPEC-CAT-06 | La tarifa clasifica la mesa en el MVP |

## Contrato

- `GET /api/v1/rates`
- `POST /api/v1/rates`
- `PATCH /api/v1/rates/{rateId}`
- `GET /api/v1/tables`
- `POST /api/v1/tables`
- `GET /api/v1/tables/{tableId}`
- `PATCH /api/v1/tables/{tableId}`
- `PATCH /api/v1/tables/{tableId}/status`
- `GET /api/v1/product-categories`
- `POST /api/v1/product-categories`
- `GET /api/v1/products`
- `POST /api/v1/products`
- `PATCH /api/v1/products/{productId}`

## Reglas

- `rates.name` es único por sucursal.
- `tables.name` es único por sucursal.
- `products.name` no es único por sucursal, pero se recomienda no duplicarlo.
- Una mesa solo puede usar una tarifa activa de su sucursal.
- Un producto solo puede usar una categoría existente.
- El precio de una tarifa y de un producto debe ser mayor que cero.
- El stock no puede ser negativo.
- Desactivar un registro no lo borra.
- Los listados devuelven solo registros activos.
- El cajero puede ver mesas y productos, pero no administrar el catálogo.

## Criterios de aceptación

- El administrador crea una tarifa de 15.00 por hora.
- El administrador crea una mesa asociada a esa tarifa.
- El administrador crea una categoría y un producto con precio.
- El cajero recibe 403 al crear o editar tarifas, mesas o productos.
- Un administrador de otra sucursal no ve ni edita estos datos.
- No se puede crear una mesa con una tarifa de otra sucursal.
- Un producto o tarifa inactivo no aparece en los listados.
- Los importes se devuelven con dos decimales y sin `float64` en el dominio.

## Pruebas

- Unitarias de tarifas: creación válida, precio inválido y actualización.
- Unitarias de mesas: tarifa de la sucursal, estado válido y actualización.
- Unitarias de productos: categoría existente, precio válido y baja lógica.
- Integración de listados y unicidad por sucursal.
- Handlers de permisos 200, 201, 400, 403, 404 y 409.

## Decisiones resueltas

- D-03: la tarifa clasifica la mesa. No hay `table_types`.
- D-06: baja lógica con `active` en tarifas, mesas y productos.

## Trazabilidad

- `docs/architecture.md` 5.2, 5.3, 5.4.
- `docs/billiards_modelo.dbml` tarifas, mesas, categorías y productos.
- `docs/decisiones/ADR-008-tipos-de-mesa.md`.
- `docs/decisiones/ADR-009-baja-logica.md`.
