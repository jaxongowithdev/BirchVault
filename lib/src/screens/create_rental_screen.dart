// BirchVault - Open Chest Screen
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../database/rental_database.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';

class CreateRentalScreen extends ConsumerStatefulWidget {
  final int? preselectedCustomerId;

  const CreateRentalScreen({super.key, this.preselectedCustomerId});

  @override
  ConsumerState<CreateRentalScreen> createState() => _CreateRentalScreenState();
}

class _CreateRentalScreenState extends ConsumerState<CreateRentalScreen> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedCustomerId;
  DateTime _startDate = DateTime.now();
  DateTime _expectedReturnDate = DateTime.now().add(const Duration(days: 7));
  final List<_RentalItemData> _items = [];
  final _discountController = TextEditingController(text: '0');
  final _notesController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedCustomerId = widget.preselectedCustomerId;
  }

  @override
  void dispose() {
    _discountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double get _totalRentalCharge {
    return _items.fold(0.0, (sum, item) {
      return sum + (item.quantity * item.rentalPrice);
    });
  }

  double get _totalDeposit {
    return _items.fold(0.0, (sum, item) {
      return sum + (item.quantity * item.deposit);
    });
  }

  double get _grandTotal {
    final discount = double.tryParse(_discountController.text) ?? 0.0;
    return _totalRentalCharge - discount;
  }

  Future<void> _saveRental() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCustomerId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a warden')),
      );
      return;
    }
    if (_items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one birch')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final database = ref.read(databaseProvider);
      final orderNumber = 'RK-${const Uuid().v4().substring(0, 8).toUpperCase()}';
      final discount = double.tryParse(_discountController.text) ?? 0.0;

      // Create rental order
      final orderId = await database.addRentalOrder(
        RentalOrdersCompanion.insert(
          orderNumber: orderNumber,
          customerId: _selectedCustomerId!,
          startDate: _startDate,
          expectedReturnDate: _expectedReturnDate,
          status: const drift.Value(RentalConstants.statusDraft),
          estimatedRentalCharge: drift.Value(_grandTotal),
          totalDeposit: drift.Value(_totalDeposit),
          discount: drift.Value(discount),
          currencyCode: const drift.Value('USD'),
          notes: drift.Value(_notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim()),
        ),
      );

      // Add rental items
      for (final item in _items) {
        await database.addRentalItem(
          RentalItemsCompanion.insert(
            rentalOrderId: orderId,
            equipmentId: item.equipmentId,
            quantity: drift.Value(item.quantity),
            rentalPriceSnapshot: item.rentalPrice,
            pricingUnitSnapshot: item.pricingUnit,
            depositSnapshot: item.deposit,
          ),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Order $orderNumber created')),
        );
        Navigator.pop(context);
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
    final customersAsync = ref.watch(customersListProvider);
    final equipmentAsync = ref.watch(equipmentListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Open Chest'),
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
              key: const ValueKey('save_rental_button'),
              icon: const Icon(Icons.check),
              onPressed: _saveRental,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Customer Selection
            Text(
              'Warden',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            customersAsync.when(
              data: (customers) {
                if (customers.isEmpty) {
                  return const Text('No wardens found. Add a warden first.');
                }
                return DropdownButtonFormField<int>(
                  key: const ValueKey('customer_dropdown'),
                  value: _selectedCustomerId,
                  decoration: const InputDecoration(
                    labelText: 'Select Warden *',
                    prefixIcon: Icon(Icons.person),
                  ),
                  items: customers.map((customer) {
                    return DropdownMenuItem(
                      value: customer.id,
                      child: Text(customer.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => _selectedCustomerId = value);
                  },
                  validator: (value) {
                    if (value == null) return 'Please select a warden';
                    return null;
                  },
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const Text('Error loading wardens'),
            ),
            const SizedBox(height: 24),

            // Rental Period
            Text(
              'Chest Period',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today),
              title: const Text('Start Date'),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(_startDate)),
              trailing: const Icon(Icons.edit),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _startDate,
                  firstDate: DateTime.now().subtract(const Duration(days: 30)),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) {
                  setState(() => _startDate = date);
                }
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: const Text('Return Date'),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(_expectedReturnDate)),
              trailing: const Icon(Icons.edit),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _expectedReturnDate,
                  firstDate: _startDate,
                  lastDate: _startDate.add(const Duration(days: 365)),
                );
                if (date != null) {
                  setState(() => _expectedReturnDate = date);
                }
              },
            ),
            const SizedBox(height: 24),

            // Equipment Items
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Birches',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton.icon(
                  key: const ValueKey('add_equipment_item_button'),
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                  onPressed: () => _showAddEquipmentDialog(equipmentAsync.value ?? []),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_items.isEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text('No birches added yet'),
                ),
              )
            else
              ..._items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${item.quantity}'),
                    ),
                    title: Text(item.equipmentName),
                    subtitle: Text(
                      '\$${item.rentalPrice.toStringAsFixed(2)}/${item.pricingUnit} × ${item.quantity} = \$${(item.rentalPrice * item.quantity).toStringAsFixed(2)}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() => _items.removeAt(index));
                      },
                    ),
                  ),
                );
              }),
            const SizedBox(height: 24),

            // Financial Summary
            Text(
              'Financial Summary',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _SummaryRow(
              label: 'Chest Fee',
              value: '\$${_totalRentalCharge.toStringAsFixed(2)}',
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _discountController,
              decoration: const InputDecoration(
                labelText: 'Discount (Optional)',
                prefixText: '\$ ',
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            _SummaryRow(
              label: 'Birch fee',
              value: '\$${_totalDeposit.toStringAsFixed(2)}',
              isBold: true,
            ),
            const Divider(),
            _SummaryRow(
              label: 'Grand Total',
              value: '\$${_grandTotal.toStringAsFixed(2)}',
              isBold: true,
              isLarge: true,
            ),
            const SizedBox(height: 24),

            // Notes
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (Optional)',
                hintText: 'Notes about this chest',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              key: const ValueKey('create_button'),
              onPressed: _isLoading ? null : _saveRental,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Open Chest', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEquipmentDialog(List<EquipmentData> equipment) {
    int? selectedEquipmentId;
    int quantity = 1;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Birch'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                value: selectedEquipmentId,
                decoration: const InputDecoration(labelText: 'Birches'),
                items: equipment
                    .where((e) => e.status == RentalConstants.equipmentAvailable)
                    .map((e) {
                  return DropdownMenuItem(
                    value: e.id,
                    child: Text(e.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setDialogState(() => selectedEquipmentId = value);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: '1',
                decoration: const InputDecoration(labelText: 'Quantity'),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  quantity = int.tryParse(value) ?? 1;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (selectedEquipmentId != null) {
                  final selected = equipment.firstWhere((e) => e.id == selectedEquipmentId);
                  setState(() {
                    _items.add(_RentalItemData(
                      equipmentId: selected.id,
                      equipmentName: selected.name,
                      quantity: quantity,
                      rentalPrice: selected.rentalPrice,
                      pricingUnit: selected.pricingUnit,
                      deposit: selected.depositAmount,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RentalItemData {
  final int equipmentId;
  final String equipmentName;
  final int quantity;
  final double rentalPrice;
  final String pricingUnit;
  final double deposit;

  _RentalItemData({
    required this.equipmentId,
    required this.equipmentName,
    required this.quantity,
    required this.rentalPrice,
    required this.pricingUnit,
    required this.deposit,
  });
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final bool isLarge;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isLarge
              ? Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: isBold ? FontWeight.bold : null,
                  )
              : Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: isBold ? FontWeight.bold : null,
                  ),
        ),
        Text(
          value,
          style: isLarge
              ? Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  )
              : Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: isBold ? FontWeight.bold : null,
                  ),
        ),
      ],
    );
  }
}
