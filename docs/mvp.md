# MVP local/offline · Billiards Management

## 1. Resumen

El MVP será una aplicación **Flutter local-first** para operar un salón de billar sin internet, sin backend y sin base de datos remota. La aplicación, la base SQLite y los datos viven en el mismo dispositivo.

El flujo principal es:

1. Iniciar sesión local.
2. Abrir un turno de caja.
3. Abrir una sesión de mesa, pausarla, cambiarla de mesa o finalizarla.
4. Cobrar la cuenta de tiempo.
5. Vender productos de forma independiente a la mesa.
6. Registrar pagos y movimientos de caja.
7. Cerrar el turno con efectivo esperado, contado y diferencia.
8. Consultar el resumen del día y generar el ticket.

Este MVP reemplaza al MVP con backend Go/PostgreSQL para la operación del cliente. El código Go, PostgreSQL, OpenAPI y Docker quedan congelados como legado hasta nuevo aviso.

## 2. Objetivo

Construir una aplicación instalable que permita operar un turno completo de un solo local sin conexión a internet, sin servicios externos y sin pérdida de datos al reiniciar la aplicación.

## 3. Plataformas prioritarias

| Prioridad | Plataforma | Estado |
|---|---|---|
| 1 | Linux desktop | Obligatorio en el MVP |
| 2 | Windows desktop | Obligatorio en el MVP |
| 3 | Android | Obligatorio en el MVP |
| 4 | macOS | Posterior / evaluación |
| 5 | iOS | Posterior / evaluación |

La primera versión no requiere mac, iOS ni web. El diseño de UI debe funcionar en desktop, tablet y teléfono Android.

## 4. Restricciones del MVP

- **Sin internet**: la app no debe requerir red para arrancar, operar, cobrar, cerrar caja ni consultar reportes.
- **Sin backend**: no hay API, JWT, PostgreSQL, Docker ni procesos remotos.
- **Sin sincronización**: una instalación es la única dueña de sus datos.
- **Un solo local por instalación**: no hay sucursales ni multi-tenant.
- **Un solo dispositivo por instalación**: no se puede operar desde varias cajas a la vez con la misma base.
- **Datos locales**: la base SQLite se guarda en el directorio de datos de la app.
- **Sin pagos online**: QR y transferencia se registran como métodos de pago manuales; no se integra ninguna pasarela.
- **Backup manual**: exportar/importar el archivo SQLite será parte del MVP de release. No hay nube.
- **Reloj local**: el tiempo de juego se calcula con el reloj del dispositivo; al reiniciar, las sesiones abiertas deben recuperarse correctamente.
- **Seguridad local**: contraseñas/PIN hasheados; la base no estará cifrada en la primera versión.

## 5. Alcance funcional

### 5.1. Acceso local

- Datos fijos del negocio en `AppConfig`: nombre, dirección, moneda, zona horaria, encabezado y pie de ticket. No se editan desde la app en el MVP.
- Usuarios locales con rol `administrador` o `cajero`.
- Login local con usuario y contraseña/PIN.
- Bloqueo de operaciones administrativas para cajeros.

### 5.2. Catálogo y mesas

- Categorías de producto.
- Productos con precio en centavos, stock y bandera de servicio.
- Tarifas por hora.
- Mesas con tarifa, estado y baja lógica.
- CRUD local con validaciones.

### 5.3. Sesiones de juego

- Abrir sesión en mesa libre.
- Modalidad libre y tiempo definido.
- Pausar, reanudar y cambiar de mesa.
- Cronómetro visible y recuperación de sesiones al reiniciar.
- Finalizar sesión y generar cuenta de tiempo.
- Una sola sesión activa o en pausa por mesa.
- Snapshot de tarifa por sesión y por tramo de cambio de mesa.

### 5.4. Ventas de productos

- Vender uno o varios productos en una venta directa.
- La venta no se asocia a mesa ni sesión.
- Snapshot de nombre y precio por línea.
- Descuento de stock y movimiento de inventario.
- Anulación completa de venta con reposición de stock.
- Cobro de la venta por separado de la cuenta de mesa.

### 5.5. Caja y pagos

- Abrir y cerrar turno de caja.
- Un solo turno abierto por instalación.
- Pagos parciales y combinados.
- Pago de una cuenta de mesa o de una venta, nunca ambos.
- Métodos: efectivo, QR y transferencia.
- Movimientos de caja: ingreso, retiro, gasto y devolución.
- Cálculo de efectivo esperado, contado y diferencia.
- Reporte de cierre por método y por concepto: tiempo y productos.

