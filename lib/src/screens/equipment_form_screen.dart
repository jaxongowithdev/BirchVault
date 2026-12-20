// CedarBin - Equipment Order (Add/Edit)
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import '../database/rental_database.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';

class EquipmentFormScreen extends ConsumerStatefulWidget {
  final int? equipmentId; // null for add, non-null for edit

  const EquipmentFormScreen({super.key, this.equipmentId});

  @override
  ConsumerState<EquipmentFormScreen> createState() => _EquipmentFormScreenState();
}

class _EquipmentFormScreenState extends ConsumerState<EquipmentFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _assetCodeController = TextEditingController();
  final _serialNumberController = TextEditingController();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _rentalPriceController = TextEditingController(text: '0');
  final _depositController = TextEditingController(text: '0');
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();

  // State
  int? _selectedCategoryId;
  String _selectedPricingUnit = RentalConstants.unitDay;
  String _selectedCondition = RentalConstants.conditionGood;
  String _selectedStatus = RentalConstants.equipmentAvailable;
  DateTime? _purchaseDate;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.equipmentId != null) {
      _loadEquipment();
    }
  }

  Future<void> _loadEquipment() async {
    setState(() => _isLoading = true);
    final database = ref.read(databaseProvider);
    final equipment = await database.getEquipmentById(widget.equipmentId!);

    if (equipment != null && mounted) {
      setState(() {
        _nameController.text = equipment.name;
        _assetCodeController.text = equipment.assetCode;
        _serialNumberController.text = equipment.serialNumber ?? '';
        _selectedCategoryId = equipment.categoryId;
        _brandController.text = equipment.brand ?? '';
        _modelController.text = equipment.model ?? '';
        _descriptionController.text = equipment.description ?? '';
        _quantityController.text = equipment.totalQuantity.toString();
        _rentalPriceController.text = equipment.rentalPrice.toString();
        _selectedPricingUnit = equipment.pricingUnit;
        _depositController.text = equipment.depositAmount.toString();
        _purchaseDate = equipment.purchaseDate;
        _locationController.text = equipment.storageLocation ?? '';
        _selectedCondition = equipment.condition;
        _selectedStatus = equipment.status;
        _notesController.text = equipment.notes ?? '';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _assetCodeController.dispose();
    _serialNumberController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _rentalPriceController.dispose();
    _depositController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveEquipment() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final database = ref.read(databaseProvider);
      final companion = EquipmentCompanion(
        id: widget.equipmentId != null
            ? drift.Value(widget.equipmentId!)
            : const drift.Value.absent(),
        name: drift.Value(_nameController.text.trim()),
        assetCode: drift.Value(_assetCodeController.text.trim()),
        serialNumber: drift.Value(_serialNumberController.text.trim().isEmpty
            ? null
            : _serialNumberController.text.trim()),
        categoryId: drift.Value(_selectedCategoryId!),
        brand: drift.Value(_brandController.text.trim().isEmpty
            ? null
            : _brandController.text.trim()),
        model: drift.Value(_modelController.text.trim().isEmpty
            ? null
            : _modelController.text.trim()),
        description: drift.Value(_descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim()),
        totalQuantity: drift.Value(int.parse(_quantityController.text)),
        rentalPrice: drift.Value(double.parse(_rentalPriceController.text)),
        pricingUnit: drift.Value(_selectedPricingUnit),
        depositAmount: drift.Value(double.parse(_depositController.text)),
        purchaseDate: drift.Value(_purchaseDate),
        storageLocation: drift.Value(_locationController.text.trim().isEmpty
            ? null
            : _locationController.text.trim()),
        condition: drift.Value(_selectedCondition),
        photoPath: const drift.Value(null),
        status: drift.Value(_selectedStatus),
        notes: drift.Value(_notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim()),
        updatedAt: drift.Value(DateTime.now()),
      );

      if (widget.equipmentId != null) {
        await database.updateEquipment(companion);
      } else {
        await database.addEquipment(companion);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.equipmentId != null
                ? 'Chest updated'
                : 'Chest added'),
          ),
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
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.equipmentId != null ? 'Edit Chest' : 'Add Chest'),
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
              key: const ValueKey('save_equipment_button'),
              icon: const Icon(Icons.check),
              onPressed: _saveEquipment,
            ),
        ],
      ),
      body: _isLoading && widget.equipmentId != null
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Basic Information
                  Text(
                    'Basic Information',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('equipment_name_field'),
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Chest Name *',
                      hintText: 'e.g., Bark Heartwood Chest',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a chest name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('asset_code_field'),
                    controller: _assetCodeController,
                    decoration: const InputDecoration(
                      labelText: 'Asset Code *',
                      hintText: 'e.g., CDB-BEA-12',
                    ),
                    textCapitalization: TextCapitalization.characters,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter asset code';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _serialNumberController,
                    decoration: const InputDecoration(
                      labelText: 'Serial Number (Optional)',
                      hintText: 'e.g., SN123456',
                    ),
                  ),
                  const SizedBox(height: 16),
                  categoriesAsync.when(
                    data: (categories) => DropdownButtonFormField<int>(
                      key: const ValueKey('category_dropdown'),
                      value: _selectedCategoryId,
                      decoration: const InputDecoration(
                        labelText: 'Category *',
                      ),
                      items: categories.map((category) {
                        return DropdownMenuItem(
                          value: category.id,
                          child: Text(category.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => _selectedCategoryId = value);
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Please select a category';
                        }
                        return null;
                      },
                    ),
                    loading: () => const LinearProgressIndicator(),
                    error: (_, __) => const Text('Error loading categories'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _brandController,
                          decoration: const InputDecoration(
                            labelText: 'Brand (Optional)',
                            hintText: 'e.g., Caslon',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _modelController,
                          decoration: const InputDecoration(
                            labelText: 'Model (Optional)',
                            hintText: 'e.g., 4x8',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description (Optional)',
                      hintText: 'What this chest is for',
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),

                  // Pricing & Quantity
                  Text(
                    'Pricing & Quantity',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('quantity_field'),
                    controller: _quantityController,
                    decoration: const InputDecoration(
                      labelText: 'Total Quantity *',
                      hintText: '1',
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter quantity';
                      }
                      final qty = int.tryParse(value);
                      if (qty == null || qty < 1) {
                        return 'Quantity must be at least 1';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          key: const ValueKey('rental_price_field'),
                          controller: _rentalPriceController,
                          decoration: const InputDecoration(
                            labelText: 'Hold Rate *',
                            hintText: '0.00',
                            prefixText: '\$ ',
                          ),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Required';
                            }
                            final price = double.tryParse(value);
                            if (price == null || price < 0) {
                              return 'Invalid price';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: DropdownButtonFormField<String>(
                          key: const ValueKey('pricing_unit_dropdown'),
                          value: _selectedPricingUnit,
                          decoration: const InputDecoration(
                            labelText: 'Per',
                          ),
                          items: const [
                            DropdownMenuItem(value: RentalConstants.unitHour, child: Text('Hour')),
                            DropdownMenuItem(value: RentalConstants.unitDay, child: Text('Day')),
                            DropdownMenuItem(value: RentalConstants.unitWeek, child: Text('Week')),
                            DropdownMenuItem(value: RentalConstants.unitMonth, child: Text('Month')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedPricingUnit = value);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('deposit_field'),
                    controller: _depositController,
                    decoration: const InputDecoration(
                      labelText: 'Chest fee *',
                      hintText: '0.00',
                      prefixText: '\$ ',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a chest fee amount';
                      }
                      final deposit = double.tryParse(value);
                      if (deposit == null || deposit < 0) {
                        return 'Chest fee must be 0 or greater';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Additional Details
                  Text(
                    'Additional Details',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Purchase Date (Optional)'),
                    subtitle: Text(_purchaseDate != null
                        ? DateFormat('MMM dd, yyyy').format(_purchaseDate!)
                        : 'Not set'),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _purchaseDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) {
                        setState(() => _purchaseDate = date);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _locationController,
                    decoration: const InputDecoration(
                      labelText: 'Binroom Location (Optional)',
                      hintText: 'e.g., Binroom B, bin 2',
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    key: const ValueKey('condition_dropdown'),
                    value: _selectedCondition,
                    decoration: const InputDecoration(
                      labelText: 'Condition',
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
                  DropdownButtonFormField<String>(
                    key: const ValueKey('status_dropdown'),
                    value: _selectedStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                    ),
                    items: const [
                      DropdownMenuItem(value: RentalConstants.equipmentAvailable, child: Text('Available')),
                      DropdownMenuItem(value: RentalConstants.equipmentMaintenance, child: Text('Rest')),
                      DropdownMenuItem(value: RentalConstants.equipmentArchived, child: Text('Archived')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedStatus = value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _notesController,
                    decoration: const InputDecoration(
                      labelText: 'Notes (Optional)',
                      hintText: 'Additional notes or comments',
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    key: const ValueKey('save_button'),
                    onPressed: _isLoading ? null : _saveEquipment,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        widget.equipmentId != null ? 'Update Chest' : 'Add Chest',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
    );
  }
}
