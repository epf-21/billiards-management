# SPEC-PRICING: Cobro por tiempo

## Contexto

El cobro por tiempo debe ser justo, explicable y consistente entre tiempo libre y tiempo fijo. El precio se define por hora y se cobra proporcional a los minutos jugados.

## Alcance

- Calcular minutos jugados descontando pausas.
- Calcular el monto de cada tramo con su precio por hora.
- Sumar tramos sin redondear y redondear una sola vez.
- Guardar la tarifa aplicada en la sesión y en cada cambio de mesa.
- Devolver importes con dos decimales.

## Fuera de alcance

- Descuentos.
- Promociones.
- Impuestos.
- Tarifas por horario.
- Mínimos o bloques prepagos.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-PRICING-01 | Cobro proporcional por minuto y dos decimales |
| SPEC-PRICING-02 | Sin fracciones de 15/30 ni redondeo a unidad |
| SPEC-PRICING-03 | Tiempo fijo cobra minutos jugados |
| SPEC-PRICING-04 | Snapshots de tarifa por sesión y tramo |
| SPEC-PRICING-05 | Redondeo una sola vez al total |

## Fórmula

```text
monto_tramo = minutos_jugados x precio_hora / 60
monto_total = redondear_2_decimales(suma de montos de tramos)
```

Los minutos jugados no incluyen pausas.

## Ejemplos

- 30 minutos a 15 Bs por hora = 7.50 Bs.
- 20 minutos a 15 Bs y 10 minutos a 20 Bs = 5.00 + 3.333... = 8.33 Bs.
- 30 minutos con 10 minutos de pausa a 15 Bs por hora = 5.00 Bs.
- Tiempo fijo de 60 minutos que termina a los 45 minutos cobra 45 minutos.

## Reglas

- El cálculo se hace en el servidor.
- El cliente solo muestra el tiempo, no decide el monto.
- La tarifa se captura al iniciar la sesión.
- Al cambiar de mesa se conserva el precio de la mesa origen para ese tramo.
- La cuenta guarda el monto calculado para no cambiar con tarifas futuras.
- No se usa `float64` en dominio ni en base de datos.

## Criterios de aceptación

- Los cuatro ejemplos anteriores se cumplen.
- Cambiar la tarifa después de finalizar no altera la cuenta.
- Una sesión sin minutos jugados genera 0.00.
- Los importes se guardan como `NUMERIC(12,2)`.

## Pruebas

- Unitarias de tramo exacto, pausa, pausa abierta y redondeo único.
- Pruebas de integración de sesión completa.
- Prueba de regresión de tarifa modificada después del cierre.

## Trazabilidad

- `docs/decisiones/ADR-001-dinero-y-cobro.md`.
- `docs/decisiones/ADR-006-tiempo-fijo.md`.
- `docs/architecture.md` 5.3 y 10.2.