### 5.6. Descuentos de cuenta

- Descuento por tarjeta: descuenta una hora al precio_hora vigente de la sesión.
- Descuento por entrada/manual: el cajero ingresa el monto a descontar.
- Solo aplican a cuentas de mesa, no a ventas de productos.
- Se guardan en `descuentos_cuenta` y se reflejan en `cuentas.monto_descuento`.
- No hay descuentos automáticos ni promociones en el MVP.

### 5.7. Reportes y tickets

- Resumen del día: ventas, tiempo, productos, descuentos, ticket promedio y métodos de pago.
- Detalle de ventas y cuentas.
- Ticket de venta.
- Ticket de cierre de caja.
- Exportación/impresión PDF en escritorio y Android si el paquete elegido lo permite.

## 6. Fuera de alcance

No forman parte de este MVP:

- Sincronización entre dispositivos.
- Multiusuario remoto, multicaixa o multi-sucursal.
- Clientes, reservas y fidelización.
- Compras, proveedores y cuentas por pagar.
- Gastos detallados con comprobantes.
- Prepago, saldo y créditos.
- Promociones y descuentos automáticos. Los descuentos manuales de cuenta sí están incluidos.
- Torneos.
- Facturación electrónica.
- Pasarela de pagos QR.
- Auditoría avanzada o cifrado de base de datos.
- macOS, iOS, web y Apple en la primera entrega.
- Integración con impresoras de red.

## 7. Tecnologías

| Área | Tecnología | Uso |
|---|---|---|
| UI | Flutter estable | Linux, Windows y Android |
| Lenguaje | Dart | Toda la app |
| Base local | SQLite | Persistencia embebida |
| ORM/consultas | Drift | Esquema tipado, migraciones y queries |
| Drift tooling | `drift_dev`, `build_runner` | Generación de código |
| SQLite nativo | `sqlite3_flutter_libs` | Librerías por plataforma |
| Rutas de archivos | `path_provider` | Ubicación de la base y backups |
| Estado | Riverpod | Providers, estado y DI |
| Navegación | `go_router` | Rutas y guards por rol |
| Fechas y dinero | `intl` | Formato de fechas, moneda y tickets |
| Zona horaria | `timezone` | Mostrar UTC en la zona del local |
| Hash local | `cryptography` | PBKDF2/HMAC para contraseñas |
| PDF/tickets | `pdf` + `printing` | Ticket y cierre en PDF/impresión |
| Logs | `logger` | Diagnóstico local |
| Tests | `flutter_test`, `integration_test` | Unitarios, widgets y flujos |
| Lint | `flutter_lints` | Reglas base |
| CI | GitHub Actions | Linux, Windows y Android |
| Empaquetado Linux | AppImage o `.deb` | Distribución desktop |
| Empaquetado Windows | MSIX o instalador | Distribución desktop |
| Empaquetado Android | APK/AAB | Distribución móvil |

### 7.1. Decisiones técnicas

- **SQLite + Drift** en lugar de un servidor local: no hay proceso adicional que instalar ni mantener.
- **Dinero en enteros**: todos los montos se guardan como enteros en centavos, sin sufijo en el nombre del campo, para evitar errores de coma flotante.
- **IDs enteros**: claves autoincrementales locales. Si en el futuro se agrega sincronización, habrá que agregar UUID y mapeo.
- **Una sola base**: sin separación por sucursal.
- **Riverpod + Clean Architecture layer-first**: primero las capas y dentro de cada capa las features.
- **Sin permiso INTERNET en Android** para el build de release.
- **Sin dependencias de red en runtime**: fuentes, imágenes y assets deben ir empaquetados.

## 8. Arquitectura de la app

La estructura es **layer-first**: primero las capas y dentro de cada capa las features. No se crea una carpeta `features/` que contenga todas las capas.

