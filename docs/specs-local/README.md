# SPECs del MVP local/offline

Este directorio define la implementación de la app Flutter local-first descrita en [`docs/mvp.md`](../mvp.md).

Regla principal: **no se implementa una fase sin su SPEC aprobado**. Cada SPEC debe incluir alcance, fuera de alcance, reglas, modelo de datos, flujo de UI, criterios de aceptación, pruebas y decisiones abiertas.

## Orden de implementación

| Fase | SPEC | Alcance | Estado |
|---|---|---|---|
| F0 | `SPEC-LOCAL-000.md` | Fundaciones, Flutter, tema, Drift y base v1 | Completado · Windows pendiente de build |
| F1 | `SPEC-LOCAL-IAM.md` | Usuarios locales, login y roles | Completado |
| F1 | `SPEC-LOCAL-CAT.md` | Tarifas, mesas, categorías y productos | Completado |
| F2 | `SPEC-LOCAL-SESSION.md` | Sesiones, pausas y cambios de mesa | Completado |
| F2 | `SPEC-LOCAL-PRICING.md` | Tiempo, tramos y descuentos de cuenta | Completado |
| F3 | `SPEC-LOCAL-SALES.md` | Ventas de productos, stock y anulación | Completado |
| F4 | `SPEC-LOCAL-CASH.md` | Turnos, pagos, movimientos y cierre | Completado |
| F5 | `SPEC-LOCAL-HISTORY.md` | Historial de ventas y mesas por rol | Completado |
| F5 | `SPEC-LOCAL-REPORTS.md` | Resumen diario, tickets y PDF | Completado |
| F6 | `SPEC-LOCAL-POS.md` | UI, navegación, responsive y atajos | Aprobado |
| F7 | `SPEC-LOCAL-RELEASE.md` | Pruebas, backup, builds y release | Aprobado |

El detalle de fases, dependencias y gates está en [`PHASES.md`](PHASES.md).

## Reglas de modularidad

- Primero las capas: `domain/`, `application/`, `infrastructure/`, `presentation/`.
- Dentro de cada capa, las features: `auth`, `catalog`, `tables`, `sessions`, `sales`, `cash`, `reports`, `settings`.
- Una entidad por archivo.
- Un caso de uso por archivo.
- Un repositorio abstracto por feature.
- Una implementación de repositorio por feature.
- Un DAO Drift por grupo de tablas.
- Un widget compartido por archivo en `presentation/shared/widgets/`.
- Colores únicamente en `core/theme/app_colors.dart`.
- Tipografía únicamente en `core/theme/app_typography.dart`.
- Espaciado únicamente en `core/theme/app_spacing.dart`.
- Radios únicamente en `core/theme/app_radius.dart`.
- `app_theme.dart` compone; no inventa tokens.
- La UI no ejecuta SQL ni conoce Drift.
- Las transacciones viven en aplicación/infraestructura, no en widgets.
- Nada de red en runtime: fuentes, assets y assets de ticket empaquetados.

## Reglas del MVP

- Un solo local por instalación.
- Un solo dispositivo por instalación.
- Sin backend, API, JWT, PostgreSQL, Docker ni sincronización.
- Dinero en enteros, en centavos.
- Fechas UTC; visualización en `America/La_Paz`.
- IDs enteros autoincrementales.
- Sin índices explícitos; unicidad y reglas críticas se validan en aplicación.
- La cuenta de mesa cobra solo tiempo.
- Las ventas de productos son independientes de mesas.
- Los descuentos de cuenta se eligen al finalizar.
- El efectivo esperado se calcula desde `movimientos_caja`.

## Flujo de aprobación

1. Se revisa el SPEC.
2. Se cierran sus decisiones abiertas.
3. Se marca como `Aprobado`.
4. Se implementa la fase.
5. Se demuestra contra los criterios de aceptación.
6. Se actualiza el estado en este README y en `docs/mvp.md`.

## Fuentes de verdad

- [`docs/mvp.md`](../mvp.md)
- [`docs/billiards_modelo-client.dbml`](../billiards_modelo-client.dbml)
- [`docs/pos-ui.html`](../pos-ui.html)
- [`docs/decisiones/`](../decisiones/)
