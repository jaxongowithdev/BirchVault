// PineBin - Dashboard Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import '../utils/kit_theme.dart';
import '../utils/rental_constants.dart';
import 'app_preferences.dart';
import 'equipment_form_screen.dart';
import 'customer_form_screen.dart';
import 'create_rental_screen.dart';
import 'rental_list_view.dart';

class BusinessDashboard extends ConsumerWidget {
  const BusinessDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipmentAsync = ref.watch(equipmentListProvider);
    final rentalsAsync = ref.watch(rentalOrdersProvider);
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: settingsAsync.when(
          data: (settings) => Text(settings.businessName),
          loading: () => const Text('PineBin'),
          error: (_, __) => const Text('PineBin'),
        ),
        actions: [
          IconButton(
            key: const ValueKey('settings_button'),
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AppPreferences()));
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(equipmentListProvider);
          ref.invalidate(rentalOrdersProvider);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          children: [
            const Text(
              'PINE GROVE',
              style: TextStyle(
                fontFamily: 'Georgia',
                letterSpacing: 2.4,
                fontSize: 12,
                color: KitTheme.bark,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Cones in the bin',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: KitTheme.pine,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Cones, rangers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 16,
                color: Color(0xFF6F6558),
              ),
            ),
            const SizedBox(height: 18),
            equipmentAsync.when(
              data: (equipment) {
                final total = equipment.length;
                final ready = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentAvailable)
                    .length;
                final held = equipment
                    .where((e) => e.status == RentalConstants.equipmentRented)
                    .length;
                final rest = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentMaintenance)
                    .length;
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _GroveChip(label: 'Cones', value: '$total'),
                    _GroveChip(label: 'Ready', value: '$ready'),
                    _GroveChip(label: 'Out', value: '$held'),
                    _GroveChip(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 10),
            rentalsAsync.when(
              data: (rentals) {
                final active = rentals
                    .where((r) => r.status == RentalConstants.statusActive)
                    .length;
                final overdue = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _GroveChip(label: 'Open bins', value: '$active'),
                    _GroveChip(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _GroveAction(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Cone',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const EquipmentFormScreen())),
                ),
                _GroveAction(
                  key: const ValueKey('create_rental_button'),
                  label: 'Open Bin',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CreateRentalScreen())),
                ),
                _GroveAction(
                  key: const ValueKey('add_customer_button'),
                  label: 'Add Ranger',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CustomerFormScreen())),
                ),
                _GroveAction(
                  key: const ValueKey('process_return_button'),
                  label: 'Return Cone',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const RentalListView())),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GroveChip extends StatelessWidget {
  final String label;
  final String value;
  const _GroveChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: KitTheme.cream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: KitTheme.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Georgia',
                  color: Color(0xFF6F6558),
                  fontSize: 14)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Georgia',
                  color: KitTheme.pine,
                  fontSize: 26,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _GroveAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _GroveAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: KitTheme.pine,
          foregroundColor: KitTheme.cream,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: 'Georgia', fontWeight: FontWeight.w700)),
      ),
    );
  }
}