```text
apps/pos/
├── lib/
│   ├── app.dart
│   ├── main.dart
│   ├── core/
│   │   ├── clock/
│   │   ├── config/
│   │   │   └── app_config.dart
│   │   ├── errors/
│   │   ├── money/
│   │   ├── routing/
│   │   └── theme/
│   │       ├── app_colors.dart
│   │       ├── app_typography.dart
│   │       ├── app_spacing.dart
│   │       ├── app_radius.dart
│   │       └── app_theme.dart
│   ├── domain/
│   │   ├── auth/
│   │   ├── catalog/
│   │   ├── tables/
│   │   ├── sessions/
│   │   ├── sales/
│   │   ├── cash/
│   │   ├── reports/
│   │   └── settings/
│   ├── application/
│   │   ├── auth/
│   │   ├── catalog/
│   │   ├── tables/
│   │   ├── sessions/
│   │   ├── sales/
│   │   ├── cash/
│   │   ├── reports/
│   │   └── settings/
│   ├── infrastructure/
│   │   ├── database/
│   │   ├── auth/
│   │   ├── catalog/
│   │   ├── tables/
│   │   ├── sessions/
│   │   ├── sales/
│   │   ├── cash/
│   │   ├── reports/
│   │   └── settings/
│   └── presentation/
│       ├── auth/
│       ├── catalog/
│       ├── tables/
│       ├── sessions/
│       ├── sales/
│       ├── cash/
│       ├── reports/
│       ├── settings/
│       └── shared/
│           ├── widgets/
│           ├── layout/
│           └── formatters/
├── test/
├── integration_test/
└── pubspec.yaml
```

Dentro de cada feature, la subestructura depende de la capa:

```text
domain/<feature>/
├── entities/
├── repositories/
└── rules/

application/<feature>/
└── usecases/

infrastructure/<feature>/
├── drift/
└── repositories/

presentation/<feature>/
├── pages/
├── widgets/
└── providers/
```

Ejemplo:

```text
domain/sales/
├── entities/sale.dart
├── repositories/sale_repository.dart
└── rules/sale_rules.dart

application/sales/
├── usecases/create_sale.dart
└── usecases/void_sale.dart

infrastructure/sales/
├── drift/sale_dao.dart
└── repositories/sale_repository_impl.dart

presentation/sales/
├── pages/sale_page.dart
├── widgets/cart_panel.dart
└── providers/sale_providers.dart
```

Reglas de modularidad:

- Un archivo de colores: `core/theme/app_colors.dart`. Ningún widget define colores hardcodeados.
- Un archivo de tipografía: `core/theme/app_typography.dart`.
- Un archivo de espaciado: `core/theme/app_spacing.dart`.
- Un archivo de radios: `core/theme/app_radius.dart`.
- `app_theme.dart` compone el `ThemeData`; no define tokens nuevos.
- Widgets reutilizables van en `presentation/shared/widgets/`, uno por archivo.
- Layouts compartidos van en `presentation/shared/layout/`.
- Formateadores de dinero/fecha van en `presentation/shared/formatters/`.
- Una entidad por archivo en `domain/<feature>/entities/`.
- Un caso de uso por archivo en `application/<feature>/usecases/`.
- Un repositorio abstracto por feature en `domain/<feature>/repositories/`.
- Una implementación por repositorio en `infrastructure/<feature>/repositories/`.
- Un DAO Drift por grupo de tablas en `infrastructure/<feature>/drift/`.
- Los providers se separan por feature en `presentation/<feature>/providers/`; los globales viven en `core/`.
- No hay archivos “god service” ni clases con múltiples responsabilidades.

Reglas de dependencia:

- La capa `domain` no importa Flutter, Drift ni SQLite.
- La capa `application` orquesta casos de uso y transacciones; no contiene widgets.
- La capa `infrastructure` implementa los repositorios de dominio con Drift/SQLite.
- La capa `presentation` solo habla con casos de uso/providers, nunca con SQL.
- Los contratos de repositorio viven en `domain/<feature>/repositories/`; sus implementaciones viven en `infrastructure/<feature>/repositories/`.
- Drift es el único acceso a SQLite; el código generado vive en `infrastructure/database/`.
- La misma feature puede repetirse en las cuatro capas; eso es intencional.
- No se crean carpetas tipo `features/sales/domain`, `features/sales/application`, etc.
- Las operaciones de venta, pago, anulación y cierre usan transacciones.

## 9. Modelo de datos local

El modelo del cliente está en [`docs/billiards_modelo-client.dbml`](billiards_modelo-client.dbml).

Tablas del MVP:

