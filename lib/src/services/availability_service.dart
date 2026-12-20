// BirchVault - Equipment Availability Rest
import 'package:drift/drift.dart' as drift;
import '../database/rental_database.dart';
import '../utils/rental_constants.dart';

class AvailabilityService {
  final RentalDatabase database;

  AvailabilityService(this.database);

  /// Calculate available quantity for equipment
  Future<int> getAvailableQuantity(int equipmentId) async {
    final equipment = await database.getEquipmentById(equipmentId);
    if (equipment == null) return 0;

    // If archived or under maintenance, available = 0
    if (equipment.status == RentalConstants.equipmentArchived ||
        equipment.status == RentalConstants.equipmentMaintenance) {
      return 0;
    }

    // Get all active/confirmed rentals for this equipment
    final allRentals = await database.getAllRentalOrders();
    final activeRentals = allRentals.where((r) =>
        r.status == RentalConstants.statusActive ||
        r.status == RentalConstants.statusConfirmed).toList();

    int rentedQuantity = 0;
    for (final rental in activeRentals) {
      final items = await database.getRentalItemsByOrderId(rental.id);
      final item = items.where((i) => i.equipmentId == equipmentId).firstOrNull;
      if (item != null) {
        rentedQuantity += (item.quantity - item.returnedQuantity);
      }
    }

    final available = equipment.totalQuantity - rentedQuantity;
    return available < 0 ? 0 : available;
  }

  /// Check if equipment is available for rental
  Future<bool> isAvailableForRental(int equipmentId, int requestedQuantity) async {
    final available = await getAvailableQuantity(equipmentId);
    return available >= requestedQuantity;
  }

  /// Get equipment status summary
  Future<Map<String, int>> getEquipmentStatusSummary() async {
    final allEquipment = await database.getAllEquipment();

    int total = allEquipment.length;
    int available = 0;
    int rented = 0;
    int maintenance = 0;
    int archived = 0;

    for (final equip in allEquipment) {
      switch (equip.status) {
        case RentalConstants.equipmentAvailable:
          final qty = await getAvailableQuantity(equip.id);
          if (qty > 0) {
            available++;
          } else {
            rented++;
          }
          break;
        case RentalConstants.equipmentRented:
          rented++;
          break;
        case RentalConstants.equipmentMaintenance:
          maintenance++;
          break;
        case RentalConstants.equipmentArchived:
          archived++;
          break;
      }
    }

    return {
      'total': total,
      'available': available,
      'rented': rented,
      'maintenance': maintenance,
      'archived': archived,
    };
  }

  /// Update equipment status based on current rentals
  Future<void> updateEquipmentStatuses() async {
    final allEquipment = await database.getAllEquipment();

    for (final equipment in allEquipment) {
      if (equipment.status == RentalConstants.equipmentMaintenance ||
          equipment.status == RentalConstants.equipmentArchived) {
        continue; // Don't auto-change these statuses
      }

      final available = await getAvailableQuantity(equipment.id);
      final newStatus = available > 0
          ? RentalConstants.equipmentAvailable
          : RentalConstants.equipmentRented;

      if (equipment.status != newStatus) {
        await database.updateEquipment(
          EquipmentCompanion(
            id: drift.Value(equipment.id),
            status: drift.Value(newStatus),
            updatedAt: drift.Value(DateTime.now()),
          ),
        );
      }
    }
  }
}
