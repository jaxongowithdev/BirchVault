// BirchVault - Birch Return Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import '../database/rental_database.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';

class ReturnProcessingScreen extends ConsumerStatefulWidget {
  final int rentalOrderId;

  const ReturnProcessingScreen({super.key, required this.rentalOrderId});

  @override
  ConsumerState<ReturnProcessingScreen> createState() => _ReturnProcessingScreenState();
}

class _ReturnProcessingScreenState extends ConsumerState<ReturnProcessingScreen> {
  final _formKey = GlobalKey<FormState>();
  DateTime _returnDate = DateTime.now();
  final Map<int, _ReturnItemData> _returnItems = {};
  String _selectedCondition = RentalConstants.conditionGood;
  final _damageDescriptionController = TextEditingController();
  final _missingAccessoriesController = TextEditingController();
  final _notesController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _damageDescriptionController.dispose();
    _missingAccessoriesController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _processReturn() async {
    if (!_formKey.currentState!.validate()) return;

    final returningItems = _returnItems.values.where((item) => item.quantity > 0).toList();
    if (returningItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select items to return')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final database = ref.read(databaseProvider);

      // Update returned quantities for each item
      for (final returnItem in returningItems) {
        final item = await (database.rentalItems.select()
          ..where((tbl) => tbl.id.equals(returnItem.rentalItemId)))
          .getSingle();

        final newReturnedQty = item.returnedQuantity + returnItem.quantity;

        await database.updateRentalItem(
          RentalItemsCompanion(
            id: drift.Value(returnItem.rentalItemId),
            returnedQuantity: drift.Value(newReturnedQty),
          ),
        );

        // Create return record
        await database.addReturnRecord(
          ReturnRecordsCompanion.insert(
            rentalOrderId: widget.rentalOrderId,
            rentalItemId: returnItem.rentalItemId,
            returnedQuantity: returnItem.quantity,
            returnDate: _returnDate,
            condition: _selectedCondition,
            damageDescription: drift.Value(
              _damageDescriptionController.text.trim().isEmpty
                  ? null
                  : _damageDescriptionController.text.trim(),
            ),
            missingAccessories: drift.Value(
              _missingAccessoriesController.text.trim().isEmpty
                  ? null
                  : _missingAccessoriesController.text.trim(),
            ),
            notes: drift.Value(
              _notesController.text.trim().isEmpty
                  ? null
                  : _notesController.text.trim(),
            ),
          ),
        );
      }

      // Check if all items returned, update order status
      final allItems = await database.getRentalItemsByOrderId(widget.rentalOrderId);
      final allReturned = allItems.every((item) => item.returnedQuantity >= item.quantity);

      if (allReturned) {
        final order = await database.getRentalOrderById(widget.rentalOrderId);
        if (order != null) {
          await database.updateRentalOrder(
            RentalOrdersCompanion(
              id: drift.Value(widget.rentalOrderId),
              status: const drift.Value(RentalConstants.statusReturned),
              updatedAt: drift.Value(DateTime.now()),
            ),
          );
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Return saved')),
        );
        Navigator.pop(context, true); // Return true to indicate success
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final database = ref.watch(databaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Return Birch'),
        actions: [
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            IconButton(
              key: const ValueKey('save_return_button'),
              icon: const Icon(Icons.check),
              onPressed: _processReturn,
            ),
        ],
      ),
      body: FutureBuilder<List<RentalItem>>(
        future: database.getRentalItemsByOrderId(widget.rentalOrderId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No birches on this chest'));
          }

          final rentalItems = snapshot.data!;

          // Initialize return items
          if (_returnItems.isEmpty) {
            for (final item in rentalItems) {
              final remaining = item.quantity - item.returnedQuantity;
              if (remaining > 0) {
                _returnItems[item.id] = _ReturnItemData(
                  rentalItemId: item.id,
                  equipmentId: item.equipmentId,
                  equipmentName: '', // Will be loaded
                  totalQuantity: item.quantity,
                  returnedQuantity: item.returnedQuantity,
                  quantity: remaining, // Default to returning all remaining
                );
              }
            }
          }

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Return Date
                Text(
                  'Return Information',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Return Date'),
                  subtitle: Text(DateFormat('MMM dd, yyyy').format(_returnDate)),
                  trailing: const Icon(Icons.edit),
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: _returnDate,
                      firstDate: DateTime.now().subtract(const Duration(days: 90)),
                      lastDate: DateTime.now().add(const Duration(days: 1)),
                    );
                    if (date != null) {
                      setState(() => _returnDate = date);
                    }
                  },
                ),
                const SizedBox(height: 24),

                // Items to Return
                Text(
                  'Items to Return',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select quantity for each item being returned',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                ...rentalItems.where((item) {
                  return item.quantity > item.returnedQuantity;
                }).map((item) {
                  return FutureBuilder<EquipmentData?>(
                    future: database.getEquipmentById(item.equipmentId),
                    builder: (context, equipSnapshot) {
                      if (!equipSnapshot.hasData) {
                        return const Card(child: ListTile(title: Text('Loading...')));
                      }

                      final equipment = equipSnapshot.data!;
                      final remaining = item.quantity - item.returnedQuantity;
                      final returnData = _returnItems[item.id]!;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                equipment.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Total rented: ${item.quantity} | Already returned: ${item.returnedQuantity}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const Text('Return Quantity:'),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: returnData.quantity > 0
                                        ? () {
                                            setState(() {
                                              _returnItems[item.id] = returnData.copyWith(
                                                quantity: returnData.quantity - 1,
                                              );
                                            });
                                          }
                                        : null,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      '${returnData.quantity}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: returnData.quantity < remaining
                                        ? () {
                                            setState(() {
                                              _returnItems[item.id] = returnData.copyWith(
                                                quantity: returnData.quantity + 1,
                                              );
                                            });
                                          }
                                        : null,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
                const SizedBox(height: 24),

                // Condition Assessment
                Text(
                  'Condition Assessment',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  key: const ValueKey('condition_dropdown'),
                  value: _selectedCondition,
                  decoration: const InputDecoration(
                    labelText: 'Condition',
                    prefixIcon: Icon(Icons.assessment),
                  ),
                  items: const [
                    DropdownMenuItem(value: RentalConstants.conditionNew, child: Text('New')),
                    DropdownMenuItem(value: RentalConstants.conditionGood, child: Text('Good')),
                    DropdownMenuItem(value: RentalConstants.conditionFair, child: Text('Fair')),
                    DropdownMenuItem(value: RentalConstants.conditionDamaged, child: Text('Damaged')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCondition = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _damageDescriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Damage Description (If any)',
                    hintText: 'Describe birch condition issues',
                    prefixIcon: Icon(Icons.report_problem),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _missingAccessoriesController,
                  decoration: const InputDecoration(
                    labelText: 'Missing Accessories (If any)',
                    hintText: 'List missing mutes or slides',
                    prefixIcon: Icon(Icons.inventory),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'Additional Notes (Optional)',
                    hintText: 'Notes about the return',
                    prefixIcon: Icon(Icons.note),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 32),

                ElevatedButton(
                  key: const ValueKey('process_return_button'),
                  onPressed: _isLoading ? null : _processReturn,
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Return Birch', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ReturnItemData {
  final int rentalItemId;
  final int equipmentId;
  final String equipmentName;
  final int totalQuantity;
  final int returnedQuantity;
  final int quantity; // Quantity being returned this time

  _ReturnItemData({
    required this.rentalItemId,
    required this.equipmentId,
    required this.equipmentName,
    required this.totalQuantity,
    required this.returnedQuantity,
    required this.quantity,
  });

  _ReturnItemData copyWith({
    int? quantity,
  }) {
    return _ReturnItemData(
      rentalItemId: rentalItemId,
      equipmentId: equipmentId,
      equipmentName: equipmentName,
      totalQuantity: totalQuantity,
      returnedQuantity: returnedQuantity,
      quantity: quantity ?? this.quantity,
    );
  }
}
