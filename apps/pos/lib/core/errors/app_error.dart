class AppError implements Exception {
  const AppError({required this.code, required this.message, this.cause});

  final String code;
  final String message;
  final Object? cause;

  @override
  String toString() => 'AppError($code): $message';
}

class ValidationError extends AppError {
  const ValidationError(String message)
    : super(code: 'validation_error', message: message);
}

class NotFoundError extends AppError {
  const NotFoundError(String message)
    : super(code: 'not_found', message: message);
}

class ConflictError extends AppError {
  const ConflictError(String message)
    : super(code: 'conflict', message: message);
}
