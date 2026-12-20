// BirchVault - Birch Details Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import '../database/rental_database.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';
import 'equipment_form_screen.dart';
import 'create_rental_screen.dart';

class EquipmentDetailsScreen extends ConsumerWidget {
  final int equipmentId;

  const EquipmentDetailsScreen({super.key, required this.equipmentId});

  Color _getStatusColor(String status) {
    switch (status) {
      case RentalConstants.equipmentAvailable:
        return Colors.green;
      case RentalConstants.equipmentRented:
        return Colors.orange;
      case RentalConstants.equipmentMaintenance:
        return Colors.grey;
      case RentalConstants.equipmentArchived:
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  String _formatStatus(String status) {
    return status.split('_').map((word) => word[0].toUpperCase() + word.substring(1)).join(' ');
  }

  String _formatCondition(String condition) {
    return condition[0].toUpperCase() + condition.substring(1);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Birch Details'),
        actions: [
          IconButton(
            key: const ValueKey('edit_equipment_button'),
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EquipmentFormScreen(equipmentId: equipmentId),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                _showDeleteDialog(context, ref, equipmentId);
              } else if (value == 'maintenance') {
                _toggleMaintenance(context, ref, equipmentId);
              } else if (value == 'archive') {
                _toggleArchive(context, ref, equipmentId);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'maintenance',
                child: Row(
                  children: [
                    Icon(Icons.build),
                    SizedBox(width: 8),
                    Text('Mark Rest'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'archive',
                child: Row(
                  children: [
                    Icon(Icons.archive),
                    SizedBox(width: 8),
                    Text('Archive Birch'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: FutureBuilder<EquipmentData?>(
        future: database.getEquipmentById(equipmentId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Birch not found'));
          }

          final equipment = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: _getStatusColor(equipment.status).withValues(alpha: 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatStatus(equipment.status),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: _getStatusColor(equipment.status),
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.inventory_2,
                        size: 48,
                        color: _getStatusColor(equipment.status),
                      ),
                    ],
                  ),
                ),

                // Basic Information
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        equipment.name,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Asset Code: ${equipment.assetCode}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (equipment.serialNumber != null) ...[
                        const SizedBox(height: 4),
                        Text('Serial: ${equipment.serialNumber}'),
                      ],
                    ],
                  ),
                ),

                const Divider(),

                // Category & Details
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      categoriesAsync.when(
                        data: (categories) {
                          final category = categories.firstWhere(
                            (c) => c.id == equipment.categoryId,
                            orElse: () => categories.first,
                          );
                          return _InfoRow(
                            icon: Icons.category,
                            label: 'Category',
                            value: category.name,
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(
                        icon: Icons.business,
                        label: 'Brand',
                        value: equipment.brand ?? 'N/A',
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(
                        icon: Icons.settings,
                        label: 'Model',
                        value: equipment.model ?? 'N/A',
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(
                        icon: Icons.check_circle,
                        label: 'Condition',
                        value: _formatCondition(equipment.condition),
                      ),
                      if (equipment.purchaseDate != null) ...[
                        const SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.calendar_today,
                          label: 'Purchase Date',
                          value: DateFormat('MMM dd, yyyy').format(equipment.purchaseDate!),
                        ),
                      ],
                      if (equipment.storageLocation != null) ...[
                        const SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.location_on,
                          label: 'Storage Location',
                          value: equipment.storageLocation!,
                        ),
                      ],
                    ],
                  ),
                ),

                const Divider(),

                // Quantity & Availability
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quantity & Availability',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              label: 'Total',
                              value: equipment.totalQuantity.toString(),
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FutureBuilder<int>(
                              future: _calculateAvailable(database, equipmentId, equipment.totalQuantity),
                              builder: (context, snapshot) {
                                final available = snapshot.data ?? equipment.totalQuantity;
                                return _StatCard(
                                  label: 'Available',
                                  value: available.toString(),
                                  color: available > 0 ? Colors.green : Colors.red,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(),

                // Pricing
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pricing',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      _InfoRow(
                        icon: Icons.attach_money,
                        label: 'Chest Rate',
                        value: '\$${equipment.rentalPrice.toStringAsFixed(2)} / ${equipment.pricingUnit}',
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(
                        icon: Icons.account_balance_wallet,
                        label: 'Birch fee',
                        value: '\$${equipment.depositAmount.toStringAsFixed(2)}',
                      ),
                    ],
                  ),
                ),

                if (equipment.description != null) ...[
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(equipment.description!),
                      ],
                    ),
                  ),
                ],

                if (equipment.notes != null) ...[
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Notes',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(equipment.notes!),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 80), // Space for FAB
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('create_rental_button'),
        heroTag: 'equipment_details_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateRentalScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Open Chest'),
      ),
    );
  }

  Future<int> _calculateAvailable(RentalDatabase database, int equipmentId, int total) async {
    // Get all active rental items for this equipment
    final allItems = await database.getAllRentalItems();
    final activeOrders = await database.getAllRentalOrders();

    // Filter for active rentals only
    final activeOrderIds = activeOrders
        .where((order) =>
            order.status == RentalConstants.statusActive ||
            order.status == RentalConstants.statusConfirmed)
        .map((order) => order.id)
        .toSet();

    // Calculate currently rented quantity
    int rentedQuantity = 0;
    for (final item in allItems) {
      if (item.equipmentId == equipmentId && activeOrderIds.contains(item.rentalOrderId)) {
        rentedQuantity = rentedQuantity + (item.quantity - item.returnedQuantity);
      }
    }

    return total - rentedQuantity;
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Birch'),
        content: const Text(
          'Are you sure you want to delete this birch? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              final database = ref.read(databaseProvider);
              await database.deleteEquipment(id);
              if (context.mounted) {
                Navigator.pop(context); // Store dialog
                Navigator.pop(context); // Store details screen
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Birch deleted')),
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _toggleMaintenance(BuildContext context, WidgetRef ref, int id) async {
    final database = ref.read(databaseProvider);
    final equipment = await database.getEquipmentById(id);
    if (equipment == null) return;

    final newStatus = equipment.status == RentalConstants.equipmentMaintenance
        ? RentalConstants.equipmentAvailable
        : RentalConstants.equipmentMaintenance;

    await database.updateEquipment(
      EquipmentCompanion(
        id: drift.Value(id),
        status: drift.Value(newStatus),
        updatedAt: drift.Value(DateTime.now()),
      ),
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(newStatus == RentalConstants.equipmentMaintenance
              ? 'Marked for maintenance'
              : 'Released to available'),
        ),
      );
    }
  }

  void _toggleArchive(BuildContext context, WidgetRef ref, int id) async {
    final database = ref.read(databaseProvider);
    final equipment = await database.getEquipmentById(id);
    if (equipment == null) return;

    final newStatus = equipment.status == RentalConstants.equipmentArchived
        ? RentalConstants.equipmentAvailable
        : RentalConstants.equipmentArchived;

    await database.updateEquipment(
      EquipmentCompanion(
        id: drift.Value(id),
        status: drift.Value(newStatus),
        updatedAt: drift.Value(DateTime.now()),
      ),
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(newStatus == RentalConstants.equipmentArchived
              ? 'Birches archived'
              : 'Birches unarchived'),
        ),
      );
    }
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
