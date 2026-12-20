// BirchVault - Database Layer using Drift
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'rental_database.g.dart';

// Equipment Categories Table
class EquipmentCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// Equipment Table
class Equipment extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get assetCode => text().unique().withLength(min: 1, max: 50)();
  TextColumn get serialNumber => text().nullable().withLength(max: 100)();
  IntColumn get categoryId => integer().references(EquipmentCategories, #id)();
  TextColumn get brand => text().nullable().withLength(max: 100)();
  TextColumn get model => text().nullable().withLength(max: 100)();
  TextColumn get description => text().nullable()();
  IntColumn get totalQuantity => integer().withDefault(const Constant(1))();
  RealColumn get rentalPrice => real().withDefault(const Constant(0.0))();
  TextColumn get pricingUnit => text().withDefault(const Constant('day'))();
  RealColumn get depositAmount => real().withDefault(const Constant(0.0))();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  TextColumn get storageLocation => text().nullable().withLength(max: 200)();
  TextColumn get condition => text().withDefault(const Constant('good'))();
  TextColumn get photoPath => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('available'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Customers Table
class Customers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get phoneNumber => text().withLength(min: 1, max: 50)();
  TextColumn get email => text().nullable().withLength(max: 100)();
  TextColumn get address => text().nullable()();
  TextColumn get identificationReference => text().nullable().withLength(max: 100)();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Rental Orders Table
class RentalOrders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get orderNumber => text().unique().withLength(min: 1, max: 50)();
  IntColumn get customerId => integer().references(Customers, #id)();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get expectedReturnDate => dateTime()();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  RealColumn get estimatedRentalCharge => real().withDefault(const Constant(0.0))();
  RealColumn get totalDeposit => real().withDefault(const Constant(0.0))();
  RealColumn get discount => real().withDefault(const Constant(0.0))();
  TextColumn get currencyCode => text().withDefault(const Constant('USD'))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Rental Items Table
class RentalItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get rentalOrderId => integer().references(RentalOrders, #id, onDelete: KeyAction.cascade)();
  IntColumn get equipmentId => integer().references(Equipment, #id)();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  IntColumn get returnedQuantity => integer().withDefault(const Constant(0))();
  RealColumn get rentalPriceSnapshot => real()();
  TextColumn get pricingUnitSnapshot => text()();
  RealColumn get depositSnapshot => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// Handover Records Table
class HandoverRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get rentalOrderId => integer().references(RentalOrders, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get handoverDate => dateTime()();
  TextColumn get condition => text()();
  TextColumn get accessories => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// Return Records Table
class ReturnRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get rentalOrderId => integer().references(RentalOrders, #id, onDelete: KeyAction.cascade)();
  IntColumn get rentalItemId => integer().references(RentalItems, #id, onDelete: KeyAction.cascade)();
  IntColumn get returnedQuantity => integer()();
  DateTimeColumn get returnDate => dateTime()();
  TextColumn get condition => text()();
  TextColumn get damageDescription => text().nullable()();
  TextColumn get missingAccessories => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// Financial Transactions Table
class FinancialTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get rentalOrderId => integer().references(RentalOrders, #id, onDelete: KeyAction.cascade)();
  TextColumn get transactionType => text()();
  RealColumn get amount => real()();
  DateTimeColumn get transactionDate => dateTime()();
  TextColumn get paymentMethod => text().nullable()();
  TextColumn get reference => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// App Settings Table
class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get businessName => text().withDefault(const Constant('BirchVault Studio'))();
  TextColumn get businessPhone => text().nullable()();
  TextColumn get businessEmail => text().nullable()();
  TextColumn get currencyCode => text().withDefault(const Constant('USD'))();
  IntColumn get defaultReminderDays => integer().withDefault(const Constant(1))();
  BoolColumn get notificationEnabled => boolean().withDefault(const Constant(false))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
}

// Database Class
@DriftDatabase(tables: [
  EquipmentCategories,
  Equipment,
  Customers,
  RentalOrders,
  RentalItems,
  HandoverRecords,
  ReturnRecords,
  FinancialTransactions,
  AppSettings,
])
class RentalDatabase extends _$RentalDatabase {
  RentalDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await _seedDefaultData();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle migrations in future versions
      },
    );
  }

  Future<void> _seedDefaultData() async {
    // Insert default categories
    const defaultCategories = [
      'Sap',
      'Birch',
      'Leaf',
      'Twig',
      'Catkin',
      'Heart',
      'Root',
      'Other Birches',
    ];

    for (final categoryName in defaultCategories) {
      await into(equipmentCategories).insert(
        EquipmentCategoriesCompanion.insert(
          name: categoryName,
          isCustom: const Value(false),
        ),
      );
    }

    // Insert default settings
    await into(appSettings).insert(
      AppSettingsCompanion.insert(),
    );
  }

  // Equipment Category Queries
  Future<List<EquipmentCategory>> getAllCategories() {
    return select(equipmentCategories).get();
  }

  Future<int> addCategory(String name, {bool isCustom = true}) {
    return into(equipmentCategories).insert(
      EquipmentCategoriesCompanion.insert(
        name: name,
        isCustom: Value(isCustom),
      ),
    );
  }

  // Equipment Queries
  Future<List<EquipmentData>> getAllEquipment() {
    return select(equipment).get();
  }

  Future<EquipmentData?> getEquipmentById(int id) {
    return (select(equipment)..where((e) => e.id.equals(id))).getSingleOrNull();
  }

  Future<int> addEquipment(EquipmentCompanion entry) {
    return into(equipment).insert(entry);
  }

  Future<int> updateEquipment(EquipmentCompanion entry) {
    return (update(equipment)..where((e) => e.id.equals(entry.id.value))).write(entry);
  }

  Future<int> deleteEquipment(int id) {
    return (delete(equipment)..where((e) => e.id.equals(id))).go();
  }

  // Customer Queries
  Future<List<Customer>> getAllCustomers() {
    return select(customers).get();
  }

  Future<Customer?> getCustomerById(int id) {
    return (select(customers)..where((c) => c.id.equals(id))).getSingleOrNull();
  }

  Future<int> addCustomer(CustomersCompanion entry) {
    return into(customers).insert(entry);
  }

  Future<int> updateCustomer(CustomersCompanion entry) {
    return (update(customers)..where((c) => c.id.equals(entry.id.value))).write(entry);
  }

  Future<int> deleteCustomer(int id) {
    return (delete(customers)..where((c) => c.id.equals(id))).go();
  }

  // Rental Order Queries
  Future<List<RentalOrder>> getAllRentalOrders() {
    return select(rentalOrders).get();
  }

  Future<RentalOrder?> getRentalOrderById(int id) {
    return (select(rentalOrders)..where((r) => r.id.equals(id))).getSingleOrNull();
  }

  Future<int> addRentalOrder(RentalOrdersCompanion entry) {
    return into(rentalOrders).insert(entry);
  }

  Future<int> updateRentalOrder(RentalOrdersCompanion entry) {
    return (update(rentalOrders)..where((r) => r.id.equals(entry.id.value))).write(entry);
  }

  // Rental Item Queries
  Future<List<RentalItem>> getAllRentalItems() {
    return select(rentalItems).get();
  }

  Future<List<RentalItem>> getRentalItemsByOrderId(int orderId) {
    return (select(rentalItems)..where((ri) => ri.rentalOrderId.equals(orderId))).get();
  }

  Future<int> addRentalItem(RentalItemsCompanion entry) {
    return into(rentalItems).insert(entry);
  }

  Future<int> updateRentalItem(RentalItemsCompanion entry) {
    return (update(rentalItems)..where((ri) => ri.id.equals(entry.id.value))).write(entry);
  }

  // Handover Record Queries
  Future<HandoverRecord?> getHandoverByOrderId(int orderId) {
    return (select(handoverRecords)..where((h) => h.rentalOrderId.equals(orderId))).getSingleOrNull();
  }

  Future<int> addHandoverRecord(HandoverRecordsCompanion entry) {
    return into(handoverRecords).insert(entry);
  }

  // Return Record Queries
  Future<List<ReturnRecord>> getReturnsByOrderId(int orderId) {
    return (select(returnRecords)..where((r) => r.rentalOrderId.equals(orderId))).get();
  }

  Future<int> addReturnRecord(ReturnRecordsCompanion entry) {
    return into(returnRecords).insert(entry);
  }

  // Financial Transaction Queries
  Future<List<FinancialTransaction>> getTransactionsByOrderId(int orderId) {
    return (select(financialTransactions)..where((ft) => ft.rentalOrderId.equals(orderId))).get();
  }

  Future<int> addTransaction(FinancialTransactionsCompanion entry) {
    return into(financialTransactions).insert(entry);
  }

  // Settings Queries
  Future<AppSetting> getSettings() async {
    final result = await select(appSettings).getSingleOrNull();
    if (result == null) {
      await into(appSettings).insert(AppSettingsCompanion.insert());
      return await select(appSettings).getSingle();
    }
    return result;
  }

  Future<int> updateSettings(AppSettingsCompanion entry) {
    return (update(appSettings)..where((s) => s.id.equals(entry.id.value))).write(entry);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'birchvault.db'));
    return NativeDatabase(file);
  });
}
