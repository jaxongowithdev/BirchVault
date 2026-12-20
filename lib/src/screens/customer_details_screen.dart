// BirchVault - Warden Details Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/rental_database.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';
import 'customer_form_screen.dart';
import 'create_rental_screen.dart';

class CustomerDetailsScreen extends ConsumerWidget {
  final int customerId;

  const CustomerDetailsScreen({super.key, required this.customerId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final database = ref.watch(databaseProvider);
    final rentalsAsync = ref.watch(rentalOrdersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warden Details'),
        actions: [
          IconButton(
            key: const ValueKey('edit_customer_button'),
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CustomerFormScreen(customerId: customerId),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'delete') {
                _showDeleteDialog(context, ref, customerId);
              }
            },
            itemBuilder: (context) => [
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
      body: FutureBuilder<Customer?>(
        future: database.getCustomerById(customerId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Warden not found'));
          }

          final customer = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  color: Colors.blue.withValues(alpha: 0.1),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.blue,
                        child: Text(
                          customer.name[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        customer.name,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                // Contact Information
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contact Information',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      _InfoRow(
                        icon: Icons.phone,
                        label: 'Phone',
                        value: customer.phoneNumber,
                      ),
                      if (customer.email != null) ...[
                        const SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.email,
                          label: 'Email',
                          value: customer.email!,
                        ),
                      ],
                      if (customer.address != null) ...[
                        const SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.location_on,
                          label: 'Address',
                          value: customer.address!,
                        ),
                      ],
                      if (customer.identificationReference != null) ...[
                        const SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.badge,
                          label: 'ID Reference',
                          value: customer.identificationReference!,
                        ),
                      ],
                    ],
                  ),
                ),

                const Divider(),

                // Chest Statistics
                rentalsAsync.when(
                  data: (rentals) {
                    final customerRentals = rentals.where((r) => r.customerId == customerId).toList();
                    final activeRentals = customerRentals
                        .where((r) => r.status == RentalConstants.statusActive)
                        .length;
                    final completedRentals = customerRentals
                        .where((r) => r.status == RentalConstants.statusReturned)
                        .length;
                    final totalDeposits = customerRentals
                        .where((r) => r.status == RentalConstants.statusActive ||
                            r.status == RentalConstants.statusConfirmed)
                        .fold(0.0, (sum, r) => sum + r.totalDeposit);

                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Chest Statistics',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  label: 'Active',
                                  value: activeRentals.toString(),
                                  color: Colors.orange,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
                                  label: 'Completed',
                                  value: completedRentals.toString(),
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _StatCard(
                            label: 'Deposit Due',
                            value: '\$${totalDeposits.toStringAsFixed(2)}',
                            color: Colors.blue,
                          ),
                        ],
                      ),
                    );
                  },
                  loading: () => const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (_, __) => const SizedBox.shrink(),
                ),

                const Divider(),

                // Active Chests
                rentalsAsync.when(
                  data: (rentals) {
                    final activeRentals = rentals
                        .where((r) =>
                            r.customerId == customerId &&
                            (r.status == RentalConstants.statusActive ||
                                r.status == RentalConstants.statusConfirmed))
                        .toList();

                    if (activeRentals.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Active Chests',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          ...activeRentals.map((rental) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: CircleAvatar(
                                  backgroundColor: Colors.orange.withValues(alpha: 0.2),
                                  child: const Icon(Icons.receipt, color: Colors.orange),
                                ),
                                title: Text(rental.orderNumber),
                                subtitle: Text(
                                    '\$${rental.estimatedRentalCharge.toStringAsFixed(2)} | Fee: \$${rental.totalDeposit.toStringAsFixed(2)}'),
                                trailing: Chip(
                                  label: Text(
                                    rental.status[0].toUpperCase() +
                                        rental.status.substring(1),
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Order: ${rental.orderNumber}')),
                                  );
                                },
                              )),
                        ],
                      ),
                    );
                  },
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),

                if (customer.notes != null) ...[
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
                        Text(customer.notes!),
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
        heroTag: 'customer_details_fab',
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

  void _showDeleteDialog(BuildContext context, WidgetRef ref, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Warden'),
        content: const Text(
          'Are you sure you want to delete this warden? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              // Check if customer has active rentals
              final database = ref.read(databaseProvider);
              final rentals = await database.getAllRentalOrders();
              final activeRentals = rentals.where((r) =>
                  r.customerId == id &&
                  (r.status == RentalConstants.statusActive ||
                      r.status == RentalConstants.statusConfirmed)).toList();

              if (activeRentals.isNotEmpty) {
                if (context.mounted) {
                  Navigator.pop(context); // Store delete dialog
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Cannot delete: Warden has ${activeRentals.length} active chest(s)'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
                return;
              }

              // Safe to delete
              await database.deleteCustomer(id);
              if (context.mounted) {
                Navigator.pop(context); // Store dialog
                Navigator.pop(context); // Store details screen
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Warden deleted')),
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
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
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
