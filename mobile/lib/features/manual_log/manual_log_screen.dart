import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class ManualLogScreen extends ConsumerWidget {
  final String role;

  const ManualLogScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final primary = RoleColors.getPrimary(role);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.manualLogTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            decoration: InputDecoration(labelText: l10n.selectShed),
            items: const [
              DropdownMenuItem(value: 'shed1', child: Text('Shed 1')),
              DropdownMenuItem(value: 'shed2', child: Text('Shed 2')),
            ],
            onChanged: (_) {},
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(labelText: l10n.selectCategory),
            items: [l10n.categoryFeeding, l10n.categoryWatering, l10n.categoryCleaning, l10n.categoryMedication, l10n.categoryVaccination]
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (_) {},
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(labelText: l10n.enterDescription, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: Text(l10n.submit),
            ),
          ),
        ],
      ),
    );
  }
}
