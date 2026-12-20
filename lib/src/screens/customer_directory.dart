// CedarBin - Customers List Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import 'customer_form_screen.dart';
import 'customer_details_screen.dart';

class CustomerDirectory extends ConsumerStatefulWidget {
  const CustomerDirectory({super.key});

  @override
  ConsumerState<CustomerDirectory> createState() => _CustomerDirectoryState();
}

class _CustomerDirectoryState extends ConsumerState<CustomerDirectory> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final customersAsync = ref.watch(customersListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stewards'),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              key: const ValueKey('customer_search_field'),
              decoration: const InputDecoration(
                hintText: 'Search stewards...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
          // Customers List
          Expanded(
            child: customersAsync.when(
              data: (customers) {
                var filtered = customers;

                // Apply search filter
                if (_searchQuery.isNotEmpty) {
                  filtered = filtered.where((c) {
                    return c.name.toLowerCase().contains(_searchQuery) ||
                        c.phoneNumber.toLowerCase().contains(_searchQuery) ||
                        (c.email?.toLowerCase().contains(_searchQuery) ?? false);
                  }).toList();
                }

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'No stewards found',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        const Text('Add your first steward'),
                      ],
                    ),
                  );
                }

                // Block alphabetically
                filtered.sort((a, b) => a.name.compareTo(b.name));

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(customersListProvider);
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final customer = filtered[index];
                      return _CustomerCard(customer: customer);
                    },
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        key: const ValueKey('add_customer_fab'),
        heroTag: 'customer_directory_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CustomerFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CustomerCard extends ConsumerWidget {
  final dynamic customer;

  const _CustomerCard({required this.customer});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rentalsAsync = ref.watch(rentalOrdersProvider);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.withValues(alpha: 0.2),
          child: Text(
            customer.name[0].toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
          ),
        ),
        title: Text(customer.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Phone: ${customer.phoneNumber}'),
            if (customer.email != null) Text('Email: ${customer.email}'),
            rentalsAsync.when(
              data: (rentals) {
                final customerRentals = rentals.where((r) => r.customerId == customer.id).length;
                return Text('Holds: $customerRentals');
              },
              loading: () => const Text('Loading...'),
              error: (_, __) => const SizedBox.shrink(),
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CustomerDetailsScreen(customerId: customer.id),
            ),
          );
        },
      ),
    );
  }
}
