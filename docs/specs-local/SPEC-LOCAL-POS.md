# SPEC-LOCAL-POS: Experiencia de la aplicación

## Contexto

La app debe sentirse como el mostrador real de un salón de billar y ser rápida en desktop y Android. La UI se construye sobre una arquitectura layer-first y un sistema visual modular.

## Objetivo

Consolidar una experiencia operativa, consistente y accesible para el cajero, sin SQL ni lógica de negocio en widgets.

## Alcance

- Shell principal.
- Navegación Salón, Mostrador, Caja, Productos, Reportes.
- Design system modular.
- Widgets compartidos.
- Responsive desktop/tablet/teléfono.
- Atajos de teclado en escritorio.
- Estados vacíos, carga, error y confirmación.
- Accesibilidad y contraste.
- Flujo completo end-to-end.

## Fuera de alcance

- Temas configurables por el usuario.
- Branding por sucursal.
- Web.
- macOS/iOS.
- Animaciones expresivas.

## Sistema visual

Archivos únicos:

- `core/theme/app_colors.dart`
- `core/theme/app_typography.dart`
- `core/theme/app_spacing.dart`
- `core/theme/app_radius.dart`
- `core/theme/app_theme.dart`

Reglas:

- Ningún widget usa `Color(0x...)` fuera de `app_colors.dart`.
- Ningún widget define tamaños de fuente fuera de `app_typography.dart`.
- Ningún widget inventa spacings fuera de `app_spacing.dart`.
- Los bordes usan `app_radius.dart`.
- El tema compone, no duplica.

Widgets compartidos en `presentation/shared/widgets/`:

- `AppButton`
- `AppIconButton`
- `AppCard`
- `AppPanel`
- `AppPageHeader`
- `AppSearchField`
- `AppStatusBadge`
- `AppMoneyText`
- `AppEmptyState`
- `AppErrorState`
- `AppConfirmDialog`
- `AppTicketPaper`

## Módulos

```text
presentation/shell/app_shell.dart
presentation/shell/app_navigation.dart
presentation/shared/widgets/*.dart
presentation/shared/layout/*.dart
presentation/shared/formatters/*.dart
presentation/<feature>/pages/*.dart
presentation/<feature>/widgets/*.dart
presentation/<feature>/providers/*.dart
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-POS-01 | Shell y navegación consistentes |
| SPEC-LOCAL-POS-02 | Colores centralizados |
| SPEC-LOCAL-POS-03 | Tipografía centralizada |
| SPEC-LOCAL-POS-04 | Espaciados y radios centralizados |
| SPEC-LOCAL-POS-05 | Widgets compartidos |
| SPEC-LOCAL-POS-06 | Responsive |
| SPEC-LOCAL-POS-07 | Atajos de teclado |
| SPEC-LOCAL-POS-08 | Estados vacíos/error/carga |
| SPEC-LOCAL-POS-09 | Accesibilidad y contraste |
| SPEC-LOCAL-POS-10 | Sin lógica de negocio en UI |
| SPEC-LOCAL-POS-11 | Flujo completo |
| SPEC-LOCAL-POS-12 | Sin red |

## Reglas

- La UI solo habla con providers/casos de uso.
- No hay SQL en widgets.
- No hay tokens hardcodeados.
- Los formularios preservan datos ante error.
- Las acciones destructivas piden confirmación.
- Las tablas son responsive.
- Los estados de foco son visibles.
- Teclado: navegación, búsqueda, cobro y cierre.
- Touch: objetivos mínimos de 44px.
- Contraste AA en textos y controles.

## Criterios de aceptación

- Un cajero completa login, turno, sesión, venta, cobro y cierre.
- La UI se usa con teclado y touch.
- No hay colores hardcodeados.
- No hay SQL en widgets.
- No hay pantallas que dependan de red.
- Los estados vacíos/error se ven bien.
- La navegación no pierde contexto.

## Pruebas

- Widget tests de componentes compartidos.
- Golden tests de estados principales.
- Integración del flujo completo.
- Prueba responsive.
- Prueba de teclado.
- Revisión de contraste.

## Dependencias

- F0-F5.

## Decisiones abiertas

- Atajos definitivos.
- Tamaño mínimo de ventana desktop.
- Si se incluye modo compacto para tablet.
- Iconografía final.

## Definition of Done

- SPEC aprobado.
- UI integrada.
- Sin tokens hardcodeados.
- Flujo completo probado.
- Accesibilidad revisada.
