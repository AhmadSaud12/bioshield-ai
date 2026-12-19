import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';

class QrScannerScreen extends ConsumerWidget {
  final String role;

  const QrScannerScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final primary = RoleColors.getPrimary(role);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.scanTitle)),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.black87,
              child: Stack(
                children: [
                  Center(
                    child: Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(border: Border.all(color: Colors.white.withOpacity(0.4), width: 2)),
                      child: const Center(child: Text('QR preview placeholder', style: TextStyle(color: Colors.white54))),
                    ),
                  ),
                  Positioned(
                    bottom: 32,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Text('SHED-2', style: TextStyle(color: primary, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(l10n.pointCamera, style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.flash_on)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
