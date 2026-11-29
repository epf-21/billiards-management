abstract final class AppConfig {
  static const appName = 'Salón 8';
  static const businessName = 'Salón 8';
  static const currencyCode = 'BOB';
  static const currencySymbol = 'Bs';
  static const locale = 'es_BO';
  static const timezone = 'America/La_Paz';
  static const databaseName = 'billiards.sqlite';
  static const schemaVersion = 1;
  static const ticketHeader = 'Salón 8';
  static const ticketFooter = 'Gracias por su visita';

  static String formatMoney(int cents) {
    final absolute = cents.abs();
    final units = absolute ~/ 100;
    final fraction = (absolute % 100).toString().padLeft(2, '0');
    final sign = cents < 0 ? '-' : '';
    return '$sign$currencySymbol $units.$fraction';
  }
}
