# ADR-008: La tarifa clasifica la mesa en el MVP

## Decisión

Cada mesa se asocia directamente a una tarifa. No se agrega una tabla `table_types` en el MVP.

## Motivo

El precio ya está en `rates` y la operación diaria solo necesita saber cuánto cobra cada mesa. Agregar tipos de mesa ahora duplica la clasificación y obliga a decidir si la tarifa vive en el tipo o en la mesa.

## Consecuencias

- El administrador crea tarifas y asigna una a cada mesa.
- No hay endpoint de tipos de mesa.
- Si más adelante se necesita una clasificación comercial, se agrega con una migración y un SPEC propio.
- El DBML y el SQL no cambian por esta decisión.
