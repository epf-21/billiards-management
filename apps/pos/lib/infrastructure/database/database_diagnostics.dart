class DatabaseDiagnostics {
  const DatabaseDiagnostics({
    required this.path,
    required this.schemaVersion,
    required this.userVersion,
    required this.tableCount,
    required this.tableNames,
  });

  final String path;
  final int schemaVersion;
  final int userVersion;
  final int tableCount;
  final List<String> tableNames;
}
