# Billiards Management

App local/offline para operar un salón de billar: controla **mesas, tiempo de juego, ventas de productos y caja** sin internet. Reemplaza el cuaderno o la hoja de cálculo con SQLite local y un historial confiable de cada cobro.

## Arquitectura

El MVP vigente es una app **Flutter local-first** sobre **SQLite + Drift**. El backend Go/PostgreSQL queda congelado como legado.

| Componente | Tecnología | Ruta |
|---|---|---|
| Punto de venta | Flutter + Drift + SQLite | `apps/pos` |
| Base local | SQLite | `billiards.sqlite` |
| Modelo cliente | DBML | `docs/billiards_modelo-client.dbml` |
| MVP y fases | Markdown | `docs/mvp.md`, `docs/specs-local/` |
| Backend legado | Go + PostgreSQL | `apps/api`, `contracts/` |

La regla de dependencia apunta siempre hacia adentro: **dominio ← aplicación ← infraestructura/presentación**.

## Estructura del repositorio

```
billiards-management/
├── apps/
│   ├── api/     # Backend en Go
│   └── pos/     # App de punto de venta en Flutter
├── docs/        # Alcance del MVP y arquitectura
├── infra/       # Contenedores, despliegue y respaldos
├── flake.nix    # Entorno de desarrollo (Nix)
└── Makefile     # Atajos de comandos del monorepo
```

La estructura objetivo completa (módulos, capas, paquetes) está descrita en [`docs/estructure.md`](docs/estructure.md).

## Requisitos

- [Nix](https://nixos.org/) con flakes habilitados y `direnv` (opcional, pero recomendado).
- Flutter SDK para `apps/pos`.
- No se requiere internet, Docker, PostgreSQL ni backend para operar la app.

## Puesta en marcha

```bash
# Activa el entorno de desarrollo
direnv allow        # o: nix develop

# Dependencias y generación de Drift
cd apps/pos
flutter pub get
flutter pub run build_runner build

# Verificar
flutter analyze
flutter test

# Ejecutar en Linux
flutter run -d linux
```

## Roles

- **Administrador**: usuarios, catálogo y configuración local.
- **Cajero**: mesas, ventas de productos, cobros y caja.

## Documentación

- [`docs/mvp.md`](docs/mvp.md): alcance, tecnologías y fases del MVP local.
- [`docs/specs-local/`](docs/specs-local/): SPECs aprobados y fases.
- [`docs/billiards_modelo-client.dbml`](docs/billiards_modelo-client.dbml): modelo SQLite local.
- [`docs/architecture.md`](docs/architecture.md) y [`docs/estructure.md`](docs/estructure.md): legado/arquitectura de referencia.
- [`docs/pos-ui.html`](docs/pos-ui.html): referencia visual del POS.

## Estado del proyecto

F0 implementado: app Flutter, tema modular, Drift con 16 tablas, fuentes locales, shell, tests y CI. F1 implementado: login local, usuarios/roles y catálogo. F2 implementado: salón, sesiones, pausas, cambios de mesa, pricing, descuentos y finalización. F3 implementado: ventas de mostrador, stock, inventario, cobro y anulación. F4 completo: turno de caja, pagos parciales/combinados, devoluciones, movimientos y cierre. Historial operativo implementado por rol, con fechas y búsqueda. Reportes implementados con resumen, cierre, tickets y PDF local. Linux verificado; APK release generado sin INTERNET. Windows queda pendiente de build. Siguiente fase: F6, experiencia POS.
