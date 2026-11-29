import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/money/money.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/producto.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/shared/widgets/app_dropdown_field.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class ProductForm {
  static Future<bool?> show(BuildContext context, {Producto? existing}) {
    return showDialog<bool>(
      context: context,
      builder: (_) => _ProductFormDialog(existing: existing),
    );
  }
}

class _ProductFormDialog extends ConsumerStatefulWidget {
  const _ProductFormDialog({this.existing});

  final Producto? existing;

  @override
  ConsumerState<_ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends ConsumerState<_ProductFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _price;
  late final TextEditingController _stock;
  int? _categoryId;
  late bool _service;
  late bool _active;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.nombre ?? '');
    _price = TextEditingController(
      text: widget.existing == null
          ? ''
          : Money(widget.existing!.precio).formatted.replaceFirst('Bs ', ''),
    );
    _stock = TextEditingController(text: '${widget.existing?.stock ?? 0}');
    _categoryId = widget.existing?.categoriaId;
    _service = widget.existing?.esServicio ?? false;
    _active = widget.existing?.activo ?? true;
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _stock.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final price = Money.tryParse(_price.text);
    final stock = int.tryParse(_stock.text);
    if (_categoryId == null) {
      setState(() => _error = 'Selecciona una categoría.');
      return;
    }
    if (price == null || stock == null || stock < 0) {
      setState(() => _error = 'Revisa el precio y el stock.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final draft = ProductoDraft(
        categoriaId: _categoryId!,
        nombre: _name.text,
        precio: price.cents,
        stock: stock,
        esServicio: _service,
        activo: _active,
      );
      if (widget.existing == null) {
        await ref.read(createProductProvider)(draft);
      } else {
        await ref.read(updateProductProvider)(widget.existing!.id, draft);
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error is AppError ? error.message : 'No se pudo guardar.';
        });
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider).valueOrNull ?? const [];
    return AppFormDialog(
      title: widget.existing == null ? 'Nuevo producto' : 'Editar producto',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _save,
      child: Column(
        children: [
          AppTextField(
            controller: _name,
            label: 'Nombre',
            hint: 'Coca-Cola 350 ml',
            autofocus: true,
          ),
          const SizedBox(height: AppSpacing.md),
          if (categories.isEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Primero crea una categoría.',
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.red,
                ),
              ),
            )
          else
            AppDropdownField<int>(
              label: 'Categoría',
              value: _categoryId,
              items: categories.map((category) => category.id).toList(),
              itemLabel: (id) =>
                  categories.firstWhere((category) => category.id == id).nombre,
              onChanged: (value) => setState(() => _categoryId = value),
            ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppTextField(
                  controller: _price,
                  label: 'Precio',
                  hint: '3.00',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppTextField(
                  controller: _stock,
                  label: 'Stock',
                  hint: '0',
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Es servicio',
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.ink,
              ),
            ),
            value: _service,
            activeThumbColor: AppColors.brass,
            onChanged: (value) => setState(() => _service = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Activo',
              style: AppTypography.textTheme.bodyMedium?.copyWith(
                color: AppColors.ink,
              ),
            ),
            value: _active,
            activeThumbColor: AppColors.brass,
            onChanged: (value) => setState(() => _active = value),
          ),
          if (_error != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                _error!,
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.red,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
