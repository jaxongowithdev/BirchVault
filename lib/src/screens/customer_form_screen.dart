// CedarBin - Customer Order (Add/Edit)
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../database/rental_database.dart';
import '../services/app_providers.dart';

class CustomerFormScreen extends ConsumerStatefulWidget {
  final int? customerId; // null for add, non-null for edit

  const CustomerFormScreen({super.key, this.customerId});

  @override
  ConsumerState<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends ConsumerState<CustomerFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _idReferenceController = TextEditingController();
  final _notesController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.customerId != null) {
      _loadCustomer();
    }
  }

  Future<void> _loadCustomer() async {
    setState(() => _isLoading = true);
    final database = ref.read(databaseProvider);
    final customer = await database.getCustomerById(widget.customerId!);

    if (customer != null && mounted) {
      setState(() {
        _nameController.text = customer.name;
        _phoneController.text = customer.phoneNumber;
        _emailController.text = customer.email ?? '';
        _addressController.text = customer.address ?? '';
        _idReferenceController.text = customer.identificationReference ?? '';
        _notesController.text = customer.notes ?? '';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _idReferenceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveCustomer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final database = ref.read(databaseProvider);
      final companion = CustomersCompanion(
        id: widget.customerId != null
            ? drift.Value(widget.customerId!)
            : const drift.Value.absent(),
        name: drift.Value(_nameController.text.trim()),
        phoneNumber: drift.Value(_phoneController.text.trim()),
        email: drift.Value(_emailController.text.trim().isEmpty
            ? null
            : _emailController.text.trim()),
        address: drift.Value(_addressController.text.trim().isEmpty
            ? null
            : _addressController.text.trim()),
        identificationReference: drift.Value(
            _idReferenceController.text.trim().isEmpty
                ? null
                : _idReferenceController.text.trim()),
        notes: drift.Value(_notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim()),
        updatedAt: drift.Value(DateTime.now()),
      );

      if (widget.customerId != null) {
        await database.updateCustomer(companion);
      } else {
        await database.addCustomer(companion);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.customerId != null
                ? 'Steward updated'
                : 'Steward added'),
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
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.customerId != null ? 'Edit Steward' : 'Add Steward'),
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
              key: const ValueKey('save_customer_button'),
              icon: const Icon(Icons.check),
              onPressed: _saveCustomer,
            ),
        ],
      ),
      body: _isLoading && widget.customerId != null
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Required Information
                  Text(
                    'Steward Information',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('customer_name_field'),
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name *',
                      hintText: 'e.g., Anya Pell',
                      prefixIcon: Icon(Icons.person),
                    ),
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a steward name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('customer_phone_field'),
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number *',
                      hintText: 'e.g., +1 234 567 8900',
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter phone number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const ValueKey('customer_email_field'),
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email (Optional)',
                      hintText: 'e.g., anya.pell@email.com',
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value != null && value.trim().isNotEmpty) {
                        // Basic email validation
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Optional Information
                  Text(
                    'Additional Details (Optional)',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      hintText: 'Street, City, State, ZIP',
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _idReferenceController,
                    decoration: const InputDecoration(
                      labelText: 'ID Reference',
                      hintText: 'e.g., Driver License #, Passport #',
                      prefixIcon: Icon(Icons.badge),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _notesController,
                    decoration: const InputDecoration(
                      labelText: 'Notes',
                      hintText: 'Notes about this steward',
                      prefixIcon: Icon(Icons.note),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    key: const ValueKey('save_button'),
                    onPressed: _isLoading ? null : _saveCustomer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        widget.customerId != null ? 'Update Steward' : 'Add Steward',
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
