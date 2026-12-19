import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class AdvisoryFeedScreen extends ConsumerWidget {
  const AdvisoryFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.advisories)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _AdvisoryCard(
            title: 'Increase ventilation in Shed 2',
            message: 'Humidity levels are rising. Increase ventilation to prevent respiratory issues.',
            priority: 'high',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _AdvisoryCard(
            title: 'Schedule deworming',
            message: 'Deworming is due in 3 days for Zone C poultry.',
            priority: 'medium',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _AdvisoryCard(
            title: 'Outbreak nearby',
            message: 'Avian flu reported 4km NW. Restrict visitor entry.',
            priority: 'critical',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _AdvisoryCard extends StatelessWidget {
  final String title;
  final String message;
  final String priority;
  final VoidCallback onTap;

  const _AdvisoryCard({required this.title, required this.message, required this.priority, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color color = AppColors.warning;
    if (priority == 'high' || priority == 'critical') color = AppColors.alert;
    if (priority == 'medium') color = AppColors.warning;

    return Card(
      color: color.withOpacity(0.08),
      child: ListTile(
        leading: Icon(Icons.notifications_active, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(message),
        onTap: onTap,
      ),
    );
  }
}
