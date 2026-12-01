import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/catalog/widgets/category_form.dart';
import 'package:pos/presentation/catalog/widgets/product_form.dart';
import 'package:pos/presentation/catalog/widgets/rate_form.dart';
import 'package:pos/presentation/catalog/widgets/table_form.dart';
import 'package:pos/presentation/shared/widgets/app_button.dart';
import 'package:pos/presentation/shared/widgets/app_card.dart';
import 'package:pos/presentation/shared/widgets/app_empty_state.dart';
import 'package:pos/presentation/shared/widgets/app_page_header.dart';
import 'package:pos/presentation/shared/widgets/app_status_badge.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({required this.isAdmin, super.key});

  final bool isAdmin;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    return DefaultTabController(
      length: 4,
      child: Padding(
        padding: EdgeInsets.all(narrow ? AppSpacing.lg : AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppPageHeader(
              title: 'Productos',
              subtitle: 'Catálogo local de productos, tarifas y mesas.',
            ),
            const SizedBox(height: AppSpacing.lg),
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: AppColors.ink,
              unselectedLabelColor: AppColors.muted,
              indicatorColor: AppColors.brass,
              dividerColor: AppColors.line,
              tabs: const [
                Tab(text: 'Productos'),
                Tab(text: 'Categorías'),
                Tab(text: 'Tarifas'),
                Tab(text: 'Mesas'),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: TabBarView(
                children: [
                  _ProductsTab(isAdmin: isAdmin),
                  _CategoriesTab(isAdmin: isAdmin),
                  _RatesTab(isAdmin: isAdmin),
                  _TablesTab(isAdmin: isAdmin),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductsTab extends ConsumerWidget {
  const _ProductsTab({required this.isAdmin});

  final bool isAdmin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);
    final categories = ref.watch(categoriesProvider).valueOrNull ?? const [];
    return products.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudo cargar el catálogo',
        message: error.toString(),
        icon: Icons.inventory_2_outlined,
      ),
      data: (items) => _CatalogList(
        addLabel: 'Nuevo producto',
        onAdd: isAdmin
            ? () async {
                final saved = await ProductForm.show(context);
                if (saved == true) ref.invalidate(productsProvider);
              }
            : null,
        emptyTitle: 'Sin productos',
        emptyMessage: 'Agrega el primer producto del catálogo.',
        children: items
            .map((product) {
              final category = categories.where(
                (category) => category.id == product.categoriaId,
              );
              return _CatalogRow(
                title: product.nombre,
                subtitle:
                    '${category.isEmpty ? 'Sin categoría' : category.first.nombre} · Stock ${product.stock}${product.esServicio ? ' · Servicio' : ''}',
                value: Money(product.precio).formatted,
                active: product.activo,
                onEdit: isAdmin
                    ? () async {
                        final saved = await ProductForm.show(
                          context,
                          existing: product,
                        );
                        if (saved == true) ref.invalidate(productsProvider);
                      }
                    : null,
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _CategoriesTab extends ConsumerWidget {
  const _CategoriesTab({required this.isAdmin});

  final bool isAdmin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    return categories.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudieron cargar las categorías',
        message: error.toString(),
        icon: Icons.category_outlined,
      ),
      data: (items) => _CatalogList(
        addLabel: 'Nueva categoría',
        onAdd: isAdmin
            ? () async {
                final saved = await CategoryForm.show(context);
                if (saved == true) ref.invalidate(categoriesProvider);
              }
            : null,
        emptyTitle: 'Sin categorías',
        emptyMessage: 'Crea una categoría para ordenar productos.',
        children: items
            .map((category) {
              return _CatalogRow(
                title: category.nombre,
                subtitle: 'Categoría de productos',
                value: '',
                active: true,
                onEdit: isAdmin
                    ? () async {
                        final saved = await CategoryForm.show(
                          context,
                          existing: category,
                        );
                        if (saved == true) ref.invalidate(categoriesProvider);
                      }
                    : null,
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _RatesTab extends ConsumerWidget {
  const _RatesTab({required this.isAdmin});

  final bool isAdmin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rates = ref.watch(ratesProvider);
    return rates.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudieron cargar las tarifas',
        message: error.toString(),
        icon: Icons.sell_outlined,
      ),
      data: (items) => _CatalogList(
        addLabel: 'Nueva tarifa',
        onAdd: isAdmin
            ? () async {
                final saved = await RateForm.show(context);
                if (saved == true) {
                  ref.invalidate(ratesProvider);
                  ref.invalidate(tablesProvider);
                }
              }
            : null,
        emptyTitle: 'Sin tarifas',
        emptyMessage: 'Crea la primera tarifa por hora.',
        children: items
            .map((rate) {
              return _CatalogRow(
                title: rate.nombre,
                subtitle: 'Precio por hora',
                value: Money(rate.precioHora).formatted,
                active: rate.activa,
                onEdit: isAdmin
                    ? () async {
                        final saved = await RateForm.show(
                          context,
                          existing: rate,
                        );
                        if (saved == true) {
                          ref.invalidate(ratesProvider);
                          ref.invalidate(tablesProvider);
                        }
                      }
                    : null,
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _TablesTab extends ConsumerWidget {
  const _TablesTab({required this.isAdmin});

  final bool isAdmin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tables = ref.watch(tablesProvider);
    final rates = ref.watch(ratesProvider).valueOrNull ?? const [];
    return tables.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => AppEmptyState(
        title: 'No se pudieron cargar las mesas',
        message: error.toString(),
        icon: Icons.table_restaurant_outlined,
      ),
      data: (items) => _CatalogList(
        addLabel: 'Nueva mesa',
        onAdd: isAdmin
            ? () async {
                final saved = await TableForm.show(context);
                if (saved == true) ref.invalidate(tablesProvider);
              }
            : null,
        emptyTitle: 'Sin mesas',
        emptyMessage: 'Configura la primera mesa del salón.',
        children: items
            .map((table) {
              final rate = rates.where((rate) => rate.id == table.tarifaId);
              return _CatalogRow(
                title: table.nombre,
                subtitle: rate.isEmpty ? 'Sin tarifa' : rate.first.nombre,
                value: table.estado.label,
                active: table.activa,
                onEdit: isAdmin
                    ? () async {
                        final saved = await TableForm.show(
                          context,
                          existing: table,
                        );
                        if (saved == true) ref.invalidate(tablesProvider);
                      }
                    : null,
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _CatalogList extends StatelessWidget {
  const _CatalogList({
    required this.addLabel,
    required this.onAdd,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.children,
  });

  final String addLabel;
  final VoidCallback? onAdd;
  final String emptyTitle;
  final String emptyMessage;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (onAdd != null)
          Align(
            alignment: Alignment.centerRight,
            child: AppButton(
              label: addLabel,
              icon: Icons.add,
              onPressed: onAdd,
            ),
          ),
        if (onAdd != null) const SizedBox(height: AppSpacing.md),
        Expanded(
          child: AppCard(
            padding: EdgeInsets.zero,
            child: children.isEmpty
                ? AppEmptyState(
                    title: emptyTitle,
                    message: emptyMessage,
                    icon: Icons.inbox_outlined,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    itemCount: children.length,
                    separatorBuilder: (_, _) =>
                        const Divider(height: 1, color: AppColors.line),
                    itemBuilder: (_, index) => children[index],
                  ),
          ),
        ),
      ],
    );
  }
}

class _CatalogRow extends StatelessWidget {
  const _CatalogRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.active,
    required this.onEdit,
  });

  final String title;
  final String subtitle;
  final String value;
  final bool active;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.textTheme.titleMedium?.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppStatusBadge(
                      label: active ? 'Activo' : 'Inactivo',
                      color: active ? AppColors.green : AppColors.muted,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: AppTypography.textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          if (value.isNotEmpty)
            Text(
              value,
              style: AppTypography.textTheme.labelMedium?.copyWith(
                color: AppColors.ink,
              ),
            ),
          if (onEdit != null) ...[
            const SizedBox(width: AppSpacing.md),
            IconButton(
              tooltip: 'Editar',
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined, size: 17),
              color: AppColors.inkSoft,
            ),
          ],
        ],
      ),
    );
  }
}
