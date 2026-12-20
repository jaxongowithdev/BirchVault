// BirchVault - Settings Screen
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../services/app_providers.dart';
import '../database/rental_database.dart';
import '../services/demo_data_service.dart';
import '../services/backup_service.dart';

const String privacyPolicyUrl =
    'https://freeprivacyone.netdummy.org/BIRCHVAULT_privacy.html';

class AppPreferences extends ConsumerWidget {
  const AppPreferences({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);
    final database = ref.read(databaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: settingsAsync.when(
        data: (settings) => ListView(
          children: [
            // Business Information
            const ListTile(
              title: Text(
                'Business Information',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.business),
              title: const Text('Vault Name'),
              subtitle: Text(settings.businessName),
              trailing: const Icon(Icons.edit),
              onTap: () => _showEditDialog(
                context,
                'Vault Name',
                settings.businessName,
                (value) async {
                  await database.updateSettings(
                    AppSettingsCompanion(
                      id: drift.Value(settings.id),
                      businessName: drift.Value(value),
                    ),
                  );
                  ref.invalidate(settingsProvider);
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Phone'),
              subtitle: Text(settings.businessPhone ?? 'Not set'),
              trailing: const Icon(Icons.edit),
              onTap: () => _showEditDialog(
                context,
                'Business Phone',
                settings.businessPhone ?? '',
                (value) async {
                  await database.updateSettings(
                    AppSettingsCompanion(
                      id: drift.Value(settings.id),
                      businessPhone: drift.Value(value.isEmpty ? null : value),
                    ),
                  );
                  ref.invalidate(settingsProvider);
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(settings.businessEmail ?? 'Not set'),
              trailing: const Icon(Icons.edit),
              onTap: () => _showEditDialog(
                context,
                'Business Email',
                settings.businessEmail ?? '',
                (value) async {
                  await database.updateSettings(
                    AppSettingsCompanion(
                      id: drift.Value(settings.id),
                      businessEmail: drift.Value(value.isEmpty ? null : value),
                    ),
                  );
                  ref.invalidate(settingsProvider);
                },
              ),
            ),
            const Divider(),
            // App Settings
            const ListTile(
              title: Text(
                'App Settings',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text('Currency'),
              subtitle: Text(settings.currencyCode),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _showCurrencyDialog(context, settings, (currency) async {
                await database.updateSettings(
                  AppSettingsCompanion(
                    id: drift.Value(settings.id),
                    currencyCode: drift.Value(currency),
                  ),
                );
                ref.invalidate(settingsProvider);
              }),
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notifications'),
              subtitle: Text(settings.notificationEnabled ? 'Enabled' : 'Disabled'),
              trailing: Switch(
                key: const ValueKey('notification_toggle'),
                value: settings.notificationEnabled,
                onChanged: (value) async {
                  await database.updateSettings(
                    AppSettingsCompanion(
                      id: drift.Value(settings.id),
                      notificationEnabled: drift.Value(value),
                    ),
                  );
                  ref.invalidate(settingsProvider);
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.alarm),
              title: const Text('Return Reminder'),
              subtitle: Text('${settings.defaultReminderDays} day(s) before'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _showReminderDialog(context, settings, (days) async {
                await database.updateSettings(
                  AppSettingsCompanion(
                    id: drift.Value(settings.id),
                    defaultReminderDays: drift.Value(days),
                  ),
                );
                ref.invalidate(settingsProvider);
              }),
            ),
            ListTile(
              leading: const Icon(Icons.palette),
              title: const Text('Theme'),
              subtitle: Text(_formatThemeMode(settings.themeMode)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _showThemeDialog(context, settings, (mode) async {
                await database.updateSettings(
                  AppSettingsCompanion(
                    id: drift.Value(settings.id),
                    themeMode: drift.Value(mode),
                  ),
                );
                ref.invalidate(settingsProvider);
              }),
            ),
            const Divider(),
            // Data Management
            const ListTile(
              title: Text(
                'Data Management',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.backup),
              title: const Text('Backup Data'),
              subtitle: const Text('Export all data to JSON file'),
              onTap: () async {
                try {
                  final backupService = BackupService(database);
                  await backupService.exportBackup();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Backup created and shared successfully')),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Backup failed: $e')),
                    );
                  }
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.restore),
              title: const Text('Restore Data'),
              subtitle: const Text('Import data from backup file'),
              onTap: () async {
                try {
                  final result = await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: ['json'],
                  );

                  if (result != null && result.files.single.path != null) {
                    final file = File(result.files.single.path!);
                    final contents = await file.readAsString();
                    final backup = jsonDecode(contents) as Map<String, dynamic>;

                    if (context.mounted) {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Restore Backup'),
                          content: const Text(
                            'This will add data from the backup file. Continue?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Restore'),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true && context.mounted) {
                        final backupService = BackupService(database);
                        await backupService.restoreBackup(backup);

                        // Invalidate all providers to refresh UI
                        ref.invalidate(equipmentListProvider);
                        ref.invalidate(customersListProvider);
                        ref.invalidate(rentalOrdersProvider);
                        ref.invalidate(categoriesProvider);

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Backup restored successfully')),
                          );
                        }
                      }
                    }
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Restore failed: $e')),
                    );
                  }
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.download),
              title: const Text('Export Reports'),
              subtitle: const Text('Export chest data as CSV'),
              onTap: () async {
                try {
                  final rentals = await database.getAllRentalOrders();
                  final customers = await database.getAllCustomers();

                  // Create CSV content
                  final csv = StringBuffer();
                  csv.writeln('Chest Number,Warden,Start Date,Return Date,Status,Amount,Fee');

                  for (final rental in rentals) {
                    final customer = customers.firstWhere((c) => c.id == rental.customerId);
                    csv.writeln(
                      '${rental.orderNumber},'
                      '${customer.name},'
                      '${DateFormat('yyyy-MM-dd').format(rental.startDate)},'
                      '${DateFormat('yyyy-MM-dd').format(rental.expectedReturnDate)},'
                      '${rental.status},'
                      '${rental.estimatedRentalCharge},'
                      '${rental.totalDeposit}'
                    );
                  }

                  // Save and share
                  final directory = await getApplicationDocumentsDirectory();
                  final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-').split('.')[0];
                  final filePath = '${directory.path}/rentals_$timestamp.csv';
                  final file = File(filePath);
                  await file.writeAsString(csv.toString());

                  await Share.shareXFiles([XFile(filePath)], text: 'Chests Report');

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Report exported successfully')),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Export failed: $e')),
                    );
                  }
                }
              },
            ),
            const Divider(),
            // Demo Data
            const ListTile(
              title: Text(
                'Demo Data',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.cloud_download),
              title: const Text('Load Demo Data'),
              subtitle: const Text('Add sample birches, wardens, and chests'),
              onTap: () async {
                final database = ref.read(databaseProvider);
                final demoService = DemoDataService(database);
                try {
                  await demoService.loadDemoData();
                  ref.invalidate(equipmentListProvider);
                  ref.invalidate(customersListProvider);
                  ref.invalidate(rentalOrdersProvider);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Demo data loaded successfully')),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e')),
                    );
                  }
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_sweep, color: Colors.red),
              title: const Text('Clear All Data', style: TextStyle(color: Colors.red)),
              subtitle: const Text('Delete all birches, wardens, and chests'),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Clear All Data'),
                    content: const Text('Are you sure? This will delete ALL birches, wardens, and chests. This action cannot be undone.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        onPressed: () async {
                          final database = ref.read(databaseProvider);
                          final demoService = DemoDataService(database);
                          await demoService.clearAllData();
                          ref.invalidate(equipmentListProvider);
                          ref.invalidate(customersListProvider);
                          ref.invalidate(rentalOrdersProvider);
                          if (context.mounted) {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('All data cleared')),
                            );
                          }
                        },
                        child: const Text('Yes, Clear All'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const Divider(),
            // About
            const ListTile(
              title: Text(
                'About',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.info),
              title: Text('App Version'),
              subtitle: Text('1.0.0+1'),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip),
              title: const Text('Privacy Policy'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Privacy Policy'),
                  content: const SingleChildScrollView(
                    child: Text(
                      'BirchVault Privacy Policy\n$privacyPolicyUrl\n\n'
                      '1. Data Storage:\n'
                      'All your data is stored locally on your device. We do not collect, transmit, or store any data on external servers.\n\n'
                      '2. Offline Operation:\n'
                      'BirchVault works completely offline. No internet connection is required or used.\n\n'
                      '3. Data Ownership:\n'
                      'You own all data created in BirchVault. You can export, backup, and delete your data at any time.\n\n'
                      '4. No Tracking:\n'
                      'We do not use analytics, tracking, or advertising services.\n\n'
                      '5. Backups:\n'
                      'Backups you create are stored only where you choose to save them.',
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.support),
              title: const Text('Support'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Support'),
                  content: const SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('BirchVault Support\n', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('Version: 1.0.0\n'),
                        Text('Need help?\n'),
                        Text('• Check the user guide in each section\n'),
                        Text('• Use Demo Data to see examples\n'),
                        Text('• Backup your data regularly\n'),
                        SizedBox(height: 16),
                        Text('Features:\n', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('✓ Birch Management\n'),
                        Text('✓ Warden Management\n'),
                        Text('✓ Order Tracking\n'),
                        Text('✓ Birch Return\n'),
                        Text('✓ Birch Fee Records\n'),
                        Text('✓ Backup & Restore\n'),
                        SizedBox(height: 16),
                        Text('Thank you for using BirchVault!'),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }

  String _formatThemeMode(String mode) {
    return mode[0].toUpperCase() + mode.substring(1);
  }

  void _showEditDialog(
    BuildContext context,
    String title,
    String currentValue,
    Function(String) onSave,
  ) {
    final controller = TextEditingController(text: currentValue);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit $title'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: title),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              onSave(controller.text);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showThemeDialog(
    BuildContext context,
    AppSetting settings,
    Function(String) onSelect,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Light'),
              value: 'light',
              groupValue: settings.themeMode,
              onChanged: (value) {
                if (value != null) {
                  onSelect(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Dark'),
              value: 'dark',
              groupValue: settings.themeMode,
              onChanged: (value) {
                if (value != null) {
                  onSelect(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('System'),
              value: 'system',
              groupValue: settings.themeMode,
              onChanged: (value) {
                if (value != null) {
                  onSelect(value);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCurrencyDialog(
    BuildContext context,
    AppSetting settings,
    Function(String) onSelect,
  ) {
    final currencies = ['USD', 'EUR', 'GBP', 'JPY', 'AUD', 'CAD', 'CHF', 'CNY', 'INR', 'VND'];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Currency'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: currencies.map((currency) {
              return RadioListTile<String>(
                title: Text(currency),
                value: currency,
                groupValue: settings.currencyCode,
                onChanged: (value) {
                  if (value != null) {
                    onSelect(value);
                    Navigator.pop(context);
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showReminderDialog(
    BuildContext context,
    AppSetting settings,
    Function(int) onSelect,
  ) {
    final days = [1, 2, 3, 5, 7, 14];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chest Reminder'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: days.map((day) {
            return RadioListTile<int>(
              title: Text('$day day(s) before'),
              value: day,
              groupValue: settings.defaultReminderDays,
              onChanged: (value) {
                if (value != null) {
                  onSelect(value);
                  Navigator.pop(context);
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
