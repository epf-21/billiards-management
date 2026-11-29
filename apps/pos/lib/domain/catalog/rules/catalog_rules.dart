import 'package:pos/core/errors/app_error.dart';

abstract final class CatalogRules {
  static void validateTarifa({
    required String nombre,
    required int precioHora,
  }) {
    if (nombre.trim().isEmpty) {
      throw const ValidationError('El nombre de la tarifa es obligatorio.');
    }
    if (precioHora <= 0) {
      throw const ValidationError(
        'El precio por hora debe ser mayor que cero.',
      );
    }
  }

  static void validateMesa({required String nombre, required int tarifaId}) {
    if (nombre.trim().isEmpty) {
      throw const ValidationError('El nombre de la mesa es obligatorio.');
    }
    if (tarifaId <= 0) {
      throw const ValidationError('Selecciona una tarifa válida.');
    }
  }

  static void validateCategoria(String nombre) {
    if (nombre.trim().isEmpty) {
      throw const ValidationError('El nombre de la categoría es obligatorio.');
    }
  }

  static void validateProducto({
    required String nombre,
    required int categoriaId,
    required int precio,
    required int stock,
  }) {
    if (nombre.trim().isEmpty) {
      throw const ValidationError('El nombre del producto es obligatorio.');
    }
    if (categoriaId <= 0) {
      throw const ValidationError('Selecciona una categoría válida.');
    }
    if (precio <= 0) {
      throw const ValidationError('El precio debe ser mayor que cero.');
    }
    if (stock < 0) {
      throw const ValidationError('El stock no puede ser negativo.');
    }
  }
}
