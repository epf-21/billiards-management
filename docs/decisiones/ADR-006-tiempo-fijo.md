# ADR-006: Cobro de tiempo fijo por minutos jugados

## Decisión

El modo tiempo fijo cobra los minutos realmente jugados, igual que el modo tiempo libre. `contracted_minutes` define el límite esperado de la sesión, no un bloque prepago.

- Si el cliente se va antes, paga los minutos jugados.
- Si se pasa del tiempo contratado, sigue pagando por minuto hasta que el cajero finalice la sesión.
- El redondeo es a dos decimales al generar la cuenta.

## Motivo

El cobro del MVP se definió por hora y proporcional al tiempo real. El ejemplo aprobado es 15 Bs por hora y 30 minutos igual a 7.50 Bs. El tiempo fijo debe usar la misma regla para no crear dos cálculos distintos.

## Consecuencias

- El motor de pricing recibe minutos jugados para ambas modalidades.
- `contracted_minutes` se usa para mostrar el tiempo esperado y alertar el exceso.
- No se cobra un bloque completo si el cliente se retira antes.
- Una sesión de tiempo fijo puede terminar antes o después de lo contratado.
- El reporte debe mostrar minutos jugados, no minutos contratados.