| Grupo | Tablas |
|---|---|
| Acceso local | `usuarios` |
| Catálogo | `categorias_producto`, `productos`, `tarifas`, `mesas` |
| Sesiones | `sesiones_juego`, `pausas_sesion`, `cambios_mesa` |
| Caja | `turnos_caja`, `cuentas`, `descuentos_cuenta` |
| Ventas | `ventas`, `detalle_ventas`, `pagos`, `movimientos_caja` |
| Inventario | `movimientos_inventario` |

Total: **16 tablas**.

Convenciones:

- Un solo local; no hay `sucursal_id`.
- IDs `integer` autoincrementales.
- Dinero en centavos enteros.
- Fechas en UTC.
- `cuentas` solo cobra tiempo.
- `descuentos_cuenta` detalla el descuento de tarjeta o el monto manual de una cuenta.
- `cuentas.monto_descuento` es la suma de `descuentos_cuenta.monto`.
- `ventas` es independiente de `cuentas` y `sesiones_juego`.
- `pagos` y `movimientos_caja` apuntan a una cuenta o a una venta, nunca a ambas.
- `productos.stock` se reconcilia con `movimientos_inventario`.

Integridad sin índices explícitos:

- Las unicidades de negocio y las reglas de "una sesión por mesa" y "un turno abierto" se validan en la aplicación.
- Los checks de pago/devolución con exactamente un sujeto se validan en los casos de uso.
- No se agregan índices en el MVP; si el volumen lo exige, se medirá y decidirá después.

## 10. Fases de implementación

### F0 · Fundaciones offline

**Objetivo:** dejar una app Flutter instalable y una base Drift operativa en Linux, Windows y Android.

Entregables:

- Proyecto Flutter con targets Linux, Windows y Android.
- Drift y SQLite configurados.
- Esquema v1 con la migración inicial.
- Tema, router, Riverpod y manejo de errores.
- Logs locales y constantes de `AppConfig`.
- CI para analyze, tests y build.
- Prueba de humo de creación de base.

SPEC: `SPEC-LOCAL-000`.

Criterios de aceptación:

- La app abre en Linux, Windows y Android.
- La base se crea y persiste entre reinicios.
- `flutter analyze` y `flutter test` pasan.
- El build de Android no solicita permiso INTERNET.

### F1 · Acceso local y catálogo

**Objetivo:** permitir operar usuarios y catálogo sin backend.

Entregables:

- Usuarios locales y login.
- CRUD de categorías, productos, tarifas y mesas.
- Roles administrador/cajero.
- Baja lógica.
- Seed local de arranque.

SPECs: `SPEC-LOCAL-IAM`, `SPEC-LOCAL-CAT`.

Criterios de aceptación:

- Login correcto/incorrecto funciona.
- El cajero no puede administrar catálogo ni usuarios.
- Los cambios persisten y sobreviven al reinicio.
- No se puede crear una mesa con una tarifa inexistente.

### F2 · Sesiones y cobro por tiempo

**Objetivo:** operar mesas, pausas, cambios de mesa y cuenta de tiempo.

Entregables:

- Mapa de mesas y estados.
- Inicio, pausa, reanudación, cambio de mesa y fin.
- Cronómetro y recuperación tras reinicio.
- Cálculo de tiempo y cuenta.
- Descuentos de cuenta: una hora por tarjeta y monto manual.
- Bloqueo de doble sesión por mesa.

SPECs: `SPEC-LOCAL-SESSION`, `SPEC-LOCAL-PRICING`.

Nota: F4 agrega el turno de caja y el gate que impide abrir sesiones sin turno abierto.

Criterios de aceptación:

- 30 minutos a 15 Bs/hora generan 7.50 Bs.
- 20 minutos a 15 y 10 a 20 generan 8.33 Bs.
- 30 minutos con 10 de pausa generan 5.00 Bs.
- 2 horas a 15 Bs/hora con descuento de tarjeta generan 15.00 Bs.
- 2 horas a 15 Bs/hora con descuento manual de 5 Bs generan 25.00 Bs.
- El descuento no puede superar el monto de tiempo de la cuenta.
- Reiniciar con una sesión abierta recupera el cronómetro correcto.
- No se puede abrir dos veces la misma mesa.

### F3 · Ventas de productos

**Objetivo:** vender productos sin asociarlos a una mesa.

Entregables:

- Carrito y venta directa.
- Snapshot de nombre, precio y cantidad.
- Descuento de stock.
- Anulación con reposición.
- Cobro de venta.
- Pantalla de productos vendidos.

