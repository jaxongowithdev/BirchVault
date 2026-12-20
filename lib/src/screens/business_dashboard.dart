// CedarBin - Dashboard Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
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
          loading: () => const Text('CedarBin'),
          error: (_, __) => const Text('CedarBin'),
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
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: [
            const Text(
              'CEDAR BINROOM',
              style: TextStyle(
                fontFamily: 'Didot',
                letterSpacing: 2.4,
                fontSize: 12,
                color: Color(0xFF6B3A2A),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Chests on the rack',
              style: TextStyle(
                fontFamily: 'Didot',
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C211C),
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Chests, stewards, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Didot',
                fontSize: 16,
                color: Color(0xFF7A6A5C),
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
                return Column(
                  children: [
                    _CedarStat(label: 'Chests', value: '$total'),
                    _CedarStat(label: 'Ready', value: '$ready'),
                    _CedarStat(label: 'On hold', value: '$held'),
                    _CedarStat(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            rentalsAsync.when(
              data: (rentals) {
                final active = rentals
                    .where((r) => r.status == RentalConstants.statusActive)
                    .length;
                final overdue = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                return Column(
                  children: [
                    _CedarStat(label: 'Open holds', value: '$active'),
                    _CedarStat(label: 'Overdue', value: '$overdue'),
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
                _CedarAction(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Chest',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const EquipmentFormScreen())),
                ),
                _CedarAction(
                  key: const ValueKey('create_rental_button'),
                  label: 'Open Hold',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CreateRentalScreen())),
                ),
                _CedarAction(
                  key: const ValueKey('add_customer_button'),
                  label: 'Add Steward',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CustomerFormScreen())),
                ),
                _CedarAction(
                  key: const ValueKey('process_return_button'),
                  label: 'Return Chest',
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

class _CedarStat extends StatelessWidget {
  final String label;
  final String value;
  const _CedarStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 1),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      color: const Color(0xFFF4E8D4),
      child: Row(
        children: [
          Container(width: 8, height: 8, color: const Color(0xFF7A8F62)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontFamily: 'Didot',
                    color: Color(0xFF2C211C),
                    fontSize: 16)),
          ),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Didot',
                  color: Color(0xFF6B3A2A),
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _CedarAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _CedarAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF6B3A2A),
          side: const BorderSide(color: Color(0xFF6B3A2A), width: 1.4),
          shape: const RoundedRectangleBorder(),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: 'Didot', fontWeight: FontWeight.w700)),
      ),
    );
  }
}
