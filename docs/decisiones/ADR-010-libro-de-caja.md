# ADR-010: cash_movements como libro único de efectivo

## Decisión

Todo movimiento que afecta el efectivo del cajón se registra en `cash_movements`.

- Un pago en efectivo crea un pago en `payments` y un movimiento `income` en `cash_movements`, tanto para cuentas de mesa como para ventas de productos.
- QR y transferencia solo se registran en `payments` y no afectan el efectivo esperado.
- Retiros, gastos y devoluciones se registran como movimientos de caja.
- El efectivo esperado se calcula desde `cash_movements`, no desde `payments`.

## Motivo

Si el cierre suma pagos y movimientos por separado, el efectivo se cuenta dos veces o se desincroniza. Un solo libro de efectivo hace que el cierre sea explicable y auditable.

## Consecuencias

- Los reportes por método de pago usan `payments`.
- El cierre de caja usa `cash_movements`.
- Un pago en efectivo debe crear ambos registros dentro de la misma transacción.
- Las recargas, abonos y otros ingresos futuros deben escribir en el mismo libro.
- Un pago de venta de productos sigue exactamente la misma regla de efectivo que un pago de cuenta de mesa.
