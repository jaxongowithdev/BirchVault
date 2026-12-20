// BirchVault - Backup & Restore Rest
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:drift/drift.dart';
import '../database/rental_database.dart';

class BackupService {
  final RentalDatabase database;

  BackupService(this.database);

  /// Create a backup of all data
  Future<Map<String, dynamic>> createBackup() async {
    final equipment = await database.getAllEquipment();
    final categories = await database.getAllCategories();
    final customers = await database.getAllCustomers();
    final rentalOrders = await database.getAllRentalOrders();

    // Get rental items for each order
    final Map<int, List<Map<String, dynamic>>> rentalItemsByOrder = {};
    for (final order in rentalOrders) {
      final items = await database.getRentalItemsByOrderId(order.id);
      rentalItemsByOrder[order.id] = items.map((item) => _rentalItemToMap(item)).toList();
    }

    // Get handover records
    final Map<int, Map<String, dynamic>?> handoverByOrder = {};
    for (final order in rentalOrders) {
      final handover = await database.getHandoverByOrderId(order.id);
      if (handover != null) {
        handoverByOrder[order.id] = _handoverToMap(handover);
      }
    }

    // Get return records
    final Map<int, List<Map<String, dynamic>>> returnsByOrder = {};
    for (final order in rentalOrders) {
      final returns = await database.getReturnsByOrderId(order.id);
      returnsByOrder[order.id] = returns.map((ret) => _returnToMap(ret)).toList();
    }

    // Get financial transactions
    final Map<int, List<Map<String, dynamic>>> transactionsByOrder = {};
    for (final order in rentalOrders) {
      final transactions = await database.getTransactionsByOrderId(order.id);
      transactionsByOrder[order.id] = transactions.map((t) => _transactionToMap(t)).toList();
    }

    final settings = await database.getSettings();

    return {
      'version': '1.0.0',
      'created_at': DateTime.now().toIso8601String(),
      'categories': categories.map((c) => _categoryToMap(c)).toList(),
      'equipment': equipment.map((e) => _equipmentToMap(e)).toList(),
      'customers': customers.map((c) => _customerToMap(c)).toList(),
      'rental_orders': rentalOrders.map((r) => {
        ..._rentalOrderToMap(r),
        'items': rentalItemsByOrder[r.id] ?? [],
        'handover': handoverByOrder[r.id],
        'returns': returnsByOrder[r.id] ?? [],
        'transactions': transactionsByOrder[r.id] ?? [],
      }).toList(),
      'settings': _settingsToMap(settings),
    };
  }

  /// Export backup to JSON file and share
  Future<void> exportBackup() async {
    final backup = await createBackup();
    final jsonString = const JsonEncoder.withIndent('  ').convert(backup);

    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-').split('.')[0];
    final filePath = '${directory.path}/birchvault_backup_$timestamp.json';

    final file = File(filePath);
    await file.writeAsString(jsonString);

    // Share the file
    await Share.shareXFiles([XFile(filePath)], text: 'BirchVault Backup');
  }

