import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/providers/sync_status_provider.dart';
import 'package:bioshield_ai/providers/language_provider.dart';
import 'package:bioshield_ai/providers/connectivity_provider.dart';
import 'package:bioshield_ai/providers/sync_provider.dart';
import 'package:bioshield_ai/features/settings/settings_screen.dart';
import 'package:bioshield_ai/features/voice_logging/voice_logging_screen.dart';
import 'package:bioshield_ai/features/qr_scanner/qr_scanner_screen.dart';
import 'package:bioshield_ai/features/manual_log/manual_log_screen.dart';

class DashboardScreen extends ConsumerWidget {
  final String role;

  const DashboardScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final primary = RoleColors.getPrimary(role);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        backgroundColor: primary,
        actions: [
          Stack(
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
              Positioned(right: 8, top: 8, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.alert, shape: BoxShape.circle))),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello, Arjun 👋', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Green Pastures Farm', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              CircleAvatar(backgroundColor: primary.withOpacity(0.12), child: Icon(Icons.person, color: primary)),
            ],
          ),
          const SizedBox(height: 24),
          Text(l10n.todayEntries, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.4, mainAxisSpacing: 12, crossAxisSpacing: 12),
            children: [
              _MetricCard(title: l10n.totalSheds, value: '128', color: primary),
              _MetricCard(title: l10n.logTypeMortality, value: '1', color: AppColors.alert),
              _MetricCard(title: 'Feed Given', value: '95 kg', color: primary),
              _MetricCard(title: 'Disinfection', value: '2/3', color: AppColors.success),
            ],
          ),
          const SizedBox(height: 24),
          Text('Quick Actions', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.4, mainAxisSpacing: 12, crossAxisSpacing: 12),
            children: [
              _ActionCard(title: 'Scan QR', icon: Icons.qr_code_scanner, color: primary, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => QrScannerScreen(role: role)));
              }),
              _ActionCard(title: 'Add Log', icon: Icons.add_circle, color: primary, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ManualLogScreen(role: role)));
              }),
              _ActionCard(title: 'Disinfection Record', icon: Icons.cleaning_services, color: primary, onTap: () {}),
              _ActionCard(title: 'Carcass Disposal Log', icon: Icons.delete_outline, color: primary, onTap: () {}),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.recentEntries, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(onPressed: () {}, child: Text('View all', style: TextStyle(color: primary))),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.cleaning_services, color: primary),
                  title: const Text('Disinfection recorded'),
                  subtitle: const Text('Shed A • 2 hours ago'),
                  trailing: const Icon(Icons.cloud_off, color: AppColors.syncSyncing),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.restaurant, color: AppColors.primary),
                  title: const Text('Feeding completed'),
                  subtitle: const Text('Shed B • 5 hours ago'),
                  trailing: const Icon(Icons.cloud_done, color: AppColors.synced),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.warning, color: AppColors.alert),
                  title: Text(l10n.mortalityWarning),
                  subtitle: const Text('Shed A • 1 day ago'),
                  trailing: const Icon(Icons.cloud_off, color: AppColors.syncSyncing),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primary,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const VoiceLoggingScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _MetricCard({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({required this.title, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: color),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
