# SPEC-LOCAL-REPORTS: Reportes y tickets

## Contexto

Al cerrar el día, el local necesita ver ventas, tiempo, productos, descuentos y métodos de pago, además de imprimir o exportar comprobantes. Todo debe funcionar sin internet.

## Objetivo

Entregar reportes diarios claros y tickets PDF/imprimibles usando los datos locales.

## Alcance

- Resumen del día.
- Ventas de productos.
- Tiempo facturado.
- Descuentos.
- Métodos de pago.
- Ticket de venta.
- Ticket de cierre de caja.
- Exportación/impresión PDF.
- Filtros por fecha y turno.

## Fuera de alcance

- Reportes multi-sucursal.
- Reportes históricos avanzados.
- Exportación a la nube.
- Facturación electrónica.
- Integración con impresoras de red.

## Modelo de datos

Lectura de:

- `cuentas`
- `ventas`
- `detalle_ventas`
- `pagos`
- `movimientos_caja`
- `descuentos_cuenta`
- `sesiones_juego`
- `turnos_caja`

No crea tablas nuevas en este MVP.

## Módulos

```text
domain/reports/entities/resumen_dia.dart
domain/reports/entities/ticket.dart
domain/reports/repositories/report_repository.dart

application/reports/usecases/obtener_resumen_dia.dart
application/reports/usecases/generar_ticket_venta.dart
application/reports/usecases/generar_ticket_cierre.dart

infrastructure/reports/drift/report_dao.dart
infrastructure/reports/pdf/ticket_pdf_builder.dart
infrastructure/reports/repositories/report_repository_impl.dart

presentation/reports/pages/reports_page.dart
presentation/reports/widgets/day_summary.dart
presentation/reports/widgets/payment_mix.dart
presentation/reports/providers/report_providers.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-REPORTS-01 | Resumen diario |
| SPEC-LOCAL-REPORTS-02 | Separar tiempo y productos |
| SPEC-LOCAL-REPORTS-03 | Mostrar descuentos |
| SPEC-LOCAL-REPORTS-04 | Mostrar métodos de pago |
| SPEC-LOCAL-REPORTS-05 | Ticket de venta |
| SPEC-LOCAL-REPORTS-06 | Ticket de cierre |
| SPEC-LOCAL-REPORTS-07 | Exportar/imprimir PDF |
| SPEC-LOCAL-REPORTS-08 | Usar `AppConfig` en tickets |
| SPEC-LOCAL-REPORTS-09 | Excluir anulados |
| SPEC-LOCAL-REPORTS-10 | Sin red |

## Reglas

- Un ticket incluye nombre del negocio, fecha, folio y detalle.
- Los importes se formatean desde centavos.
- Las ventas anuladas no suman.
- Las cuentas anuladas no suman.
- El cierre muestra esperado, contado y diferencia.
- El PDF se genera localmente.
- La impresión falla de forma controlada si no hay impresora.
- No se accede a Internet.

## UI

- Filtros de fecha y turno.
- KPIs del día.
- Gráfico o barras por hora.
- Métodos de pago.
- Productos más vendidos.
- Botón exportar/imprimir ticket.

## Criterios de aceptación

- El resumen coincide con la base.
- Los conceptos tiempo/productos están separados.
- Los descuentos aparecen.
- Un ticket de venta se genera en PDF.
- El cierre se imprime/exporta.
- Anulados no aparecen.
- Todo funciona sin conexión.

## Pruebas

- Unitarias de agregación y formato.
- Integración con datos de prueba.
- PDF snapshot o verificación de contenido.
- Widget: filtros y estados vacíos.
- Prueba de error sin impresora.

## Dependencias

- F0-F4.
- `pdf` y `printing`.

## Decisiones cerradas

- El folio usa el ID de venta/turno.
- El resumen y cierre se generan en A4; el ticket de venta en formato rollo de 80 mm.
- Se exporta PDF; CSV queda fuera de este alcance.
- La impresión usa el diálogo del sistema.

## Definition of Done

- SPEC aprobado.
- Reportes y tickets implementados.
- PDF generado localmente.
- Tests verdes.
- Sin red.
