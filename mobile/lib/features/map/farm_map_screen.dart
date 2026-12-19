import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class FarmMapScreen extends ConsumerWidget {
  const FarmMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.mapView)),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.green[50],
              child: const Center(child: Text('Map view placeholder — integrate map SDK here')),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: _LegendItem(color: Colors.green, label: l10n.lowRisk)),
                    Expanded(child: _LegendItem(color: Colors.orange, label: l10n.mediumRisk)),
                    Expanded(child: _LegendItem(color: Colors.red, label: l10n.highRisk)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: _LegendItem(color: Colors.purple, label: l10n.zoonoticRisk)),
                    Expanded(child: _LegendItem(color: Colors.grey, label: l10n.vetCenter)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
