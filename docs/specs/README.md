# SPECs del proyecto

Este directorio contiene las especificaciones que se implementan por fase.

Regla: ningún código de negocio se escribe sin un SPEC aprobado. El plan completo está en `docs/IMPLEMENTATION_PLAN.md`.

## Orden de SPECs

| SPEC | Módulo | Fase | Estado |
|---|---|---|---|
| `SPEC-000-foundations.md` | Fundaciones y esqueleto | F0 | Completado |
| `SPEC-IAM.md` | Identidad, usuarios y autorización | F1 | Completado |
| `SPEC-ORG.md` | Sucursales y configuración | F1 | Completado |
| `SPEC-CAT.md` | Tarifas, mesas y productos | F2 | Completado |
| `SPEC-SESSION.md` | Sesiones | F3 | Completado |
| `SPEC-PRICING.md` | Cobro por tiempo | F3 | Completado |
| `SPEC-SALES.md` | Ventas de productos y cuenta | F4 | Completado |
| `SPEC-CASH.md` | Caja, pagos y cierre | F5 | Completado |
| `SPEC-POS.md` | POS Flutter | F6 | Pendiente |
| `SPEC-NFR.md` | Requisitos no funcionales | F0, F7 | Pendiente |

## Plantilla

Cada SPEC debe incluir:

- Contexto.
- Alcance.
- Fuera de alcance.
- Requisitos con ID `SPEC-*`.
- Reglas de negocio.
- Contrato de API cuando aplique.
- Modelo de datos afectado.
- Criterios de aceptación.
- Casos de error.
- Plan de pruebas.
- Decisiones pendientes.
- Trazabilidad a documentos fuente.

## Reglas de cambio

- Los IDs `SPEC-*` son etiquetas de trazabilidad de requisitos que ya existen en `docs/architecture.md`, `docs/estructure.md`, `docs/billiards_modelo.dbml`, `contracts/openapi.yaml` o los ADR.
- Si un requisito no está documentado, no se implementa. Se registra como decisión pendiente.
- Si cambia el esquema, se actualizan `docs/billiards_modelo.dbml` y las migraciones SQL en el mismo cambio.
- No se agregan índices sin una decisión explícita.
- Cada fase termina con una demostración y con `docs/IMPLEMENTATION_PLAN.md` actualizado.
