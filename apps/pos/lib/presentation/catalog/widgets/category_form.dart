import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/core/errors/app_error.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_spacing.dart';
import 'package:pos/core/theme/app_typography.dart';
import 'package:pos/domain/catalog/entities/categoria_producto.dart';
import 'package:pos/presentation/catalog/providers/catalog_providers.dart';
import 'package:pos/presentation/shared/widgets/app_form_dialog.dart';
import 'package:pos/presentation/shared/widgets/app_text_field.dart';

class CategoryForm {
  static Future<bool?> show(
    BuildContext context, {
    CategoriaProducto? existing,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => _CategoryFormDialog(existing: existing),
    );
  }
}

class _CategoryFormDialog extends ConsumerStatefulWidget {
  const _CategoryFormDialog({this.existing});

  final CategoriaProducto? existing;

  @override
  ConsumerState<_CategoryFormDialog> createState() =>
      _CategoryFormDialogState();
}

class _CategoryFormDialogState extends ConsumerState<_CategoryFormDialog> {
  late final TextEditingController _name;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.nombre ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      if (widget.existing == null) {
        await ref.read(createCategoryProvider)(_name.text);
      } else {
        await ref.read(updateCategoryProvider)(widget.existing!.id, _name.text);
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
    return AppFormDialog(
      title: widget.existing == null ? 'Nueva categoría' : 'Editar categoría',
      saving: _saving,
      onCancel: () => Navigator.of(context).pop(),
      onSave: _save,
      child: Column(
        children: [
          AppTextField(
            controller: _name,
            label: 'Nombre',
            hint: 'Bebidas',
            autofocus: true,
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.sm),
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
        ],
      ),
    );
  }
}
