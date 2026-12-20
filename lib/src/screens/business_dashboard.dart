// GrainLoft - Dashboard Screen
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
          loading: () => const Text('GrainLoft'),
          error: (_, __) => const Text('GrainLoft'),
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
              'GRAIN LOFT',
              style: TextStyle(
                fontFamily: 'Baskerville',
                letterSpacing: 2.8,
                fontSize: 12,
                color: KitTheme.wheat,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Sacks in the loft',
              style: TextStyle(
                fontFamily: 'Baskerville',
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: KitTheme.navy,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Grains, keepers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Baskerville',
                fontSize: 16,
                color: Color(0xFF6B5A32),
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
                return GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.55,
                  children: [
                    _LoftTile(label: 'Grains', value: '$total'),
                    _LoftTile(label: 'Ready', value: '$ready'),
                    _LoftTile(label: 'Out', value: '$held'),
                    _LoftTile(label: 'Resting', value: '$rest'),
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
                return Row(
                  children: [
                    Expanded(child: _LoftTile(label: 'Open sacks', value: '$active')),
                    const SizedBox(width: 10),
                    Expanded(child: _LoftTile(label: 'Overdue', value: '$overdue')),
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
                _LoftAction(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Grain',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const EquipmentFormScreen())),
                ),
                _LoftAction(
                  key: const ValueKey('create_rental_button'),
                  label: 'Open Sack',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CreateRentalScreen())),
                ),
                _LoftAction(
                  key: const ValueKey('add_customer_button'),
                  label: 'Add Keeper',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CustomerFormScreen())),
                ),
                _LoftAction(
                  key: const ValueKey('process_return_button'),
                  label: 'Return Grain',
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

class _LoftTile extends StatelessWidget {
  final String label;
  final String value;
  const _LoftTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: KitTheme.cream,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: KitTheme.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Baskerville',
                  color: Color(0xFF6B5A32),
                  fontSize: 14)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Baskerville',
                  color: KitTheme.navy,
                  fontSize: 28,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _LoftAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _LoftAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: KitTheme.navy,
          foregroundColor: KitTheme.cream,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: 'Baskerville', fontWeight: FontWeight.w700)),
      ),
    );
  }
}
