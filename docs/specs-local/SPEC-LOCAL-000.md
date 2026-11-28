# SPEC-LOCAL-000: Fundaciones offline

**Estado:** implementado en Linux y Android release; build Windows pendiente de verificación.

## Contexto

El MVP local reemplaza al backend Go/PostgreSQL por una app Flutter que persiste en SQLite mediante Drift. Esta fase no implementa el negocio; prepara una base modular, testeable y ejecutable en Linux, Windows y Android.

## Objetivo

Dejar `apps/pos` como una app Flutter limpia, con tema, configuración, base de datos v1, navegación, providers base, pruebas y CI.

## Alcance

- Targets Linux, Windows y Android.
- Dependencias base de Flutter.
- `AppConfig` local.
- Tema modular con archivos separados de tokens.
- Fuentes TTF empaquetadas.
- Drift y esquema v1 con las 16 tablas del cliente.
- PRAGMAs de SQLite.
- `ProviderScope`, router y shell inicial.
- Apertura de base local controlada al iniciar, sin pantalla de sistema.
- Tests y CI.

## Fuera de alcance

- Login real.
- CRUD de usuarios.
- CRUD de catálogo.
- Sesiones, ventas, pagos o reportes.
- Impresión.
- Backup automático.
- Sincronización.
- Backend, API, JWT, PostgreSQL, Docker o Go.

## Dependencias de Flutter

Runtime:

- `flutter_riverpod`
- `go_router`
- `drift`
- `sqlite3_flutter_libs`
- `path_provider`
- `path`
- `intl`
- `timezone`
- `logger`

Desarrollo:

- `drift_dev`
- `build_runner`
- `flutter_lints`

Las versiones se resuelven con `flutter pub add` / `flutter pub get`; no se fijan a mano sin verificar compatibilidad.

## Estructura modular

```text
apps/pos/lib/
├── app.dart
├── main.dart
├── core/
│   ├── clock/clock.dart
│   ├── config/app_config.dart
│   ├── errors/app_error.dart
│   ├── money/money.dart
│   ├── routing/app_router.dart
│   └── theme/
│       ├── app_colors.dart
│       ├── app_typography.dart
│       ├── app_spacing.dart
│       ├── app_radius.dart
│       └── app_theme.dart
├── domain/
├── application/
├── infrastructure/
│   └── database/
│       ├── app_database.dart
│       └── tables/
└── presentation/
    ├── bootstrap/bootstrap_page.dart
    ├── shell/app_shell.dart
    └── shared/
        ├── widgets/
        ├── layout/
        └── formatters/
```

Reglas:

- `main.dart` solo arranca `ProviderScope` y `App`.
- `app.dart` compone `MaterialApp.router`.
- `app_theme.dart` compone `ThemeData` usando tokens.
- Colores solo en `app_colors.dart`.
- Tipografía solo en `app_typography.dart`.
- Espaciado solo en `app_spacing.dart`.
- Radios solo en `app_radius.dart`.
- Widgets compartidos uno por archivo.
- La base de datos solo se toca desde `infrastructure/database`.

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-000-01 | Limpiar el template de Flutter y eliminar el contador demo |
| SPEC-LOCAL-000-02 | Configurar Linux, Windows y Android como targets prioritarios |
| SPEC-LOCAL-000-03 | Instalar las dependencias base y generar código |
| SPEC-LOCAL-000-04 | Definir `AppConfig` local con nombre, moneda, zona horaria y ticket |
| SPEC-LOCAL-000-05 | Crear `Money` inmutable en centavos enteros |
| SPEC-LOCAL-000-06 | Crear el reloj de aplicación |
| SPEC-LOCAL-000-07 | Separar tokens de tema en archivos independientes |
| SPEC-LOCAL-000-08 | Empaquetar fuentes TTF locales |
| SPEC-LOCAL-000-09 | Crear Drift con esquema v1 de 16 tablas |
| SPEC-LOCAL-000-10 | Activar WAL, foreign keys y busy timeout |
| SPEC-LOCAL-000-11 | Configurar ProviderScope, Router y shell |
| SPEC-LOCAL-000-12 | Abrir la base al iniciar y mostrar error controlado si falla |
| SPEC-LOCAL-000-13 | Agregar tests de Money, DB en memoria y shell |
| SPEC-LOCAL-000-14 | Agregar CI de Flutter |
| SPEC-LOCAL-000-15 | No incluir red, backend ni Go/PostgreSQL |

