// SaltCrate - Dashboard Screen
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
          loading: () => const Text('SaltCrate'),
          error: (_, __) => const Text('SaltCrate'),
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
              'SALT YARD',
              style: TextStyle(
                fontFamily: 'Futura',
                letterSpacing: 2.6,
                fontSize: 12,
                color: KitTheme.brine,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Crates by the pan',
              style: TextStyle(
                fontFamily: 'Futura',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: KitTheme.charcoal,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Salts, salters, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Futura',
                fontSize: 15,
                color: Color(0xFF7A746A),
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
                    _YardRow(label: 'Salts', value: '$total'),
                    _YardRow(label: 'Ready', value: '$ready'),
                    _YardRow(label: 'Out', value: '$held'),
                    _YardRow(label: 'Resting', value: '$rest'),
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
                    _YardRow(label: 'Open crates', value: '$active'),
                    _YardRow(label: 'Overdue', value: '$overdue'),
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
                _YardAction(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Salt',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const EquipmentFormScreen())),
                ),
                _YardAction(
                  key: const ValueKey('create_rental_button'),
                  label: 'Open Crate',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CreateRentalScreen())),
                ),
                _YardAction(
                  key: const ValueKey('add_customer_button'),
                  label: 'Add Salter',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CustomerFormScreen())),
                ),
                _YardAction(
                  key: const ValueKey('process_return_button'),
                  label: 'Return Salt',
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

class _YardRow extends StatelessWidget {
  final String label;
  final String value;
  const _YardRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: KitTheme.salt,
        border: Border(
          left: BorderSide(color: KitTheme.brine, width: 4),
          top: BorderSide(color: KitTheme.line),
          right: BorderSide(color: KitTheme.line),
          bottom: BorderSide(color: KitTheme.line),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontFamily: 'Futura',
                    color: KitTheme.charcoal,
                    fontSize: 16)),
          ),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Futura',
                  color: KitTheme.brine,
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _YardAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _YardAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: KitTheme.brine,
          side: const BorderSide(color: KitTheme.brine, width: 1.4),
          shape: const RoundedRectangleBorder(),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: 'Futura', fontWeight: FontWeight.w700)),
      ),
    );
  }
}
