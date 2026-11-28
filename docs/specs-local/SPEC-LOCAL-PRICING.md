# SPEC-LOCAL-PRICING: Tiempo y descuentos de cuenta

## Contexto

La cuenta de una mesa cobra solo tiempo. El cálculo debe ser determinista, con dinero en centavos y redondeo único. Los descuentos se eligen al finalizar, no antes.

## Objetivo

Calcular el tiempo jugado, generar la cuenta y aplicar descuentos de tarjeta o manuales de forma segura y auditable.

## Alcance

- Cálculo por minuto.
- Pausas sin cobro.
- Tramos por cambio de mesa.
- Redondeo único a dos decimales.
- Cuenta de tiempo.
- Descuento por tarjeta: una hora a la tarifa vigente.
- Descuento manual: monto ingresado por el cajero.
- Validación de descuento contra tiempo.
- Persistencia en `cuentas` y `descuentos_cuenta`.

## Fuera de alcance

- Descuentos automáticos.
- Promociones.
- Impuestos.
- Precios por franja horaria.
- Cobro de productos en la cuenta.

## Modelo de datos

- `sesiones_juego`
- `pausas_sesion`
- `cambios_mesa`
- `cuentas`
- `descuentos_cuenta`

Invariantes:

- `cuentas.monto_total = monto_tiempo - monto_descuento`.
- `monto_descuento = suma(descuentos_cuenta.monto)`.
- `monto_tiempo = suma de tramos`.
- `descuento <= monto_tiempo`.
- `tarjeta_hora`: `horas_descontadas = 1`, `precio_hora` snapshot.
- `entrada_manual`: `horas_descontadas` y `precio_hora` nulos.

## Módulos

```text
domain/sessions/rules/time_charge.dart
domain/cash/entities/cuenta.dart
domain/cash/entities/descuento_cuenta.dart
domain/cash/rules/discount_rules.dart

application/sessions/usecases/calcular_cuenta.dart
application/cash/usecases/aplicar_descuento_tarjeta.dart
application/cash/usecases/aplicar_descuento_manual.dart

infrastructure/cash/repositories/cash_repository_impl.dart
presentation/cash/widgets/finalize_account_dialog.dart
presentation/cash/widgets/discount_selector.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-PRICING-01 | Cobro proporcional por minuto |
| SPEC-LOCAL-PRICING-02 | Pausas no cobradas |
| SPEC-LOCAL-PRICING-03 | Cambio de mesa por tramos |
| SPEC-LOCAL-PRICING-04 | Redondeo único en centavos |
| SPEC-LOCAL-PRICING-05 | Cuenta con solo tiempo |
| SPEC-LOCAL-PRICING-06 | Descuento tarjeta de una hora |
| SPEC-LOCAL-PRICING-07 | Descuento manual con monto |
| SPEC-LOCAL-PRICING-08 | Descuento no supera tiempo |
| SPEC-LOCAL-PRICING-09 | Descuento se elige al finalizar |
| SPEC-LOCAL-PRICING-10 | Detalle visible en el cobro |

## Reglas de cálculo

Ejemplos de referencia:

- 30 min a 15 Bs/h = 7.50 Bs.
- 20 min a 15 Bs/h + 10 min a 20 Bs/h = 8.33 Bs.
- 30 min con 10 min de pausa = 5.00 Bs.
- 2 h a 15 Bs/h con tarjeta = 15.00 Bs.
- 2 h a 15 Bs/h con manual de 5 Bs = 25.00 Bs.

Reglas:

- Calcular en centavos para evitar coma flotante.
- Redondear una sola vez al total de tiempo.
- No redondear por tramo a moneda final; se conserva precisión hasta el total.
- El descuento de tarjeta se calcula con `precio_hora` de la sesión.
- Si el tiempo es menor a una hora, el descuento tarjeta se limita al tiempo disponible.
- No se permite un descuento que deje total negativo.
- Un descuento manual de cero es inválido.
- No se aplican descuentos a ventas de productos.
- Los descuentos se persisten al confirmar el cobro; cancelar no deja cambios.

## UI

El descuento no tiene un botón separado en el panel de mesa. Se elige dentro del diálogo **Finalizar cuenta**:

- Tiempo.
- Descuento.
- Total.
- Selector: sin descuento, tarjeta o manual.
- Detalle del descuento aplicado.
- Líneas de pago.
- Total final.

## Criterios de aceptación

- La cuenta de tiempo coincide con los ejemplos.
- La cuenta no incluye productos.
- El descuento tarjeta usa la tarifa de la sesión.
- El descuento manual se puede ingresar y ver inmediatamente.
- El total baja al aplicar el descuento.
- Un descuento mayor al tiempo se rechaza.
- Cancelar el cobro no crea registros.
- Confirmar crea cuenta, descuento y pagos en una transacción.

## Pruebas

- Unitarias de pricing con minutos, pausas y tramos.
- Unitarias de descuentos: tarjeta, manual, límites y cero.
- Integración: cuenta + descuentos + pagos atómicos.
- Regresión: una venta de producto no altera la cuenta.
- Widget: diálogo de finalización y recálculo del total.

## Dependencias

- F0, F1.
- `SPEC-LOCAL-SESSION`.
- `SPEC-LOCAL-CASH` para confirmar pagos.

## Decisiones abiertas

- Si se permite más de un descuento manual por cuenta.
- Si el descuento tarjeta requiere autorización de administrador.
- Cómo se identifica la tarjeta física usada.

## Definition of Done

- SPEC aprobado.
- Pricing y descuentos implementados.
- Transacción y tests verdes.
- Sin botón separado de descuento.
