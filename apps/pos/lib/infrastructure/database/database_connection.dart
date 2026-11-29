import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pos/core/config/app_config.dart';

Future<String> localDatabasePath() async {
  final directory = await getApplicationSupportDirectory();
  return p.join(directory.path, AppConfig.databaseName);
}

void _configureDatabase(dynamic database) {
  database.execute('PRAGMA foreign_keys = ON');
  database.execute('PRAGMA journal_mode = WAL');
  database.execute('PRAGMA busy_timeout = 5000');
}

QueryExecutor openLocalDatabaseConnection() {
  return LazyDatabase(() async {
    final file = File(await localDatabasePath());
    return NativeDatabase.createInBackground(file, setup: _configureDatabase);
  });
}

QueryExecutor openInMemoryDatabaseConnection() {
  return NativeDatabase.memory(setup: _configureDatabase);
}
