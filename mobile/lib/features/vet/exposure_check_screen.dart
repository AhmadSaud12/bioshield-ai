import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/providers/repository_providers.dart';

class ExposureCheckScreen extends ConsumerStatefulWidget {
  final String role;

  const ExposureCheckScreen({super.key, required this.role});

  @override
  ConsumerState<ExposureCheckScreen> createState() => _ExposureCheckScreenState();
}

class _ExposureCheckScreenState extends ConsumerState<ExposureCheckScreen> {
  String? _selectedFarm;
  bool _isChecking = false;

  final List<String> _farms = ['Green Pastures Farm', 'Suryam Farms', 'Krishna Poultry Farm'];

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
        title: Text(l10n.exposureCheck),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.selectShed,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedFarm,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                      ),
                    ),
                    hint: Text(l10n.selectShed),
                    items: _farms.map((farm) {
                      return DropdownMenuItem(value: farm, child: Text(farm));
                    }).toList(),
                    onChanged: (value) => setState(() => _selectedFarm = value),
                  ),
                  const SizedBox(height: 24),
                  if (_selectedFarm != null) ...[
                    TweenAnimationBuilder(
                      duration: const Duration(milliseconds: 400),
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
                      child: _buildExposureVisualization(),
                    ),
                    const SizedBox(height: 24),
                    _buildExposureStats(),
                    const SizedBox(height: 24),
                    _buildActionButtons(l10n),
                  ] else
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          children: [
                            Icon(Icons.biotech_rounded, size: 80, color: AppColors.textSecondary.withOpacity(0.3)),
                            const SizedBox(height: 24),
                            Text(
                              'Select a farm to check exposure',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.textSecondary,
                                height: 1.6,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExposureVisualization() {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary.withOpacity(0.05),
            AppColors.surface,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: const Icon(
                Icons.home_work,
                size: 48,
                color: AppColors.primary,
              ),
            ),
          ),
          Positioned(
            top: 30,
            left: 30,
            child: _ExposureNode(
              icon: Icons.pets,
              color: AppColors.alert,
              label: 'High Risk',
              size: 50,
            ),
          ),
          Positioned(
            top: 40,
            right: 40,
            child: _ExposureNode(
              icon: Icons.water_drop,
              color: AppColors.warning,
              label: 'Medium',
              size: 40,
            ),
          ),
          Positioned(
            bottom: 50,
            left: 50,
            child: _ExposureNode(
              icon: Icons.cleaning_services,
              color: AppColors.success,
              label: 'Low Risk',
              size: 35,
            ),
          ),
          Positioned(
            bottom: 40,
            right: 30,
            child: _ExposureNode(
              icon: Icons.medical_services,
              color: AppColors.secondary,
              label: 'Vet Center',
              size: 45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExposureStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatItem(
                icon: Icons.people,
                label: 'Exposed',
                value: '12',
                color: AppColors.alert,
              ),
              _StatItem(
                icon: Icons.warning,
                label: 'At Risk',
                value: '5',
                color: AppColors.warning,
              ),
              _StatItem(
                icon: Icons.check_circle,
                label: 'Safe',
                value: '23',
                color: AppColors.success,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _isChecking
                ? null
                : () {
                    setState(() => _isChecking = true);
                    Future.delayed(const Duration(seconds: 2), () {
                      setState(() => _isChecking = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Exposure check completed for $_selectedFarm')),
                      );
                    });
                  },
            icon: _isChecking
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.search),
            label: Text(l10n.exposureCheck),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.vet,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Report generated for $_selectedFarm')),
            );
          },
          icon: const Icon(Icons.download),
          label: const Text('Export'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.surface,
            foregroundColor: AppColors.vet,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: AppColors.vet),
            ),
          ),
        ),
      ],
    );
  }
}

class _ExposureNode extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final double size;

  const _ExposureNode({
    required this.icon,
    required this.color,
    required this.label,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(icon, color: color, size: size * 0.5),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
