# Punto de venta local

App Flutter local-first para operar un salón de billar sin internet, sin backend y sin PostgreSQL.

## Estado

Fases 0, 1, 2, 3 y 4.

- Flutter + Drift + SQLite.
- 16 tablas locales.
- Tema modular y fuentes empaquetadas.
- Shell de navegación.
- Login local, usuarios y roles.
- Catálogo de tarifas, mesas, categorías y productos.
- Salón con sesiones, pausas, cambios de mesa y cuenta de tiempo.
- Pricing por minuto, tramos y descuentos de cuenta.
- Turno de caja, pagos parciales, movimientos y cierre.
- Cobro de cuentas y ventas con efectivo, QR y transferencia.
- Mostrador con carrito, stock, inventario y anulación.
- Historial de ventas y mesas por rol, con fechas y búsqueda.
- Reportes por rol con resumen, cierre, tickets y exportación PDF local.
- Tests y CI Flutter.

Credenciales iniciales de desarrollo: `admin` / `admin123`.

La caja debe abrirse antes de iniciar una sesión de mesa.

## Comandos

```bash
flutter pub get
flutter pub run build_runner build
flutter analyze
flutter test
flutter run -d linux
```

La base se guarda en el directorio de soporte de la app como `billiards.sqlite`.

## Reglas

- Sin red en runtime.
- Sin backend.
- Dinero en centavos enteros.
- Colores solo en `lib/core/theme/app_colors.dart`.
- Widgets compartidos en `lib/presentation/shared/widgets/`.
- La UI no ejecuta SQL.
