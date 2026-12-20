// BirchVault - Chest Details Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import '../database/rental_database.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';
import 'return_processing_screen.dart';

class RentalDetailsScreen extends ConsumerWidget {
  final int rentalId;

  const RentalDetailsScreen({super.key, required this.rentalId});

  Color _getStatusColor(String status, DateTime? returnDate) {
    if (status == RentalConstants.statusActive &&
        returnDate != null &&
        returnDate.isBefore(DateTime.now())) {
      return Colors.red;
    }
    switch (status) {
      case RentalConstants.statusDraft:
        return Colors.grey;
      case RentalConstants.statusConfirmed:
        return Colors.blue;
      case RentalConstants.statusActive:
        return Colors.orange;
      case RentalConstants.statusReturned:
        return Colors.green;
      case RentalConstants.statusCancelled:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _formatStatus(String status, DateTime? returnDate) {
    if (status == RentalConstants.statusActive &&
        returnDate != null &&
        returnDate.isBefore(DateTime.now())) {
      return 'Overdue';
    }
    return status.split('_').map((word) => word[0].toUpperCase() + word.substring(1)).join(' ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);
    final customersAsync = ref.watch(customersListProvider);
    final equipmentAsync = ref.watch(equipmentListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chest Details'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'confirm') {
                _confirmRental(context, ref, rentalId);
              } else if (value == 'handover') {
                _showHandoverDialog(context, ref, rentalId);
              } else if (value == 'return') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ReturnProcessingScreen(rentalOrderId: rentalId),
                  ),
                );
              } else if (value == 'cancel') {
                _cancelRental(context, ref, rentalId);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'confirm',
                child: Row(
                  children: [
                    Icon(Icons.check_circle),
                    SizedBox(width: 8),
                    Text('Confirm Chest'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'handover',
                child: Row(
                  children: [
                    Icon(Icons.output),
                    SizedBox(width: 8),
                    Text('Record Check-in'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'return',
                child: Row(
                  children: [
                    Icon(Icons.assignment_return),
                    SizedBox(width: 8),
                    Text('Return Birch'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'cancel',
                child: Row(
                  children: [
                    Icon(Icons.cancel, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Cancel Chest', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: FutureBuilder<RentalOrder?>(
        future: database.getRentalOrderById(rentalId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Chest not found'));
          }

          final rental = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: _getStatusColor(rental.status, rental.expectedReturnDate).withValues(alpha: 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rental.orderNumber,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatStatus(rental.status, rental.expectedReturnDate),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: _getStatusColor(rental.status, rental.expectedReturnDate),
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.receipt,
                        size: 48,
                        color: _getStatusColor(rental.status, rental.expectedReturnDate),
                      ),
                    ],
                  ),
                ),

                // Customer Info
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Warden',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      customersAsync.when(
                        data: (customers) {
                          final customer = customers.firstWhere(
                            (c) => c.id == rental.customerId,
                            orElse: () => customers.first,
                          );
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              child: Text(customer.name[0].toUpperCase()),
                            ),
                            title: Text(customer.name),
                            subtitle: Text(customer.phoneNumber),
                          );
                        },
                        loading: () => const LinearProgressIndicator(),
                        error: (_, __) => const Text('Error loading warden'),
                      ),
                    ],
                  ),
                ),

                const Divider(),

                // Rental Period
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chest Period',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      _InfoRow(
                        icon: Icons.calendar_today,
                        label: 'Start Date',
                        value: DateFormat('MMM dd, yyyy').format(rental.startDate),
                      ),
                      const SizedBox(height: 8),
                      _InfoRow(
                        icon: Icons.event,
                        label: 'Return Date',
                        value: DateFormat('MMM dd, yyyy').format(rental.expectedReturnDate),
                      ),
                    ],
                  ),
                ),

                const Divider(),

                // Equipment Items
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Birches',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      FutureBuilder<List<RentalItem>>(
                        future: database.getRentalItemsByOrderId(rentalId),
                        builder: (context, itemsSnapshot) {
                          if (!itemsSnapshot.hasData) {
                            return const LinearProgressIndicator();
                          }

                          final items = itemsSnapshot.data!;
                          return Column(
                            children: items.map((item) {
                              return equipmentAsync.when(
                                data: (equipment) {
                                  final equip = equipment.firstWhere(
                                    (e) => e.id == item.equipmentId,
                                    orElse: () => equipment.first,
                                  );
                                  return ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: CircleAvatar(
                                      child: Text('${item.quantity}'),
                                    ),
                                    title: Text(equip.name),
                                    subtitle: Text(
                                      '\$${item.rentalPriceSnapshot.toStringAsFixed(2)}/${item.pricingUnitSnapshot} × ${item.quantity}',
                                    ),
                                    trailing: Text(
                                      '\$${(item.rentalPriceSnapshot * item.quantity).toStringAsFixed(2)}',
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  );
                                },
                                loading: () => const LinearProgressIndicator(),
                                error: (_, __) => const SizedBox.shrink(),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const Divider(),

                // Financial Summary
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Financial Summary',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      _SummaryRow(
                        label: 'Chest Fee',
                        value: '\$${rental.estimatedRentalCharge.toStringAsFixed(2)}',
                      ),
                      if (rental.discount > 0) ...[
                        const SizedBox(height: 8),
                        _SummaryRow(
                          label: 'Discount',
                          value: '-\$${rental.discount.toStringAsFixed(2)}',
                        ),
                      ],
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Birch fee',
                        value: '\$${rental.totalDeposit.toStringAsFixed(2)}',
                        isBold: true,
                      ),
                    ],
                  ),
                ),

                if (rental.notes != null) ...[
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
                        Text(rental.notes!),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  void _confirmRental(BuildContext context, WidgetRef ref, int id) async {
    final database = ref.read(databaseProvider);
    await database.updateRentalOrder(
      RentalOrdersCompanion(
        id: drift.Value(id),
        status: const drift.Value(RentalConstants.statusConfirmed),
        updatedAt: drift.Value(DateTime.now()),
      ),
    );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chest confirmed')),
      );
    }
  }

