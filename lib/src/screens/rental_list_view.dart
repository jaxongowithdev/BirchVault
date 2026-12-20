// BirchVault - Rentals List Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';
import 'create_rental_screen.dart';
import 'rental_details_screen.dart';

class RentalListView extends ConsumerStatefulWidget {
  const RentalListView({super.key});

  @override
  ConsumerState<RentalListView> createState() => _RentalListViewState();
}

class _RentalListViewState extends ConsumerState<RentalListView> {
  String? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    final rentalsAsync = ref.watch(rentalOrdersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chests'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: (value) {
              setState(() {
                if (value == 'all') {
                  _selectedStatus = null;
                } else {
                  _selectedStatus = value;
                }
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'all', child: Text('All Status')),
              const PopupMenuItem(
                value: RentalConstants.statusDraft,
                child: Text('Draft'),
              ),
              const PopupMenuItem(
                value: RentalConstants.statusConfirmed,
                child: Text('Confirmed'),
              ),
              const PopupMenuItem(
                value: RentalConstants.statusActive,
                child: Text('Active'),
              ),
              const PopupMenuItem(
                value: RentalConstants.statusReturned,
                child: Text('Released'),
              ),
            ],
          ),
        ],
      ),
      body: rentalsAsync.when(
        data: (rentals) {
          var filtered = rentals;

          // Apply status filter
          if (_selectedStatus != null) {
            filtered = filtered.where((r) => r.status == _selectedStatus).toList();
          }

          // Check for overdue
          filtered = filtered.map((rental) {
            if (rental.status == RentalConstants.statusActive &&
                rental.expectedReturnDate.isBefore(DateTime.now())) {
              // Mark as overdue in UI only
              return rental;
            }
            return rental;
          }).toList();

          // Block by date (newest first)
          filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));

          if (filtered.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No chests found',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text('Open your first chest'),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(rentalOrdersProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final rental = filtered[index];
                return _RentalCard(rental: rental);
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        key: const ValueKey('create_rental_fab'),
        heroTag: 'rental_list_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateRentalScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _RentalCard extends ConsumerWidget {
  final dynamic rental;

  const _RentalCard({required this.rental});

  Color _getStatusColor(String status, DateTime? returnDate) {
    // Check if overdue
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
    // Check if overdue
    if (status == RentalConstants.statusActive &&
        returnDate != null &&
        returnDate.isBefore(DateTime.now())) {
      return 'Overdue';
    }

    return status.split('_').map((word) => word[0].toUpperCase() + word.substring(1)).join(' ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customersAsync = ref.watch(customersListProvider);
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(rental.status, rental.expectedReturnDate).withValues(alpha: 0.2),
          child: Icon(
            Icons.receipt,
            color: _getStatusColor(rental.status, rental.expectedReturnDate),
          ),
        ),
        title: Text(
          rental.orderNumber,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: customersAsync.when(
          data: (customers) {
            final customer = customers.firstWhere(
              (c) => c.id == rental.customerId,
              orElse: () => customers.first,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Warden: ${customer.name}'),
                Text('Due: ${dateFormat.format(rental.expectedReturnDate)}'),
                Text('\$${rental.estimatedRentalCharge.toStringAsFixed(2)} | Fee: \$${rental.totalDeposit.toStringAsFixed(2)}'),
              ],
            );
          },
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Error loading warden'),
        ),
        trailing: Chip(
          label: Text(
            _formatStatus(rental.status, rental.expectedReturnDate),
            style: const TextStyle(fontSize: 12),
          ),
          backgroundColor: _getStatusColor(rental.status, rental.expectedReturnDate).withValues(alpha: 0.2),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RentalDetailsScreen(rentalId: rental.id),
            ),
          );
        },
      ),
    );
  }
}