SPEC: `SPEC-LOCAL-SALES`.

Criterios de aceptación:

- Vender 2 Coca-Colas de 3.00 crea una venta de 6.00.
- La venta no modifica ninguna cuenta de mesa.
- El stock baja y se registra el movimiento.
- Anular repone el stock.
- No se vende stock insuficiente.

### F4 · Caja, pagos y cierre

**Objetivo:** cobrar cuentas y ventas, operar el cajón y cerrar el turno.

Entregables:

- Apertura de turno.
- Pagos parciales/combinados.
- Pagos de cuenta y de venta.
- Movimientos de caja.
- Efectivo esperado y diferencia.
- Reporte por método y concepto.

SPEC: `SPEC-LOCAL-CASH`.

Criterios de aceptación:

- Un turno de 50 abre y cierra correctamente.
- Un pago en efectivo entra al esperado; QR/transferencia no.
- Un pago no puede apuntar a cuenta y venta a la vez.
- Un retiro reduce el esperado.
- El cierre separa tiempo y productos.
- No se abre un segundo turno.

### F5 · Reportes y tickets

**Objetivo:** cerrar la operación diaria con información legible y ticket.

Entregables:

- Reporte del día con descuentos.
- Detalle de ventas y cuentas.
- Ticket de venta.
- Ticket de cierre de caja.
- Exportación/impresión PDF.

SPEC: `SPEC-LOCAL-REPORTS`.

Criterios de aceptación:

- El resumen del día coincide con las ventas, cuentas, pagos y descuentos.
- El ticket muestra los datos del negocio y el detalle.
- El cierre se puede imprimir/exportar.
- Los reportes funcionan sin internet.

### F6 · Experiencia POS

**Objetivo:** integrar todos los flujos en una UI usable en desktop y Android.

Entregables:

- Navegación y atajos de teclado en escritorio.
- Layout responsive para tablet/teléfono.
- Estados vacíos, carga, error y confirmaciones.
- Recuperación de sesiones y turno.
- Accesibilidad básica y contraste.
- Flujo completo end-to-end.

SPEC: `SPEC-LOCAL-POS`.

Criterios de aceptación:

- Un cajero completa login, turno, sesión, venta, cobro y cierre sin tocar SQL.
- La UI se puede usar con teclado y con touch.
- No hay pantallas que dependan de red.
- Un error de validación no pierde el estado del formulario.

### F7 · Pruebas, backup y release

**Objetivo:** entregar builds confiables para Linux, Windows y Android.

Entregables:

- Pruebas unitarias, de widget e integración.
- Pruebas con base Drift en memoria.
- Exportación/importación manual de la base.
- Builds Linux, Windows y Android.
- Checklist de release y smoke test por plataforma.
- Documentación de instalación y backup.

SPEC: `SPEC-LOCAL-RELEASE`.

Criterios de aceptación:

- `flutter analyze` y `flutter test` pasan.
- Flujo completo probado en las tres plataformas.
- La app funciona sin internet.
- El backup se restaura en una instalación limpia.
- Los builds están versionados.

## 11. SPECs planificados

| SPEC | Alcance | Fase | Archivo previsto |
|---|---|---|---|
| `SPEC-LOCAL-000` | Fundaciones Flutter, Drift, CI y base v1 | F0 | `docs/specs-local/SPEC-LOCAL-000.md` |
| `SPEC-LOCAL-IAM` | Usuarios locales, login y roles | F1 | `docs/specs-local/SPEC-LOCAL-IAM.md` |
| `SPEC-LOCAL-CAT` | Tarifas, mesas, categorías y productos | F1 | `docs/specs-local/SPEC-LOCAL-CAT.md` |
| `SPEC-LOCAL-SESSION` | Estados de sesión, pausas y cambios de mesa | F2 | `docs/specs-local/SPEC-LOCAL-SESSION.md` |
| `SPEC-LOCAL-PRICING` | Cálculo por tiempo, descuentos de cuenta, pausas, tramos y recuperación | F2 | `docs/specs-local/SPEC-LOCAL-PRICING.md` |
| `SPEC-LOCAL-SALES` | Venta directa, stock, anulación y cobro | F3 | `docs/specs-local/SPEC-LOCAL-SALES.md` |
| `SPEC-LOCAL-CASH` | Turnos, pagos, movimientos y cierre | F4 | `docs/specs-local/SPEC-LOCAL-CASH.md` |
| `SPEC-LOCAL-REPORTS` | Resumen diario, tickets y PDF | F5 | `docs/specs-local/SPEC-LOCAL-REPORTS.md` |
| `SPEC-LOCAL-POS` | UI, navegación, responsive y atajos | F6 | `docs/specs-local/SPEC-LOCAL-POS.md` |
| `SPEC-LOCAL-RELEASE` | Pruebas, backup, builds y release | F7 | `docs/specs-local/SPEC-LOCAL-RELEASE.md` |

