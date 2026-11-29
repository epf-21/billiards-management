# Fases de implementación · MVP local/offline

## Regla general

Cada fase empieza solo cuando su SPEC está aprobado. Cada fase termina con una demostración verificable y con los documentos actualizados.

Dependencia principal:

```text
F0 Fundaciones
  └── F1 Acceso + Catálogo
        ├── F2 Sesiones + Pricing
        │     └── F3 Ventas de productos
        └── F4 Caja y pagos
              ├── F5 Reportes y tickets
              └── F6 Experiencia POS
                    └── F7 Pruebas, backup y release
```

F3 puede ejecutarse en paralelo con F2 después de F1, porque las ventas no dependen de sesiones. La UI integrada se consolida en F6.

F4 se implementó después de F2 para habilitar turno, cobros y cierre. F3 integra las ventas de mostrador y usa esos pagos.

---

## F0 · Fundaciones offline

**SPEC:** `SPEC-LOCAL-000.md`

**Objetivo:** dejar una app Flutter instalable, con tema, navegación, base Drift y entorno de pruebas.

**Entregables:**

- Proyecto Flutter limpio sobre `apps/pos`.
- Dependencias base y generación de código.
- `AppConfig`, `Money`, `Clock` y errores comunes.
- Archivos de tema separados: colores, tipografía, espaciado, radios y tema.
- Fuentes TTF empaquetadas.
- Drift con esquema v1 de 16 tablas.
- PRAGMAs: WAL, foreign keys y busy timeout.
- Router, `ProviderScope` y shell inicial.
- Shell de Salón con referencia visual del POS local.
- Tests unitarios, Drift en memoria y widget smoke test.
- CI de Flutter.

**Gate de salida:**

- `flutter analyze` y `flutter test` pasan.
- La app abre en Linux.
- La DB se crea y persiste.
- No hay red, backend ni Go/PostgreSQL en el flujo.
- Android release no declara INTERNET.

---

## F1 · Acceso local y catálogo

**SPECs:** `SPEC-LOCAL-IAM.md`, `SPEC-LOCAL-CAT.md`

**Objetivo:** permitir iniciar sesión, administrar usuarios y configurar el catálogo local.

**Entregables:**

- Bootstrap del administrador local.
- Login/logout local con hash y roles.
- CRUD de usuarios.
- CRUD de categorías, productos, tarifas y mesas.
- Baja lógica y validaciones.
- Pantallas base de administración.

**Gate de salida:**

- El administrador puede configurar el local.
- El cajero no puede administrar.
- Los datos persisten.
- Los importes se manejan en centavos.

---

## F2 · Sesiones y cobro por tiempo

**SPECs:** `SPEC-LOCAL-SESSION.md`, `SPEC-LOCAL-PRICING.md`

**Objetivo:** operar mesas, tiempo, pausas, cambios y cuenta de tiempo.

**Entregables:**

- Mapa y detalle de mesas.
- Abrir, pausar, reanudar, cambiar y finalizar sesión.
- Recuperación tras reinicio.
- Cálculo de tiempo y redondeo único.
- Descuento de cuenta al finalizar: tarjeta o manual.
- Cuenta generada con detalle de descuentos.

**Gate de salida:**

- No existe doble sesión por mesa.
- Los ejemplos de pricing coinciden.
- La cuenta no incluye productos.
- Los descuentos no superan el tiempo.

---

## F3 · Ventas de productos

**SPEC:** `SPEC-LOCAL-SALES.md`

**Objetivo:** vender productos sin asociarlos a una mesa.

**Entregables:**

- Vitrina y comanda.
- Venta con una o varias líneas.
- Snapshot de nombre y precio.
- Stock e inventario.
- Anulación con reposición.
- Cobro independiente.

**Gate de salida:**

- La venta no modifica ninguna cuenta.
- El stock es correcto antes y después.
- La anulación repone stock.
- No se vende sin stock.

---

## F4 · Caja, pagos y cierre

**SPEC:** `SPEC-LOCAL-CASH.md`

**Objetivo:** operar un turno completo de caja.

**Entregables:**

- Apertura y cierre de turno.
- Pagos de cuenta y de venta.
- Pagos parciales y combinados.
- Movimientos de caja.
- Efectivo esperado, contado y diferencia.
- Reporte por método y concepto.

**Gate de salida:**

- Un solo turno abierto.
- Efectivo esperado correcto.
- Un pago no apunta a cuenta y venta a la vez.
- El cierre separa tiempo y productos.

---

## F5 · Reportes y tickets

**SPEC:** `SPEC-LOCAL-REPORTS.md`

**Objetivo:** cerrar el día con información legible.

**Entregables:**

- Resumen diario.
- Detalle de ventas y cuentas.
- Ticket de venta.
- Ticket de cierre.
- Exportación/impresión PDF.

**Gate de salida:**

- Reportes coinciden con la operación.
- Tickets usan `AppConfig`.
- Todo funciona sin internet.

---

## F6 · Experiencia POS

**SPEC:** `SPEC-LOCAL-POS.md`

**Objetivo:** consolidar una UI usable en desktop, tablet y Android.

**Entregables:**

- Shell y navegación final.
- Widgets compartidos.
- Estados vacíos, error, carga y confirmación.
- Atajos de teclado.
- Responsive.
- Accesibilidad y contraste.
- Flujo completo end-to-end.

**Gate de salida:**

- Un cajero completa el turno sin tocar SQL.
- La UI funciona con teclado y touch.
- No hay dependencias de red.
- Los widgets no contienen SQL ni tokens hardcodeados.

---

## F7 · Pruebas, backup y release

**SPEC:** `SPEC-LOCAL-RELEASE.md`

**Objetivo:** entregar builds confiables para Linux, Windows y Android.

**Entregables:**

- Suite de pruebas completa.
- Backup/restauración manual.
- Builds por plataforma.
- Checklist de release.
- Documentación de instalación.
- Verificación de que Android release no pide INTERNET.

**Gate de salida:**

- Flujo completo probado en las tres plataformas.
- Backup restaurado en instalación limpia.
- Builds versionados.
- Sin red y sin backend.

---

## Reglas de avance

- No se implementa una fase sin SPEC aprobado.
- No se avanza con tests rojos.
- No se agregan features fuera de alcance para “aprovechar”.
- Los cambios de modelo actualizan el DBML y el SPEC en el mismo cambio.
- Los cambios visuales actualizan `app_colors`, `app_typography` o `app_theme`, no widgets aislados.
- Un cambio de fase se registra en `docs/specs-local/README.md` y `docs/mvp.md`.
