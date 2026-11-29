# SPEC-LOCAL-CAT: Tarifas, mesas, categorías y productos

**Estado:** implementado.

## Contexto

El catálogo es local y pertenece a la única instalación. No hay sucursales. El administrador configura tarifas, mesas, categorías y productos; el cajero solo los consulta para operar.

## Objetivo

Permitir configurar todo lo necesario para abrir mesas y vender productos, sin depender de red.

## Alcance

- CRUD de tarifas.
- CRUD de mesas.
- CRUD de categorías.
- CRUD de productos.
- Baja lógica.
- Validaciones de precio, stock y relaciones.
- Pantallas de administración.

## Fuera de alcance

- Tipos de mesa separados de la tarifa.
- Variantes de producto.
- Impuestos.
- Compras y proveedores.
- Promociones.
- Sucursales.

## Modelo de datos

Tablas:

- `tarifas`
- `mesas`
- `categorias_producto`
- `productos`

Convenciones:

- Dinero en centavos enteros.
- `productos.stock` se reconcilia con `movimientos_inventario`.
- `es_servicio = true` no descuenta stock.
- Baja lógica con `activa` o `activo`.
- Nombres únicos validados en aplicación: tarifas, mesas, categorías.
- Sin índices explícitos.

## Módulos

```text
domain/catalog/entities/tarifa.dart
domain/catalog/entities/mesa.dart
domain/catalog/entities/categoria_producto.dart
domain/catalog/entities/producto.dart
domain/catalog/repositories/catalog_repository.dart
domain/catalog/rules/catalog_rules.dart

application/catalog/usecases/listar_tarifas.dart
application/catalog/usecases/crear_tarifa.dart
application/catalog/usecases/actualizar_tarifa.dart
application/catalog/usecases/listar_mesas.dart
application/catalog/usecases/crear_mesa.dart
application/catalog/usecases/actualizar_mesa.dart
application/catalog/usecases/listar_productos.dart
application/catalog/usecases/crear_producto.dart
application/catalog/usecases/actualizar_producto.dart

infrastructure/catalog/drift/catalog_dao.dart
infrastructure/catalog/repositories/catalog_repository_impl.dart

presentation/catalog/pages/admin_catalog_page.dart
presentation/catalog/widgets/rate_form.dart
presentation/catalog/widgets/table_form.dart
presentation/catalog/widgets/product_form.dart
presentation/catalog/providers/catalog_providers.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-CAT-01 | Tarifas con precio por hora en centavos |
| SPEC-LOCAL-CAT-02 | Mesas con tarifa y estado |
| SPEC-LOCAL-CAT-03 | Categorías y productos |
| SPEC-LOCAL-CAT-04 | Producto con stock y bandera de servicio |
| SPEC-LOCAL-CAT-05 | Baja lógica |
| SPEC-LOCAL-CAT-06 | Nombres únicos validados en aplicación |
| SPEC-LOCAL-CAT-07 | Precios mayores que cero |
| SPEC-LOCAL-CAT-08 | Stock no negativo |
| SPEC-LOCAL-CAT-09 | Cajero solo lectura |

## Reglas

- Una mesa debe referenciar una tarifa activa.
- Un producto debe referenciar una categoría existente.
- No se elimina físicamente un registro usado.
- Un producto inactivo no se vende.
- Un producto de servicio no valida stock.
- El precio del catálogo no altera ventas históricas.
- Los importes se editan en la UI como Bs y se guardan en centavos.
- No se agregan índices; la unicidad se valida antes de guardar.

## UI

- Pantalla de tarifas: nombre, precio por hora, activa.
- Pantalla de mesas: nombre, tarifa, estado, activa.
- Pantalla de productos: categoría, nombre, precio, stock, servicio, activo.
- Tabla con búsqueda y filtros.
- Formularios con validación inline.
- Acciones de administración ocultas para cajero.

## Criterios de aceptación

- Se crea una tarifa de 15 Bs/hora y se guarda como `1500`.
- Se crea una mesa asociada a una tarifa activa.
- Se crea un producto con precio, stock y categoría.
- No se guarda una mesa con tarifa inexistente.
- No se guarda un producto con precio cero.
- Un cajero recibe solo lectura.
- Un producto inactivo no aparece en la vitrina.
- Los cambios persisten al reiniciar.

## Pruebas

- Unitarias de reglas: precio, stock, servicio, nombres.
- Aplicación: crear, actualizar y desactivar.
- Integración Drift: relaciones y persistencia.
- Widget: formularios, errores y guard de rol.

## Dependencias

- F0.
- `SPEC-LOCAL-IAM` para roles y guards.

## Decisiones resueltas

- No se seedea catálogo: el administrador crea tarifas, mesas, categorías y productos.
- El stock negativo se bloquea en dominio para todos los productos inventariables.
- Un producto de servicio no valida stock.

## Definition of Done

- SPEC aprobado.
- Catálogo implementado.
- Persistencia y validaciones verdes.
- Sin colores hardcodeados ni SQL en widgets.