Regla: no se implementa una fase sin su SPEC aprobado. Cada SPEC debe incluir contexto, alcance, fuera de alcance, reglas, modelo de datos afectado, contrato de UI, criterios de aceptación, pruebas y decisiones abiertas.

## 12. Reglas de negocio del MVP

- La cuenta de mesa cobra solo tiempo.
- Los productos se venden en ventas independientes.
- El precio y nombre del producto se congelan en el detalle de venta.
- Los pagos y devoluciones tienen exactamente un sujeto: cuenta o venta.
- El efectivo esperado se calcula desde `movimientos_caja`.
- El descuento por tarjeta equivale a una hora al precio_hora vigente de la sesión.
- El descuento manual es el monto que ingresa el cajero.
- La suma de descuentos no puede superar el monto de tiempo de la cuenta.
- El cierre separa tiempo de mesa y venta de productos.
- Una sesión finalizada no se reabre.
- Una venta anulada no se cobra y repone stock.
- Una venta pagada no se edita; se anula y se registra la devolución correspondiente.
- El turno de caja debe estar abierto para cobrar y hacer movimientos.
- Las operaciones críticas son transaccionales en SQLite.

## 13. Definition of Done del MVP

El MVP se considera listo cuando:

- La app se instala y ejecuta en Linux, Windows y Android.
- Funciona completamente sin internet.
- Permite operar un turno completo de principio a fin.
- Las sesiones abiertas sobreviven a un reinicio.
- Las ventas de productos no modifican cuentas de mesa.
- La caja cierra con efectivo esperado, contado y diferencia.
- Los descuentos por tarjeta y manual se reflejan en la cuenta y en el reporte.
- Los reportes y tickets reflejan la operación real.
- Los datos persisten y se pueden respaldar/restaurar.
- `flutter analyze`, `flutter test` y las pruebas de integración pasan.
- No hay dependencias de Go, PostgreSQL, OpenAPI ni servicios remotos.

## 14. Riesgos y decisiones abiertas

| Riesgo / decisión | Impacto | Acción |
|---|---|---|
| Pérdida de datos local | Alto | Backup/exportación manual y restauración probada |
| Reloj del dispositivo cambia | Medio | Guardar timestamps y recalcular con tolerancia; probar reinicio |
| Bloqueos de SQLite con doble escritura | Medio | WAL, `busy_timeout`, transacciones cortas |
| Apple/macOS/iOS | Medio | Dejar interfaces desacopladas; evaluar después |
| Impresión en tres sistemas | Medio | Empezar con PDF y probar impresoras por plataforma |
| Cifrado de base | Medio | Evaluar SQLCipher después del MVP |
| Futura sincronización | Alto | Agregar UUID/versiones antes de sincronizar; no asumir IDs globales |
| Múltiples cajas en un local | Alto | Fuera del MVP; una instalación por caja |
| Dependencia de fuentes externas | Bajo | Empaquetar fuentes y assets locales |

## 15. Próximo paso

1. F0 implementado: Flutter, Drift, base v1 de 16 tablas, tema modular, router, Riverpod, fuentes locales, tests y CI.
2. F1 implementado: login local, usuarios/roles, catálogo de tarifas, mesas, categorías y productos.
3. Credenciales iniciales de desarrollo: `admin` / `admin123`.
4. Verificar build Windows en un equipo Windows o CI.
5. F2 implementado: sesiones, pausas, cambios de mesa, pricing y finalización con cuenta pendiente.
6. F3 implementado: ventas de mostrador, stock, inventario, cobro y anulación.
7. F4 completo: turno, pagos de cuentas y ventas, movimientos, devoluciones y cierre.
8. Historial operativo implementado: ventas y mesas por rol, fechas y búsqueda.
9. F5 implementado: resumen, cierre, tickets y PDF local.
10. Avanzar con F6: `SPEC-LOCAL-POS`.
