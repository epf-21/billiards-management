import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos/application/history/usecases/cargar_historial.dart';
import 'package:pos/domain/history/entities/history_filter.dart';
import 'package:pos/domain/history/entities/history_result.dart';
import 'package:pos/domain/history/repositories/history_repository.dart';
import 'package:pos/infrastructure/database/database_providers.dart';
import 'package:pos/infrastructure/history/repositories/history_repository_impl.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  final database = ref.watch(databaseProvider).requireValue;
  return HistoryRepositoryImpl(database);
});

final cargarHistorialProvider = Provider<CargarHistorial>((ref) {
  return CargarHistorial(ref.watch(historyRepositoryProvider));
});

final historyProvider = FutureProvider.autoDispose
    .family<HistoryResult, HistoryFilter>((ref, filter) {
      return ref.watch(cargarHistorialProvider)(filter);
    });
