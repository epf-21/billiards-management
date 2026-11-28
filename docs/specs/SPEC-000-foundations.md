# SPEC-000: Fundaciones y esqueleto ejecutable

## Contexto

El repositorio tiene documentación, migraciones y seed, pero no tiene backend ejecutable. La Fase 0 del plan crea la base mínima para desarrollar sin romper el esquema existente.

## Alcance

- Backend Go con punto de entrada en `apps/api/cmd/server`.
- Configuración por variables de entorno.
- Conexión a PostgreSQL con `pgx`.
- Logger estructurado.
- Endpoint `GET /health` con verificación de base.
- Middleware de request ID y recuperación de panics.
- Respuesta de error uniforme.
- Prueba de humo y CI mínima.

## Fuera de alcance

- Autenticación.
- CRUD de usuarios, sucursales, tarifas, mesas, productos, sesiones, ventas o caja.
- Migraciones nuevas.
- Cambios al modelo de datos.

## Requisitos

| ID | Requisito | Fuente |
|---|---|---|
| SPEC-F0-01 | El backend debe arrancar con `make api-run` | `docs/IMPLEMENTATION_PLAN.md` F0-T3 |
| SPEC-F0-02 | La configuración debe venir de variables de entorno | `docs/IMPLEMENTATION_PLAN.md` F0-T3 |
| SPEC-F0-03 | El backend debe conectarse a PostgreSQL y fallar si no puede | `docs/IMPLEMENTATION_PLAN.md` F0-T4 |
| SPEC-F0-04 | `GET /health` debe verificar la base | `docs/IMPLEMENTATION_PLAN.md` F0-T4 |
| SPEC-F0-05 | Debe haber request ID en cada petición | `docs/IMPLEMENTATION_PLAN.md` F0-T5 |
| SPEC-F0-06 | Un panic no debe tumbar el servidor | `docs/IMPLEMENTATION_PLAN.md` F0-T5 |
| SPEC-F0-07 | Los errores deben tener formato JSON uniforme | `docs/IMPLEMENTATION_PLAN.md` F0-T5 |
| SPEC-F0-08 | Debe existir una prueba de humo del health check | `docs/IMPLEMENTATION_PLAN.md` F0-T7 |
| SPEC-F0-09 | Debe existir CI para build, lint, tests y migraciones | `docs/IMPLEMENTATION_PLAN.md` F0-T8 |
| SPEC-F0-10 | El seed y las migraciones deben seguir funcionando | `docs/IMPLEMENTATION_PLAN.md` F0-T9 |

## Reglas

- El servidor usa solo la biblioteca estándar y `pgx`.
- El health check responde 200 si la base responde y 503 si no.
- El apagado es ordenado y espera las peticiones en curso.
- No se agregan reglas de negocio en esta fase.

## Criterios de aceptación

- `make api-run` inicia el servidor en `:8080` o en el puerto configurado.
- `GET /health` responde 200 con `{"status":"ok"}` cuando PostgreSQL está disponible.
- `GET /health` responde 503 cuando la base no responde.
- `make api-test` ejecuta la prueba de humo.
- `make api-build` compila `apps/api/bin/server`.
- `make db-reset` deja la base en la última versión de goose y con el seed cargado.
- Un panic en un handler devuelve 500 y el servidor sigue vivo.

## Plan de pruebas

- Test unitario de configuración con valores por defecto.
- Test unitario del health handler con un pinger falso.
- Test unitario del middleware de recuperación.
- Smoke test del servidor real contra PostgreSQL.
- Verificación manual de migraciones y seed.

## Decisiones pendientes

- D-01 autenticación: no bloquea F0.
- D-07 multi-tenant: no bloquea F0.
- Plataforma del POS: no bloquea F0.

## Trazabilidad

- `docs/IMPLEMENTATION_PLAN.md` Fase 0.
- `docs/architecture.md` 6.1 y 18.
- `docs/estructure.md` 3 y 6.
