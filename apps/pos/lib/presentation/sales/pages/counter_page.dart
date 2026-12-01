import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/domain/sales/entities/linea_venta.dart';
import 'package:pos/domain/sales/entities/venta.dart';
import 'package:pos/domain/sales/rules/sale_rules.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/presentation/auth/providers/auth_providers.dart';
import 'package:pos/presentation/cash/providers/cash_providers.dart';
import 'package:pos/presentation/cash/widgets/payment_dialog.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/sales/providers/sale_providers.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_filter_chip.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';

class CounterPage extends ConsumerStatefulWidget {
  const CounterPage({super.key});

  @override
  ConsumerState<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends ConsumerState<CounterPage> {
  final _search = TextEditingController();
  final Map<int, int> _cart = {};
  int? _categoryId;
  bool _saving = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    final pagePadding = narrow ? AppSpacing.lg : AppSpacing.xl;
    final productsAsync = ref.watch(productsProvider);
    final categories = ref.watch(categoriesProvider).valueOrNull ?? const [];
    final recent = ref.watch(recentSalesProvider).valueOrNull ?? const [];
    final shift = ref.watch(currentShiftProvider).valueOrNull;

    return productsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudieron cargar los productos',
        message: error.toString(),
        icon: Icons.inventory_2_outlined,
      ),
      data: (products) {
        final active = products.where((product) => product.activo).toList();
        final visible = active
            .where((product) {
              final category =
                  _categoryId == null || product.categoriaId == _categoryId;
              final query = _search.text.trim().toLowerCase();
              return category &&
                  (query.isEmpty ||
                      product.nombre.toLowerCase().contains(query));
            })
            .toList(growable: false);
        final byId = {for (final product in active) product.id: product};
        final cartLines = _cart.entries
            .where((entry) => byId.containsKey(entry.key))
            .map((entry) => (product: byId[entry.key]!, quantity: entry.value))
            .toList(growable: false);
        final total = SaleRules.total(
          cartLines.map(
            (line) => SaleRules.subtotal(
              quantity: line.quantity,
              unitPrice: line.product.precio,
            ),
          ),
        );

        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppPageHeader(title: 'Mostrador'),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 620;
                final filters = Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppFilterChip(
                      label: 'Todos',
                      active: _categoryId == null,
                      onTap: () => setState(() => _categoryId = null),
                    ),
                    for (final category in categories)
                      AppFilterChip(
                        label: category.nombre,
                        active: _categoryId == category.id,
                        onTap: () => setState(() => _categoryId = category.id),
                      ),
                  ],
                );
                final search = _SearchField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                );
                if (compact) {
                  return Column(
                    children: [
                      filters,
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(width: double.infinity, child: search),
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: filters),
                    const SizedBox(width: AppSpacing.lg),
                    SizedBox(width: 260, child: search),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            if (visible.isEmpty)
              const SizedBox(
                height: 320,
                child: AppEmptyState(
                  title: 'Sin productos',
                  message: 'Crea productos en Productos para venderlos aquí.',
                  icon: Icons.inventory_2_outlined,
                ),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 760
                      ? 4
                      : constraints.maxWidth > 520
                      ? 3
                      : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: visible.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisExtent: 142,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                    ),
                    itemBuilder: (context, index) {
                      final product = visible[index];
                      final quantity = _cart[product.id] ?? 0;
                      return _ProductCard(
                        product: product,
                        quantity: quantity,
                        onAdd: () => _add(product),
                      );
                    },
                  );
                },
              ),
            if (recent.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xl),
              Text(
                'ÚLTIMAS VENTAS',
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.muted,
                  fontWeight: FontWeight.w600,
                  letterSpacing: .4,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                child: Column(
                  children: [
                    for (final sale in recent.take(6))
                      _RecentSaleRow(
                        sale: sale,
                        onCancel: sale.estado.name == 'anulada'
                            ? null
                            : () => _cancel(sale),
                      ),
                  ],
                ),
              ),
            ],
          ],
        );

        final cart = _CartPanel(
          lines: cartLines,
          total: total,
          saving: _saving,
          onAdd: _add,
          onRemove: _remove,
          onClear: () => setState(_cart.clear),
          onCheckout: cartLines.isEmpty || shift == null
              ? null
              : () => _checkout(cartLines, total),
        );

        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 1120) {
              final itemCount = cartLines.fold<int>(
                0,
                (sum, line) => sum + line.quantity,
              );
              return Stack(
                children: [
                  Positioned.fill(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        pagePadding,
                        pagePadding,
                        pagePadding,
                        112,
                      ),
                      child: content,
                    ),
                  ),
                  Positioned(
                    left: pagePadding,
                    right: pagePadding,
                    bottom: pagePadding,
                    child: SafeArea(
                      top: false,
                      child: _MobileCartBar(
                        itemCount: itemCount,
                        totalCents: total,
                        onOpen: () => _openCartSheet(
                          context,
                          byId: byId,
                          shiftAvailable: shift != null,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }
            return SingleChildScrollView(
              padding: EdgeInsets.all(pagePadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: content),
                  const SizedBox(width: AppSpacing.xl),
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.huge),
                    child: SizedBox(width: 380, child: cart),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openCartSheet(
    BuildContext pageContext, {
    required Map<int, Producto> byId,
    required bool shiftAvailable,
  }) {
    showModalBottomSheet<void>(
      context: pageContext,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) {
          final lines = _cart.entries
              .where((entry) => byId.containsKey(entry.key))
              .map(
                (entry) => (product: byId[entry.key]!, quantity: entry.value),
              )
              .toList(growable: false);
          final total = SaleRules.total(
            lines.map(
              (line) => SaleRules.subtotal(
                quantity: line.quantity,
                unitPrice: line.product.precio,
              ),
            ),
          );
          return SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.parchment.withValues(alpha: .35),
                      borderRadius: AppRadius.smAll,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _CartPanel(
                    lines: lines,
                    total: total,
                    saving: _saving,
                    onAdd: (product) {
                      _add(product);
                      setSheetState(() {});
                    },
                    onRemove: (product) {
                      _remove(product);
                      setSheetState(() {});
                    },
                    onClear: () {
                      setState(_cart.clear);
                      setSheetState(() {});
                    },
                    onCheckout: lines.isEmpty || !shiftAvailable
                        ? null
                        : () async {
                            await _checkout(lines, total);
                            if (sheetContext.mounted) {
                              Navigator.of(sheetContext).pop();
                            }
                          },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _add(Producto product) {
    final current = _cart[product.id] ?? 0;
    if (!product.esServicio && current >= product.stock) {
      _message('No hay más stock de ${product.nombre}.', error: true);
      return;
    }
    setState(() => _cart[product.id] = current + 1);
  }

  void _remove(Producto product) {
    final current = _cart[product.id] ?? 0;
    if (current <= 1) {
      setState(() => _cart.remove(product.id));
    } else {
      setState(() => _cart[product.id] = current - 1);
    }
  }

  Future<void> _checkout(
    List<({Producto product, int quantity})> lines,
    int total,
  ) async {
    final user = ref.read(authControllerProvider);
    if (user == null) return;
    setState(() => _saving = true);
    try {
      final sale = await ref.read(crearVentaProvider)(
        userId: user.id,
        lines: [
          for (final line in lines)
            LineaVenta(productoId: line.product.id, cantidad: line.quantity),
        ],
        at: ref.read(clockProvider).now(),
      );
      _cart.clear();
      _refresh();
      if (!mounted) return;
      final payment = await PaymentDialog.show(
        context,
        cuentaId: null,
        ventaId: sale.id,
        totalCents: sale.montoTotal,
        paidCents: 0,
        subjectLabel: 'Venta #${sale.id} · Mostrador',
      );
      if (!mounted) return;
      if (payment != null) {
        _refresh();
        _refreshCash();
        _message('Venta cobrada.');
      } else {
        _message('Venta generada. Queda pendiente en Caja.');
      }
    } catch (error) {
      _message(_errorMessage(error), error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _cancel(Venta sale) async {
    final reason = await _askReason(sale);
    if (reason == null || !mounted) return;
    final user = ref.read(authControllerProvider);
    if (user == null) return;
    try {
      await ref.read(anularVentaProvider)(
        saleId: sale.id,
        userId: user.id,
        reason: reason,
        at: ref.read(clockProvider).now(),
      );
      _refresh();
      _refreshCash();
      _message('Venta anulada y stock repuesto.');
    } catch (error) {
      _message(_errorMessage(error), error: true);
    }
  }

  Future<String?> _askReason(Venta sale) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Anular venta #${sale.id}'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Motivo'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Anular'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null || result.trim().isEmpty) return null;
    return result.trim();
  }

  void _refresh() {
    ref.invalidate(recentSalesProvider);
    ref.invalidate(pendingSalesProvider);
    ref.invalidate(productsProvider);
  }

  void _refreshCash() {
    ref.invalidate(pendingAccountsProvider);
    ref.invalidate(cashSummaryProvider);
    ref.invalidate(cashPaymentsProvider);
    ref.invalidate(cashMovementsProvider);
  }

  void _message(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? AppColors.red : AppColors.felt800,
      ),
    );
  }

  String _errorMessage(Object error) {
    return error is AppError
        ? error.message
        : 'No se pudo completar la operación.';
  }
}

class _MobileCartBar extends StatelessWidget {
  const _MobileCartBar({
    required this.itemCount,
    required this.totalCents,
    required this.onOpen,
  });

  final int itemCount;
  final int totalCents;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onOpen,
        borderRadius: AppRadius.lgAll,
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.lineStrong),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                offset: Offset(0, 10),
                blurRadius: 24,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.brassSoft,
                  borderRadius: AppRadius.smAll,
                ),
                child: const Icon(
                  Icons.receipt_long_outlined,
                  size: 18,
                  color: AppColors.brass,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'COMANDO',
                      style: AppTypography.textTheme.labelSmall?.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                    Text(
                      '$itemCount ${itemCount == 1 ? 'item' : 'items'}',
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                Money(totalCents).formatted,
                style: AppTypography.textTheme.titleLarge?.copyWith(
                  color: AppColors.ink,
                  fontFamily: AppTypography.fontMono,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.felt800,
                  borderRadius: AppRadius.smAll,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Ver',
                      style: AppTypography.textTheme.labelLarge?.copyWith(
                        color: AppColors.parchment,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    const Icon(
                      Icons.keyboard_arrow_up,
                      size: 17,
                      color: AppColors.parchment,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.ink,
        ),
        decoration: InputDecoration(
          hintText: 'Buscar producto...',
          hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(
            color: AppColors.muted,
          ),
          prefixIcon: const Icon(
            Icons.search,
            size: 18,
            color: AppColors.muted,
          ),
          filled: true,
          fillColor: AppColors.surface,
          contentPadding: EdgeInsets.zero,
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.line),
            borderRadius: AppRadius.smAll,
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.brass),
            borderRadius: AppRadius.smAll,
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.quantity,
    required this.onAdd,
  });

  final Producto product;
  final int quantity;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final stockLabel = product.esServicio
        ? 'Servicio'
        : '${product.stock} disponibles';
    return InkWell(
      onTap: onAdd,
      borderRadius: AppRadius.smAll,
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    product.nombre,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textTheme.titleMedium?.copyWith(
                      color: AppColors.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (quantity > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.brass,
                      borderRadius: AppRadius.xsAll,
                    ),
                    child: Text(
                      '$quantity',
                      style: AppTypography.textTheme.labelSmall?.copyWith(
                        color: AppColors.felt950,
                      ),
                    ),
                  ),
              ],
            ),
            const Spacer(),
            Text(
              Money(product.precio).formatted,
              style: AppTypography.textTheme.headlineMedium?.copyWith(
                color: AppColors.felt800,
                fontFamily: AppTypography.fontMono,
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    stockLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textTheme.bodySmall?.copyWith(
                      color: product.stock <= 0 && !product.esServicio
                          ? AppColors.red
                          : AppColors.muted,
                    ),
                  ),
                ),
                Container(
                  width: 26,
                  height: 26,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.brass,
                    borderRadius: AppRadius.smAll,
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 17,
                    color: AppColors.felt950,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CartPanel extends StatelessWidget {
  const _CartPanel({
    required this.lines,
    required this.total,
    required this.saving,
    required this.onAdd,
    required this.onRemove,
    required this.onClear,
    required this.onCheckout,
  });

  final List<({Producto product, int quantity})> lines;
  final int total;
  final bool saving;
  final ValueChanged<Producto> onAdd;
  final ValueChanged<Producto> onRemove;
  final VoidCallback onClear;
  final VoidCallback? onCheckout;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'COMANDA',
                  style: AppTypography.textTheme.labelSmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ),
              if (lines.isNotEmpty)
                TextButton(onPressed: onClear, child: const Text('Limpiar')),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final line in lines) ...[
            _CartLine(
              line: line,
              onAdd: () => onAdd(line.product),
              onRemove: () => onRemove(line.product),
            ),
            const Divider(color: AppColors.line),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Text(
                  'TOTAL',
                  style: AppTypography.textTheme.labelSmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ),
              Text(
                Money(total).formatted,
                style: AppTypography.textTheme.headlineLarge?.copyWith(
                  color: AppColors.ink,
                  fontFamily: AppTypography.fontMono,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: saving ? 'Procesando...' : 'Cobrar venta',
              icon: Icons.point_of_sale,
              onPressed: saving ? null : onCheckout,
            ),
          ),
        ],
      ),
    );
  }
}

class _CartLine extends StatelessWidget {
  const _CartLine({
    required this.line,
    required this.onAdd,
    required this.onRemove,
  });

  final ({Producto product, int quantity}) line;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.product.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.textTheme.bodyMedium?.copyWith(
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  Money(
                    SaleRules.subtotal(
                      quantity: line.quantity,
                      unitPrice: line.product.precio,
                    ),
                  ).formatted,
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.remove_circle_outline, size: 18),
          ),
          Text(
            '${line.quantity}',
            style: AppTypography.textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          IconButton(
            onPressed: onAdd,
            icon: const Icon(Icons.add_circle_outline, size: 18),
          ),
        ],
      ),
    );
  }
}

class _RecentSaleRow extends StatelessWidget {
  const _RecentSaleRow({required this.sale, required this.onCancel});

  final Venta sale;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Venta #${sale.id} · ${sale.items.fold<int>(0, (sum, item) => sum + item.cantidad)} items',
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.inkSoft,
              ),
            ),
          ),
          Text(
            Money(sale.montoTotal).formatted,
            style: AppTypography.textTheme.titleMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(
            sale.estado.name.toUpperCase(),
            style: AppTypography.textTheme.bodySmall?.copyWith(
              color: sale.estado.name == 'anulada'
                  ? AppColors.red
                  : AppColors.muted,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (onCancel != null) ...[
            const SizedBox(width: AppSpacing.sm),
            TextButton(onPressed: onCancel, child: const Text('Anular')),
          ],
        ],
      ),
    );
  }
}
