import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class FarmHealthAnalyticsScreen extends ConsumerWidget {
  final String role;

  const FarmHealthAnalyticsScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final primary = RoleColors.getPrimary(role);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.herdProfile)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            decoration: InputDecoration(labelText: 'All Farms'),
            items: const [
              DropdownMenuItem(value: 'all', child: Text('All Farms')),
            ],
            onChanged: (_) {},
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Health Score Trend', style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  Container(
                    height: 180,
                    color: Colors.grey[100],
                    child: const Center(child: Text('Line chart placeholder')),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Top Risk Factors', style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.warning, color: AppColors.alert),
                  title: const Text('Mortality Rate'),
                  trailing: Chip(label: Text('High', style: TextStyle(color: Colors.white)), backgroundColor: AppColors.alert),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.restaurant, color: AppColors.warning),
                  title: const Text('Feed Intake Drop'),
                  trailing: Chip(label: Text('Medium', style: TextStyle(color: Colors.white)), backgroundColor: AppColors.warning),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