  /// Restore data from backup
  Future<void> restoreBackup(Map<String, dynamic> backup) async {
    // Validate backup
    if (backup['version'] == null || backup['categories'] == null) {
      throw Exception('Invalid backup file format');
    }

    // Clear existing data first (optional - could be made configurable)
    // For now, we'll append data

    // Restore categories (skip existing)
    final existingCats = await database.getAllCategories();
    final existingCatNames = existingCats.map((c) => c.name).toSet();

    for (final cat in (backup['categories'] as List)) {
      if (!existingCatNames.contains(cat['name']) && cat['is_custom'] == true) {
        await database.addCategory(cat['name'] as String, isCustom: true);
      }
    }

    // Restore equipment
    final idMapping = <String, Map<int, int>>{}; // Maps old IDs to new IDs
    idMapping['equipment'] = {};

    for (final equip in (backup['equipment'] as List)) {
      final oldId = equip['id'] as int;
      final newId = await database.into(database.equipment).insert(
        EquipmentCompanion.insert(
          name: equip['name'],
          assetCode: equip['asset_code'],
          serialNumber: equip['serial_number'] != null ? Value(equip['serial_number']) : const Value(null),
          categoryId: equip['category_id'],
          brand: equip['brand'] != null ? Value(equip['brand']) : const Value(null),
          model: equip['model'] != null ? Value(equip['model']) : const Value(null),
          description: equip['description'] != null ? Value(equip['description']) : const Value(null),
          totalQuantity: Value(equip['total_quantity']),
          rentalPrice: Value(equip['rental_price'].toDouble()),
          pricingUnit: Value(equip['pricing_unit']),
          depositAmount: Value(equip['deposit_amount'].toDouble()),
          purchaseDate: equip['purchase_date'] != null ? Value(DateTime.parse(equip['purchase_date'])) : const Value(null),
          storageLocation: equip['storage_location'] != null ? Value(equip['storage_location']) : const Value(null),
          condition: Value(equip['condition']),
          photoPath: const Value(null),
          status: Value(equip['status']),
          notes: equip['notes'] != null ? Value(equip['notes']) : const Value(null),
        ),
      );
      idMapping['equipment']![oldId] = newId;
    }

    // Restore customers
    idMapping['customers'] = {};
    for (final cust in (backup['customers'] as List)) {
      final oldId = cust['id'] as int;
      final newId = await database.into(database.customers).insert(
        CustomersCompanion.insert(
          name: cust['name'],
          phoneNumber: cust['phone_number'],
          email: cust['email'] != null ? Value(cust['email']) : const Value(null),
          address: cust['address'] != null ? Value(cust['address']) : const Value(null),
          identificationReference: cust['identification_reference'] != null ? Value(cust['identification_reference']) : const Value(null),
          notes: cust['notes'] != null ? Value(cust['notes']) : const Value(null),
        ),
      );
      idMapping['customers']![oldId] = newId;
    }

    // Restore rental orders with items, handovers, returns, and transactions
    for (final order in (backup['rental_orders'] as List)) {
      final newOrderId = await database.into(database.rentalOrders).insert(
        RentalOrdersCompanion.insert(
          orderNumber: order['order_number'],
          customerId: idMapping['customers']![order['customer_id']]!,
          startDate: DateTime.parse(order['start_date']),
          expectedReturnDate: DateTime.parse(order['expected_return_date']),
          status: Value(order['status']),
          estimatedRentalCharge: Value(order['estimated_rental_charge'].toDouble()),
          totalDeposit: Value(order['total_deposit'].toDouble()),
          discount: Value(order['discount'].toDouble()),
          currencyCode: Value(order['currency_code']),
          notes: order['notes'] != null ? Value(order['notes']) : const Value(null),
        ),
      );

      // Restore items
      for (final item in (order['items'] as List)) {
        await database.into(database.rentalItems).insert(
          RentalItemsCompanion.insert(
            rentalOrderId: newOrderId,
            equipmentId: idMapping['equipment']![item['equipment_id']]!,
            quantity: Value(item['quantity']),
            returnedQuantity: Value(item['returned_quantity']),
            rentalPriceSnapshot: item['rental_price_snapshot'].toDouble(),
            pricingUnitSnapshot: item['pricing_unit_snapshot'],
            depositSnapshot: item['deposit_snapshot'].toDouble(),
          ),
        );
      }

      // Restore handover if exists
      if (order['handover'] != null) {
        final handover = order['handover'];
        await database.into(database.handoverRecords).insert(
          HandoverRecordsCompanion.insert(
            rentalOrderId: newOrderId,
            handoverDate: DateTime.parse(handover['handover_date']),
            condition: handover['condition'],
            accessories: handover['accessories'] != null ? Value(handover['accessories']) : const Value(null),
            notes: handover['notes'] != null ? Value(handover['notes']) : const Value(null),
          ),
        );
      }

      // Restore returns
      for (final ret in (order['returns'] as List)) {
        await database.into(database.returnRecords).insert(
          ReturnRecordsCompanion.insert(
            rentalOrderId: newOrderId,
            rentalItemId: ret['rental_item_id'], // Note: This references old ID, may need mapping
            returnedQuantity: ret['returned_quantity'],
            returnDate: DateTime.parse(ret['return_date']),
            condition: ret['condition'],
            damageDescription: ret['damage_description'] != null ? Value(ret['damage_description']) : const Value(null),
            missingAccessories: ret['missing_accessories'] != null ? Value(ret['missing_accessories']) : const Value(null),
            notes: ret['notes'] != null ? Value(ret['notes']) : const Value(null),
          ),
        );
      }

      // Restore transactions
      for (final trans in (order['transactions'] as List)) {
        await database.into(database.financialTransactions).insert(
          FinancialTransactionsCompanion.insert(
            rentalOrderId: newOrderId,
            transactionType: trans['transaction_type'],
            amount: trans['amount'].toDouble(),
            transactionDate: DateTime.parse(trans['transaction_date']),
            paymentMethod: trans['payment_method'] != null ? Value(trans['payment_method']) : const Value(null),
            reference: trans['reference'] != null ? Value(trans['reference']) : const Value(null),
            note: trans['note'] != null ? Value(trans['note']) : const Value(null),
          ),
        );
      }
    }
  }

