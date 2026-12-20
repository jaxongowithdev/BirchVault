// BirchVault - Riverpod Providers
import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../database/rental_database.dart';
import 'demo_data_service.dart';

final databaseProvider = Provider<RentalDatabase>((ref) {
  final database = RentalDatabase();
  unawaited(_loadSampleYard(database));
  ref.onDispose(() => database.close());
  return database;
});

Future<void> _loadSampleYard(RentalDatabase database) async {
  final directory = await getApplicationDocumentsDirectory();
  final marker = File(p.join(directory.path, 'birchvault_keep_empty'));
  if (await marker.exists()) return;
  final existing = await database.getAllEquipment();
  if (existing.isNotEmpty) return;
  await DemoDataService(database).loadDemoData();
}

final settingsProvider = StreamProvider<AppSetting>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.appSettings).watchSingle();
});

final equipmentListProvider = StreamProvider<List<EquipmentData>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.equipment).watch();
});

final categoriesProvider = StreamProvider<List<EquipmentCategory>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.equipmentCategories).watch();
});

final customersListProvider = StreamProvider<List<Customer>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.customers).watch();
});

final rentalOrdersProvider = StreamProvider<List<RentalOrder>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.rentalOrders).watch();
});

final selectedEquipmentProvider = StateProvider<int?>((ref) => null);

final selectedCustomerProvider = StateProvider<int?>((ref) => null);

final selectedRentalProvider = StateProvider<int?>((ref) => null);

final navigationIndexProvider = StateProvider<int>((ref) => 0);
