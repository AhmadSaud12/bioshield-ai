import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class EscalationScreen extends ConsumerStatefulWidget {
  const EscalationScreen({super.key});

  @override
  ConsumerState<EscalationScreen> createState() => _EscalationScreenState();
}

class _EscalationScreenState extends ConsumerState<EscalationScreen> {
  String? _urgency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.escalateToVet),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Animal: ANI-001', style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text('Shed: Shed 1'),
                  const SizedBox(height: 8),
                  Text('Risk Score: 78/100 — Medium Risk'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _urgency,
            decoration: InputDecoration(labelText: l10n.urgency),
            items: const [
              DropdownMenuItem(value: 'routine', child: Text('Routine')),
              DropdownMenuItem(value: 'urgent', child: Text('Urgent')),
              DropdownMenuItem(value: 'emergency', child: Text('Emergency')),
            ],
            onChanged: (v) => setState(() => _urgency = v),
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 5,
            decoration: InputDecoration(labelText: l10n.description, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.photo_camera),
            label: Text(l10n.attachPhoto),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _urgency == null ? null : () {},
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.alert, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: Text(l10n.sendEscalation),
            ),
          ),
        ],
      ),
    );
  }
}
