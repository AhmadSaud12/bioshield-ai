import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class LabReferralScreen extends ConsumerWidget {
  const LabReferralScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.labReferral),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sample ID: SAMPLE-001', style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Text('Animal: ANI-001'),
                    const SizedBox(height: 8),
                    Text('Shed: Shed 1'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: l10n.selectLab),
              items: const [
                DropdownMenuItem(value: 'lab1', child: Text('District Vet Lab')),
                DropdownMenuItem(value: 'lab2', child: Text('State Animal Health Center')),
              ],
              onChanged: (_) {},
            ),
            const SizedBox(height: 24),
            _StatusStep(title: l10n.sampleCollected, active: true),
            _StatusStep(title: l10n.sentToLab, active: false),
            _StatusStep(title: l10n.receivedByLab, active: false),
            _StatusStep(title: l10n.resultsPending, active: false),
            _StatusStep(title: l10n.resultsReceived, active: false),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Text(l10n.sendToLab),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusStep extends StatelessWidget {
  final String title;
  final bool active;

  const _StatusStep({required this.title, required this.active});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.circle, size: 12, color: active ? AppColors.primary : Colors.grey),
        const SizedBox(width: 12),
        Text(title, style: TextStyle(color: active ? AppColors.primary : Colors.grey)),
      ],
    );
  }
}
