// OakPress - Dashboard Screen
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
          loading: () => const Text('OakPress'),
          error: (_, __) => const Text('OakPress'),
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
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          children: [
            const Text(
              'CIDER FLOOR',
              style: TextStyle(
                fontFamily: 'Palatino',
                letterSpacing: 2.2,
                fontSize: 12,
                color: KitTheme.cider,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Oaks under the press',
              style: TextStyle(
                fontFamily: 'Palatino',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: KitTheme.oak,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Oaks, keepers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Palatino',
                fontSize: 16,
                color: Color(0xFF6B5130),
              ),
            ),
            const SizedBox(height: 16),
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
                    _PressPlank(label: 'Oaks on the floor', value: '$total'),
                    _PressPlank(label: 'Ready to press', value: '$ready'),
                    _PressPlank(label: 'Out with keepers', value: '$held'),
                    _PressPlank(label: 'Resting', value: '$rest'),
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
                    _PressPlank(label: 'Open casks', value: '$active'),
                    _PressPlank(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _PressAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Oak',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const EquipmentFormScreen())),
            ),
            _PressAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Cask',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CreateRentalScreen())),
            ),
            _PressAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Keeper',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CustomerFormScreen())),
            ),
            _PressAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Oak',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _PressPlank extends StatelessWidget {
  final String label;
  final String value;
  const _PressPlank({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: KitTheme.cream,
        border: Border(
          left: const BorderSide(color: KitTheme.cider, width: 6),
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
                    fontFamily: 'Palatino',
                    color: Color(0xFF6B5130),
                    fontSize: 16)),
          ),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Palatino',
                  color: KitTheme.oak,
                  fontSize: 24,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _PressAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _PressAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: KitTheme.oak,
            side: const BorderSide(color: KitTheme.oak, width: 1.4),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Palatino', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