  void _cancelRental(BuildContext context, WidgetRef ref, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Chest'),
        content: const Text('Are you sure you want to cancel this order?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              final database = ref.read(databaseProvider);
              await database.updateRentalOrder(
                RentalOrdersCompanion(
                  id: drift.Value(id),
                  status: const drift.Value(RentalConstants.statusCancelled),
                  updatedAt: drift.Value(DateTime.now()),
                ),
              );
              if (context.mounted) {
                Navigator.pop(context); // Store dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Chest cancelled')),
                );
              }
            },
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  void _showHandoverDialog(BuildContext context, WidgetRef ref, int rentalId) {
    final accessoriesController = TextEditingController();
    final notesController = TextEditingController();
    String selectedCondition = RentalConstants.conditionGood;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Record Check-in'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Birch condition at return:'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedCondition,
                  items: const [
                    DropdownMenuItem(value: RentalConstants.conditionNew, child: Text('New')),
                    DropdownMenuItem(value: RentalConstants.conditionGood, child: Text('Good')),
                    DropdownMenuItem(value: RentalConstants.conditionFair, child: Text('Fair')),
                    DropdownMenuItem(value: RentalConstants.conditionDamaged, child: Text('Damaged')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => selectedCondition = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: accessoriesController,
                  decoration: const InputDecoration(
                    labelText: 'Accessories Included (Optional)',
                    hintText: 'e.g., line, fender, cleat',
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes (Optional)',
                    hintText: 'Return notes',
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final database = ref.read(databaseProvider);

                // Check if handover already exists
                final existingHandover = await database.getHandoverByOrderId(rentalId);
                if (existingHandover != null) {
                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Return already recorded for this chest'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  }
                  return;
                }

                // Create handover record
                await database.addHandoverRecord(
                  HandoverRecordsCompanion.insert(
                    rentalOrderId: rentalId,
                    handoverDate: DateTime.now(),
                    condition: selectedCondition,
                    accessories: accessoriesController.text.trim().isEmpty
                        ? const drift.Value(null)
                        : drift.Value(accessoriesController.text.trim()),
                    notes: notesController.text.trim().isEmpty
                        ? const drift.Value(null)
                        : drift.Value(notesController.text.trim()),
                  ),
                );

                // Update rental status to active
                await database.updateRentalOrder(
                  RentalOrdersCompanion(
                    id: drift.Value(rentalId),
                    status: const drift.Value(RentalConstants.statusActive),
                    updatedAt: drift.Value(DateTime.now()),
                  ),
                );

                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Return recorded')),
                  );
                }
              },
              child: const Text('Record Check-in'),
            ),
          ],
        ),
      ),
    );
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
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(value),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : null),
        ),
        Text(
          value,
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : null),
        ),
      ],
    );
  }
}
