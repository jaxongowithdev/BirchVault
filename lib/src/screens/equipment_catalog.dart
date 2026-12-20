// BirchVault - Equipment List Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';
import 'equipment_form_screen.dart';
import 'equipment_details_screen.dart';

class EquipmentCatalog extends ConsumerStatefulWidget {
  const EquipmentCatalog({super.key});

  @override
  ConsumerState<EquipmentCatalog> createState() => _EquipmentCatalogState();
}

class _EquipmentCatalogState extends ConsumerState<EquipmentCatalog> {
  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    final equipmentAsync = ref.watch(equipmentListProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Birches'),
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
                value: RentalConstants.equipmentAvailable,
                child: Text('Available'),
              ),
              const PopupMenuItem(
                value: RentalConstants.equipmentRented,
                child: Text('Chest'),
              ),
              const PopupMenuItem(
                value: RentalConstants.equipmentMaintenance,
                child: Text('Rest'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              key: const ValueKey('equipment_search_field'),
              decoration: const InputDecoration(
                hintText: 'Search birches...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
          // Category Filter
          categoriesAsync.when(
            data: (categories) => SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = null;
                        });
                      },
                    ),
                  ),
                  ...categories.map((category) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(category.name),
                          selected: _selectedCategory == category.id.toString(),
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategory = selected ? category.id.toString() : null;
                            });
                          },
                        ),
                      )),
                ],
              ),
            ),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 8),
          // Equipment List
          Expanded(
            child: equipmentAsync.when(
              data: (equipment) {
                var filtered = equipment;

                // Apply search filter
                if (_searchQuery.isNotEmpty) {
                  filtered = filtered.where((e) {
                    return e.name.toLowerCase().contains(_searchQuery) ||
                        e.assetCode.toLowerCase().contains(_searchQuery);
                  }).toList();
                }

                // Apply category filter
                if (_selectedCategory != null) {
                  final categoryId = int.parse(_selectedCategory!);
                  filtered = filtered.where((e) => e.categoryId == categoryId).toList();
                }

                // Apply status filter
                if (_selectedStatus != null) {
                  filtered = filtered.where((e) => e.status == _selectedStatus).toList();
                }

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'No birches found',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        const Text('Try adjusting your filters'),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(equipmentListProvider);
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return _EquipmentCard(item: item);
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
        key: const ValueKey('add_equipment_fab'),
        heroTag: 'equipment_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EquipmentFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EquipmentCard extends StatelessWidget {
  final dynamic item;

  const _EquipmentCard({required this.item});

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

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(item.status).withValues(alpha: 0.2),
          child: Icon(Icons.inventory_2, color: _getStatusColor(item.status)),
        ),
        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Code: ${item.assetCode}'),
            Text('Qty: ${item.totalQuantity} | \$${item.rentalPrice.toStringAsFixed(2)}/${item.pricingUnit}'),
          ],
        ),
        trailing: Chip(
          label: Text(
            _formatStatus(item.status),
            style: const TextStyle(fontSize: 12),
          ),
          backgroundColor: _getStatusColor(item.status).withValues(alpha: 0.2),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EquipmentDetailsScreen(equipmentId: item.id),
            ),
          );
        },
      ),
    );
  }
}