  // Helper methods to convert entities to maps
  Map<String, dynamic> _categoryToMap(EquipmentCategory cat) => {
    'id': cat.id,
    'name': cat.name,
    'is_custom': cat.isCustom,
  };

  Map<String, dynamic> _equipmentToMap(EquipmentData equip) => {
    'id': equip.id,
    'name': equip.name,
    'asset_code': equip.assetCode,
    'serial_number': equip.serialNumber,
    'category_id': equip.categoryId,
    'brand': equip.brand,
    'model': equip.model,
    'description': equip.description,
    'total_quantity': equip.totalQuantity,
    'rental_price': equip.rentalPrice,
    'pricing_unit': equip.pricingUnit,
    'deposit_amount': equip.depositAmount,
    'purchase_date': equip.purchaseDate?.toIso8601String(),
    'storage_location': equip.storageLocation,
    'condition': equip.condition,
    'status': equip.status,
    'notes': equip.notes,
  };

  Map<String, dynamic> _customerToMap(Customer cust) => {
    'id': cust.id,
    'name': cust.name,
    'phone_number': cust.phoneNumber,
    'email': cust.email,
    'address': cust.address,
    'identification_reference': cust.identificationReference,
    'notes': cust.notes,
  };

  Map<String, dynamic> _rentalOrderToMap(RentalOrder order) => {
    'id': order.id,
    'order_number': order.orderNumber,
    'customer_id': order.customerId,
    'start_date': order.startDate.toIso8601String(),
    'expected_return_date': order.expectedReturnDate.toIso8601String(),
    'status': order.status,
    'estimated_rental_charge': order.estimatedRentalCharge,
    'total_deposit': order.totalDeposit,
    'discount': order.discount,
    'currency_code': order.currencyCode,
    'notes': order.notes,
  };

  Map<String, dynamic> _rentalItemToMap(RentalItem item) => {
    'id': item.id,
    'rental_order_id': item.rentalOrderId,
    'equipment_id': item.equipmentId,
    'quantity': item.quantity,
    'returned_quantity': item.returnedQuantity,
    'rental_price_snapshot': item.rentalPriceSnapshot,
    'pricing_unit_snapshot': item.pricingUnitSnapshot,
    'deposit_snapshot': item.depositSnapshot,
  };

  Map<String, dynamic> _handoverToMap(HandoverRecord handover) => {
    'id': handover.id,
    'rental_order_id': handover.rentalOrderId,
    'handover_date': handover.handoverDate.toIso8601String(),
    'condition': handover.condition,
    'accessories': handover.accessories,
    'notes': handover.notes,
  };

  Map<String, dynamic> _returnToMap(ReturnRecord ret) => {
    'id': ret.id,
    'rental_order_id': ret.rentalOrderId,
    'rental_item_id': ret.rentalItemId,
    'returned_quantity': ret.returnedQuantity,
    'return_date': ret.returnDate.toIso8601String(),
    'condition': ret.condition,
    'damage_description': ret.damageDescription,
    'missing_accessories': ret.missingAccessories,
    'notes': ret.notes,
  };

  Map<String, dynamic> _transactionToMap(FinancialTransaction trans) => {
    'id': trans.id,
    'rental_order_id': trans.rentalOrderId,
    'transaction_type': trans.transactionType,
    'amount': trans.amount,
    'transaction_date': trans.transactionDate.toIso8601String(),
    'payment_method': trans.paymentMethod,
    'reference': trans.reference,
    'note': trans.note,
  };

  Map<String, dynamic> _settingsToMap(AppSetting settings) => {
    'business_name': settings.businessName,
    'business_phone': settings.businessPhone,
    'business_email': settings.businessEmail,
    'currency_code': settings.currencyCode,
    'default_reminder_days': settings.defaultReminderDays,
    'notification_enabled': settings.notificationEnabled,
    'theme_mode': settings.themeMode,
  };
}
