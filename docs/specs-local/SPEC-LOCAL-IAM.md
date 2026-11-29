# SPEC-LOCAL-IAM: Usuarios locales, login y roles

**Estado:** implementado.

## Contexto

La app funciona en un solo dispositivo y no tiene backend. La autenticación es local: usuario, contraseña/PIN y rol. No hay tokens, refresh, JWT ni recuperación por correo.

## Objetivo

Permitir que un administrador gestione usuarios y que cada persona inicie sesión localmente con permisos coherentes.

## Alcance

- Bootstrap del administrador.
- Login y logout local.
- Hash de contraseña/PIN.
- Roles `administrador` y `cajero`.
- CRUD de usuarios para administrador.
- Cambio de contraseña del propio usuario.
- Guards de UI y reglas de autorización.

## Fuera de alcance

- Usuarios remotos.
- Tokens o sesiones de red.
- Permisos granulares por acción.
- Recuperación por email.
- Autenticación biométrica.
- Multiusuario simultáneo en varias cajas.

## Modelo de datos

Tabla `usuarios`:

- `id`
- `nombre`
- `usuario`
- `hash_acceso`
- `rol`
- `activo`
- `creado_en`
- `actualizado_en`

El hash se almacena con sal e iteraciones incluidas en el string, por ejemplo:

```text
pbkdf2$120000$<salt-base64>$<hash-base64>
```

No se agregan columnas de red ni tokens.

## Módulos

```text
domain/auth/entities/usuario.dart
domain/auth/repositories/auth_repository.dart
domain/auth/rules/password_policy.dart

application/auth/usecases/login.dart
application/auth/usecases/logout.dart
application/auth/usecases/crear_usuario.dart
application/auth/usecases/actualizar_usuario.dart
application/auth/usecases/cambiar_password.dart

infrastructure/auth/repositories/auth_repository_impl.dart
infrastructure/auth/drift/usuario_dao.dart
infrastructure/auth/security/password_hasher.dart

presentation/auth/pages/login_page.dart
presentation/auth/providers/auth_providers.dart
presentation/auth/widgets/login_form.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-IAM-01 | Crear un administrador inicial en el primer arranque |
| SPEC-LOCAL-IAM-02 | Login local con usuario y contraseña/PIN |
| SPEC-LOCAL-IAM-03 | Logout local y limpieza del estado de sesión |
| SPEC-LOCAL-IAM-04 | Hash con sal e iteraciones; nunca texto plano |
| SPEC-LOCAL-IAM-05 | Roles administrador y cajero |
| SPEC-LOCAL-IAM-06 | CRUD de usuarios solo para administrador |
| SPEC-LOCAL-IAM-07 | Usuario único validado en aplicación |
| SPEC-LOCAL-IAM-08 | Usuario inactivo no puede iniciar sesión |
| SPEC-LOCAL-IAM-09 | Cambio de contraseña del propio usuario |
| SPEC-LOCAL-IAM-10 | Guards de UI por rol |

## Reglas

- El usuario se compara sin distinguir mayúsculas/minúsculas; se guarda normalizado.
- La contraseña/PIN no se registra en logs.
- Un login inválido no revela si el usuario existe.
- El administrador no puede desactivar su propio último acceso.
- Un cajero no puede abrir pantallas de administración.
- La sesión local vive en memoria; al reiniciar se vuelve a pedir login.
- No hay “recordarme” ni tokens persistentes.
- El hash se verifica con comparación constante.

## UI

- Login sin selector de sucursal.
- Campos: usuario, contraseña/PIN.
- Mensaje de error genérico.
- Estado de carga y bloqueo de doble submit.
- Al entrar, el shell muestra el usuario y su rol.
- Administración de usuarios en una pantalla con tabla, alta, edición y activación.

## Criterios de aceptación

- El primer arranque ofrece un administrador inicial.
- Login correcto abre el shell.
- Login incorrecto no avanza y no revela detalles.
- Usuario inactivo no entra.
- Cajero no ve acciones de administración.
- Administrador crea, edita y desactiva usuarios.
- La contraseña se guarda hasheada.
- Al reiniciar la app se exige login.

## Pruebas

- Unitarias de hash y verificación.
- Dominio: usuario único, inactivo, rol.
- Aplicación: login válido, inválido, inactivo, logout.
- Integración Drift: crear/editar usuario y verificar hash.
- Widget: login, error y guard de rol.

## Dependencias

- F0.
- `SPEC-LOCAL-CAT` para las pantallas administrativas posteriores.

## Decisiones resueltas

- Credenciales iniciales: `admin` / `admin123`. Deben cambiarse en producción.
- Longitud mínima de contraseña: 6 caracteres.
- No se exige cambio de contraseña en el primer login para el MVP.

## Definition of Done

- SPEC aprobado.
- Login, usuarios y roles implementados.
- Hash verificado y sin texto plano.
- Tests y guards verdes.
- Documentación de credenciales inicial actualizada.
