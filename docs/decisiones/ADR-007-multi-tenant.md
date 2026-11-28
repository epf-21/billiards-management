# ADR-007: Un negocio por despliegue en el MVP

## Decisión

Cada instalación del MVP atiende un solo negocio con una o varias sucursales. No se agrega `organization_id` ni aislamiento multi-tenant en esta etapa.

El aislamiento se hace con `branch_id`:

- Cada usuario tiene acceso a una o varias sucursales.
- Cada operación del flujo principal lleva `branch_id`.
- El token incluye la sucursal activa.
- Las consultas y la autorización filtran por esa sucursal.

## Motivo

El primer cliente es una cadena pequeña. Agregar multi-tenant ahora multiplica el esquema, las consultas, las pruebas y el riesgo de fuga de datos. El esquema actual ya soporta varias sucursales bajo un negocio.

## Consecuencias

- No se implementa una tabla de organizaciones en el MVP.
- Vender a varios negocios en una sola instalación requiere una decisión posterior y una migración.
- Las pruebas deben cubrir aislamiento entre sucursales.
- La configuración de negocio sigue siendo por sucursal.
