# Punto de venta local

App Flutter local-first para operar un salón de billar sin internet, sin backend y sin PostgreSQL.

## Estado

Fase 0: fundaciones.

- Flutter + Drift + SQLite.
- 16 tablas locales.
- Tema modular y fuentes empaquetadas.
- Shell de navegación y diagnóstico de base.
- Tests y CI Flutter.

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
