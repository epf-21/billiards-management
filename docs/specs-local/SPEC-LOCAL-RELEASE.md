# SPEC-LOCAL-RELEASE: Pruebas, backup y release

## Contexto

El MVP se entrega como aplicación instalable para Linux, Windows y Android. No hay backend ni nube, por lo que el backup local y la integridad de datos son parte del producto.

## Objetivo

Entregar builds confiables, con pruebas, backup/restauración y checklist de release.

## Alcance

- Suite de pruebas.
- Base Drift en memoria para tests.
- Backup/exportación manual.
- Restauración/importación.
- Builds Linux, Windows y Android.
- CI de Flutter.
- Versionado.
- Checklist de release.
- Documentación de instalación y backup.

## Fuera de alcance

- Actualizaciones automáticas.
- Firma de código Apple.
- Publicación en stores.
- Backup en nube.
- Cifrado de base.

## Módulos

```text
core/backup/backup_service.dart
presentation/settings/pages/backup_page.dart
presentation/settings/providers/settings_providers.dart
test/
integration_test/
.github/workflows/ci.yml
```

## Requisitos

| ID | Requisito |
|---|---|
| SPEC-LOCAL-RELEASE-01 | Tests unitarios y de widgets |
| SPEC-LOCAL-RELEASE-02 | Tests de integración |
| SPEC-LOCAL-RELEASE-03 | Drift en memoria en tests |
| SPEC-LOCAL-RELEASE-04 | Backup manual |
| SPEC-LOCAL-RELEASE-05 | Restauración manual |
| SPEC-LOCAL-RELEASE-06 | Build Linux |
| SPEC-LOCAL-RELEASE-07 | Build Windows |
| SPEC-LOCAL-RELEASE-08 | Build Android |
| SPEC-LOCAL-RELEASE-09 | CI multiplataforma |
| SPEC-LOCAL-RELEASE-10 | Android release sin INTERNET |
| SPEC-LOCAL-RELEASE-11 | Versionado y changelog |
| SPEC-LOCAL-RELEASE-12 | Documentación de release |

## Reglas

- No se publica con tests rojos.
- El backup debe poder restaurarse en una instalación limpia.
- El backup incluye la base completa y metadatos mínimos.
- La restauración pide confirmación.
- No se sube información a ningún servicio.
- Los builds se generan desde el mismo commit.
- El APK release no declara INTERNET.
- La base se respalda antes de migrar en release.
- Los artefactos se nombran con versión y plataforma.

## Pruebas mínimas

- Unitarias de dominio y aplicación.
- Widget tests de flujos y componentes.
- Integración de:
  - login;
  - catálogo;
  - sesión;
  - venta;
  - caja;
  - descuento;
  - cierre.
- Restauración de backup.
- Prueba manual por plataforma.

## Criterios de aceptación

- `flutter analyze` y `flutter test` pasan.
- El flujo completo corre en Linux, Windows y Android.
- El backup se restaura en instalación limpia.
- La app funciona sin internet.
- Los builds están versionados.
- El APK release no pide INTERNET.
- La documentación permite instalar y respaldar.

## Dependencias

- F0-F6.

## Decisiones abiertas

- Formato del backup (copia SQLite vs archivo comprimido).
- Firma Windows.
- Empaquetado Linux: AppImage vs `.deb`.
- Estrategia de actualización manual.

## Definition of Done

- SPEC aprobado.
- Tests y builds verdes.
- Backup probado.
- Release documentado.
- Sin red ni backend.
