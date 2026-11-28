# SPEC-ORG: Sucursales y configuración

## Contexto

El negocio opera una o varias sucursales. Cada operación debe quedar asociada a una sucursal y cada usuario debe acceder solo a las sucursales asignadas.

## Alcance

- Listar sucursales del usuario autenticado.
- Seleccionar la sucursal activa.
- Crear y actualizar sucursales para administradores.
- Configuración básica por sucursal: nombre comercial, moneda y horarios.
- Asignar usuarios a sucursales.

## Fuera de alcance

- Multi-tenant con tabla de organizaciones.
- Transferencias entre sucursales.
- Reportes consolidados.
- Zona horaria por sucursal en el MVP.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-ORG-01 | Toda operación se asocia a una sucursal |
| SPEC-ORG-02 | Configuración por sucursal: moneda, horarios y ticket |
| SPEC-ORG-03 | Usuarios asignados a una o varias sucursales |
| SPEC-ORG-05 | Sucursal inactiva conserva historial |

## Contrato

- `GET /api/v1/me/branches`
- `GET /api/v1/branches`
- `POST /api/v1/branches`
- `PATCH /api/v1/branches/{branchId}`
- `PUT /api/v1/users/{userId}/branches`

## Reglas

- Un usuario solo ve sucursales donde está asignado.
- Un usuario sin acceso a una sucursal recibe 403.
- La sucursal activa viaja en el access token.
- El nombre de sucursal es único.
- Una sucursal inactiva no se borra.
- El MVP usa un negocio por despliegue y aislamiento por `branch_id`.

## Criterios de aceptación

- El login devuelve las sucursales del usuario.
- `GET /me/branches` no devuelve sucursales ajenas.
- `POST /auth/select-branch` acepta solo sucursales asignadas.
- El administrador crea una sucursal y la asigna a un usuario.
- Una sucursal inactiva conserva sus datos.
- Un usuario sin `branches.manage` no puede crear ni editar sucursales.

## Pruebas

- Unitarias de reglas de acceso a sucursal.
- Integración de listado y asignación de sucursales.
- Handler de selección de sucursal con 200 y 403.
- Prueba de aislamiento entre sucursales.

## Decisiones pendientes

- D-07 resuelta: un negocio por despliegue.
- D-13 pendiente: zona horaria y moneda por sucursal en fases posteriores.
- D-10 no aplica a esta fase.

## Trazabilidad

- `docs/architecture.md` 5.1, 10.1, 21.
- `docs/billiards_modelo.dbml` sucursales, configuración, usuarios_sucursales.
- `docs/decisiones/ADR-007-multi-tenant.md`.
