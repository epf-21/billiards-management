# ADR-009: Baja lógica con active en catálogo

## Decisión

Se agrega `active boolean NOT NULL DEFAULT true` a `rates`, `tables` y `products`.

- Los listados del POS y de administración filtran por `active = true` por defecto.
- Desactivar un registro no borra su historial.
- No se agrega borrado físico de tarifas, mesas o productos usados.

## Motivo

Las operaciones históricas referencian tarifas, mesas y productos. Borrarlos rompe las cuentas y los reportes. La baja lógica permite retirar un elemento de la operación sin perder trazabilidad.

## Consecuencias

- `docs/billiards_modelo.dbml` y las migraciones SQL deben mantenerse sincronizados.
- Los endpoints de actualización pueden cambiar `active`.
- Los reportes históricos siguen leyendo los registros aunque estén inactivos.
- No se agrega `active` a categorías, clientes ni proveedores en esta fase.
