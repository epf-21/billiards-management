# SPEC-IAM: Identidad, acceso y autorización

## Contexto

El sistema necesita autenticar usuarios, emitir tokens, revocar sesiones y limitar operaciones por rol, permisos y sucursal. La base ya tiene `users`, `roles`, `permissions`, `role_permissions`, `refresh_tokens` y `audit_logs`.

## Alcance

- Login con usuario y contraseña.
- Access token JWT y refresh token rotativo.
- Logout y revocación del refresh token.
- Lista de sucursales del usuario.
- Selección de sucursal activa.
- Middleware de autenticación y permisos.
- Reglas de cuentas compartidas.
- Administración mínima de usuarios: listar, crear, actualizar y asignar sucursales.

## Fuera de alcance

- Recuperación de contraseña.
- Proveedores de identidad externos.
- Permisos por recurso individual.
- Auditoría de cada lectura.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-IAM-01 | Login con usuario y contraseña |
| SPEC-IAM-02 | Access token JWT de 15 minutos y refresh token rotativo de 7 días |
| SPEC-IAM-03 | Roles admin, manager y cashier |
| SPEC-IAM-04 | Permisos cargados desde `permissions` y `role_permissions` |
| SPEC-IAM-05 | Autorización en backend por permiso y sucursal |
| SPEC-IAM-06 | Cuenta compartida debe ser cajero y no tener permisos sensibles |
| SPEC-IAM-07 | Logout revoca el refresh token |

## Contrato

- `POST /api/v1/auth/login`
- `POST /api/v1/auth/refresh`
- `POST /api/v1/auth/logout`
- `POST /api/v1/auth/select-branch`
- `GET /api/v1/me/branches`
- `GET /api/v1/users`
- `POST /api/v1/users`
- `PATCH /api/v1/users/{userId}`
- `PUT /api/v1/users/{userId}/branches`

## Reglas

- La contraseña se guarda con bcrypt.
- El access token incluye `sub`, `role`, `branchId`, permisos, `iat`, `exp` y `jti`.
- El refresh token se guarda como hash SHA-256 en `refresh_tokens`.
- Un refresh token usado se revoca antes de emitir uno nuevo.
- Un usuario inactivo no puede iniciar sesión ni refrescar.
- Una sucursal no asignada al usuario devuelve 403.
- Los endpoints administrativos exigen `users.manage` o `branches.manage`.

## Criterios de aceptación

- `admin` inicia sesión con la contraseña del seed de desarrollo.
- El login devuelve access token, refresh token, usuario, sucursales y sucursal activa.
- `GET /me/branches` devuelve solo las sucursales asignadas.
- `POST /auth/select-branch` devuelve un access token con la sucursal elegida.
- `POST /auth/refresh` rota el refresh token y revoca el anterior.
- Un refresh revocado devuelve 401.
- Un usuario sin permiso recibe 403.
- Una contraseña incorrecta devuelve 401.
- Un usuario inactivo devuelve 403.

## Pruebas

- Unitarias de hash y comparación de contraseña.
- Unitarias de emisión y parseo de JWT.
- Unitarias del servicio de login, refresh, logout, selección de sucursal y listado de sucursales.
- Integración de repositorios contra PostgreSQL.
- Handlers con cuerpos inválidos, credenciales inválidas y tokens inválidos.

## Decisiones pendientes

- D-01 resuelta: JWT con refresh rotativo.
- Política de recuperación de contraseña: fuera del MVP.

## Trazabilidad

- `docs/architecture.md` 12.1, 12.2, 13.
- `docs/estructure.md` 3 y 4.
- `docs/billiards_modelo.dbml` usuarios, roles, permisos, tokens, auditoría.
- `docs/decisiones/ADR-004-autenticacion.md`.