## AppConfig

Valores del MVP:

```dart
class AppConfig {
  static const appName = 'Salón 8';
  static const businessName = 'Salón 8';
  static const currencyCode = 'BOB';
  static const timezone = 'America/La_Paz';
  static const databaseName = 'billiards.sqlite';
  static const schemaVersion = 1;
  static const ticketHeader = 'Salón 8';
  static const ticketFooter = 'Gracias por su visita';
}
```

No existe tabla de configuración. Si más adelante se necesita editar datos del negocio, se agrega una decisión y un almacenamiento explícito.

## Modelo de datos v1

El esquema implementa exactamente [`docs/billiards_modelo-client.dbml`](../billiards_modelo-client.dbml):

- `usuarios`
- `categorias_producto`
- `productos`
- `tarifas`
- `mesas`
- `sesiones_juego`
- `pausas_sesion`
- `cambios_mesa`
- `turnos_caja`
- `cuentas`
- `descuentos_cuenta`
- `ventas`
- `detalle_ventas`
- `pagos`
- `movimientos_caja`
- `movimientos_inventario`

Convenciones:

- `INTEGER PRIMARY KEY AUTOINCREMENT` para IDs.
- Dinero en `INTEGER` de centavos.
- Fechas como `DateTime` UTC.
- Enums como `TEXT` validado por dominio.
- Sin índices explícitos.
- Sin sucursales.
- Sin tabla de configuración.

Reglas de integridad que se validarán en aplicación:

- `usuario` único.
- `categorias_producto.nombre` único.
- `tarifas.nombre` único.
- `mesas.nombre` único.
- Una cuenta por sesión.
- Una sesión activa/en pausa por mesa.
- Un turno abierto por local.
- Un pago apunta a cuenta o venta, nunca a ambas.
- Una devolución apunta a cuenta o venta, nunca a ambas.
- El mismo producto se agrupa en una línea de venta.

## Base de datos

Ubicación:

- `getApplicationSupportDirectory()/billiards.sqlite`.

Apertura:

- `PRAGMA foreign_keys = ON`.
- `PRAGMA journal_mode = WAL`.
- `PRAGMA busy_timeout = 5000`.

Migraciones:

- `schemaVersion = 1`.
- `onCreate` crea todo.
- `onUpgrade` queda preparado para versiones futuras.
- No se edita una migración publicada; se agrega una nueva.

## UI de F0

La app abre en el shell visual de Salón, alineado con `docs/pos-ui.html`:

- Sidebar Salón, Mostrador, Caja, Productos y Reportes.
- Topbar local, estado de conexión y usuario.
- Vista Salón con mesas de referencia.
- Panel de cuenta de mesa.
- Sin pantalla de “Sistema” ni textos de fase en la UI.
- La base se abre al iniciar; cualquier error se muestra de forma controlada.

No se implementa lógica de negocio en esta fase.

## Criterios de aceptación

- `flutter run -d linux` abre la app sin errores.
- La base se crea en el directorio de soporte.
- Al reiniciar, la base existente se abre y conserva versión 1.
- Drift crea las 16 tablas.
- La base abre al iniciar y los tests confirman sus 16 tablas.
- `flutter analyze` no reporta errores.
- `flutter test` pasa.
- Ningún widget define colores hardcodeados.
- Ningún widget abre SQLite directamente.
- El APK release no declara `android.permission.INTERNET`.
- No se usa Go, PostgreSQL, OpenAPI ni Docker.

## Pruebas

- `Money`: suma, resta, multiplicación, cero y serialización de centavos.
- `AppConfig`: moneda, zona horaria y nombre de base.
- Drift: crear DB en memoria, verificar 16 tablas y PRAGMAs.
- Shell: smoke test de arranque y vista Salón.
- Formato: `dart format --set-exit-if-changed`.
- Análisis: `flutter analyze`.
- Tests: `flutter test`.

## Decisiones abiertas

- Fuentes TTF exactas y licencia OFL empaquetada.
- Estrategia de build Windows en CI.
- Credenciales iniciales del administrador (se cierran en F1).
- Fecha de la primera migración publicada.

## Definition of Done

- SPEC aprobado.
- Dependencias y generación de código funcionando.
- Esquema v1 creado y probado.
- Tema modular y fuentes locales.
- Shell de Salón y apertura de base.
- Tests y CI verdes.
- `docs/specs-local/README.md` actualizado.
