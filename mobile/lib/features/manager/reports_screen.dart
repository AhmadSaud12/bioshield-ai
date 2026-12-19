import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/features/manager/add_report_screen.dart';

class ManagerReportsScreen extends ConsumerStatefulWidget {
  final String role;

  const ManagerReportsScreen({super.key, required this.role});

  @override
  ConsumerState<ManagerReportsScreen> createState() => _ManagerReportsScreenState();
}

class _ManagerReportsScreenState extends ConsumerState<ManagerReportsScreen> {
  final List<_ReportCardData> _reports = [
    _ReportCardData(
      icon: Icons.description,
      title: 'Daily Summary Report',
      date: '12 May 2026',
      details: 'Feed: 95kg, Water: 120L, Mortality: 0, Disinfection: 2/3 sheds',
    ),
    _ReportCardData(
      icon: Icons.description,
      title: 'Weekly Health Report',
      date: '5–12 May 2026',
      details: '7 farms monitored, 12 alerts, 3 high-risk zones, 2 vet visits',
    ),
    _ReportCardData(
      icon: Icons.description,
      title: 'Farm Comparison Report',
      date: 'May 2026',
      details: 'Green Pastures: 78/100, Suryam: 65/100, Krishna: 82/100',
    ),
    _ReportCardData(
      icon: Icons.description,
      title: 'Alert Summary Report',
      date: 'May 2026',
      details: 'Total alerts: 45, Resolved: 38, Pending: 7',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('Reports'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reports.length,
              itemBuilder: (context, index) {
                final report = _reports[index];
                return TweenAnimationBuilder(
                  duration: Duration(milliseconds: 300 + (index * 100)),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      _ReportCard(
                        icon: report.icon,
                        title: report.title,
                        date: report.date,
                        details: report.details,
                        onTap: () => _showReportDetails(context, report.title, report.details),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                );
              },
            ),
          ),
          _buildGenerateButton(context),
        ],
      ),
    );
  }

  void _showReportDetails(BuildContext context, String title, String details) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(details),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildGenerateButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () async {
            final newReport = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddReportScreen(role: 'manager')),
            );
            if (newReport != null && newReport is Map<String, String>) {
              setState(() {
                _reports.insert(0, _ReportCardData(
                  icon: Icons.description,
                  title: newReport['title'] ?? 'Custom Report',
                  date: newReport['date'] ?? DateTime.now().toString().split(' ')[0],
                  details: newReport['details'] ?? '',
                ));
              });
            }
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.manager,
            side: const BorderSide(color: AppColors.manager),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Generate Custom Report ›',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _ReportCardData {
  final IconData icon;
  final String title;
  final String date;
  final String details;

  _ReportCardData({
    required this.icon,
    required this.title,
    required this.date,
    required this.details,
  });
}

class _ReportCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;
  final String details;
  final VoidCallback? onTap;

  const _ReportCard({
    required this.icon,
    required this.title,
    required this.date,
    this.details = '',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.manager.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.manager, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (details.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      details,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
