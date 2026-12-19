import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/l10n/app_localizations.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/providers/auth_provider.dart';
import 'package:bioshield_ai/features/role_selection/role_selection_screen.dart';
import 'package:bioshield_ai/features/worker/scan_qr_screen.dart';
import 'package:bioshield_ai/features/worker/add_log_screen.dart';
import 'package:bioshield_ai/features/worker/disinfection_log_screen.dart';
import 'package:bioshield_ai/features/worker/carcass_disposal_log_screen.dart';
import 'package:bioshield_ai/features/worker/my_logs_screen.dart';
import 'package:bioshield_ai/features/worker/alerts_screen.dart';
import 'package:bioshield_ai/features/worker/profile_screen.dart';

class WorkerHomeScreen extends ConsumerStatefulWidget {
  final String role;

  const WorkerHomeScreen({super.key, required this.role});

  @override
  ConsumerState<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends ConsumerState<WorkerHomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _fabController;
  late Animation<double> _fabScale;
  late Animation<double> _fabRotation;
  bool _isFabExpanded = false;

  List<_SpeedDialItem> get _speedDialItems => [
        _SpeedDialItem(
          icon: Icons.mic,
          label: 'Voice Log',
          color: AppColors.worker,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddLogScreen(role: 'worker'))),
        ),
        _SpeedDialItem(
          icon: Icons.qr_code_scanner,
          label: 'Scan QR',
          color: AppColors.vet,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ScanQrScreen(role: 'worker'))),
        ),
        _SpeedDialItem(
          icon: Icons.sanitizer,
          label: 'Disinfection',
          color: AppColors.success,
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DisinfectionLogScreen(role: 'worker'))),
        ),
      ];

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fabScale = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _fabController, curve: Curves.elasticOut),
    );
    _fabRotation = Tween<double>(begin: 0.0, end: 0.75).animate(
      CurvedAnimation(parent: _fabController, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final userName = authState.userName ?? 'Worker';
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => _showLogoutDialog(context),
        ),
        title: Text(
          '${l10n.hello}, $userName',
          style: AppTextStyles.headlineMedium.copyWith(color: AppColors.textPrimary),
        ),
      ),
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeInOutCubic,
            switchOutCurve: Curves.easeInOutCubic,
            child: _buildBody(),
          ),
          if (_isFabExpanded)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isFabExpanded = false;
                    _fabController.reverse();
                  });
                },
                child: Container(
                  color: Colors.black.withValues(alpha: 0.3),
                ),
              ),
            ),
          if (_isFabExpanded)
            Positioned(
              right: 16,
              bottom: 80,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(_speedDialItems.length, (index) {
                  final item = _speedDialItems[_speedDialItems.length - 1 - index];
                  return TweenAnimationBuilder(
                    duration: Duration(milliseconds: 200 + (index * 50)),
                    tween: Tween<double>(begin: 0, end: 1),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(20 * (1 - value), 0),
                          child: child,
                        ),
                      );
                    },
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isFabExpanded = false;
                          _fabController.reverse();
                        });
                        HapticFeedback.lightImpact();
                        item.onTap();
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          boxShadow: AppShadows.medium,
                        ),
                        child: Row(
                          children: [
                            Text(
                              item.label,
                              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [item.color.withValues(alpha: 0.15), item.color.withValues(alpha: 0.05)],
                                ),
                                borderRadius: BorderRadius.circular(AppRadius.full),
                              ),
                              child: Icon(item.icon, size: 20, color: item.color),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _buildFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHome();
      case 1:
        return MyLogsScreen(role: 'worker');
      case 3:
        return const AlertsScreen(role: 'worker');
      case 4:
        return const ProfileScreen(role: 'worker');
      default:
        return _buildHome();
    }
  }

  Widget _buildHome() {
    final l10n = context.l10n;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: AppSpacing.xl),
            _buildTodaysOverview(),
            const SizedBox(height: AppSpacing.xl),
            _buildQuickActions(),
            const SizedBox(height: AppSpacing.xl),
            _buildEmergencyAlert(l10n),
            const SizedBox(height: AppSpacing.xl),
            _buildRecentActivity(),
            const SizedBox(height: AppSpacing.huge),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyAlert(AppLocalizations l10n) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 600),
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
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          _showEmergencyAlertDialog(context, l10n);
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.alert, Color(0xFFB71C1C)],
            ),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.glow(AppColors.alert, opacity: 0.4),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.emergencyAlert,
                      style: AppTextStyles.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.sendReportToVet,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmergencyAlertDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.alert, size: 28),
            const SizedBox(width: AppSpacing.sm),
            Text(l10n.emergencyAlert, style: AppTextStyles.titleMedium.copyWith(color: AppColors.alert)),
          ],
        ),
        content: Text(l10n.emergencyMessage, style: AppTextStyles.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.no, style: AppTextStyles.labelMedium),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.alert,
                  content: Text('${l10n.sendReportToVet}: ${l10n.savedSuccessfully}'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.alert,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.yes),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final l10n = context.l10n;
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 600),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${l10n.hello}, Arjun',
                style: AppTextStyles.headlineMedium.copyWith(color: AppColors.textPrimary),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.farmName,
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
          _HeaderAvatar(),
        ],
      ),
    );
  }

  Widget _buildTodaysOverview() {
    final l10n = context.l10n;
    final stats = [
      _StatData(icon: Icons.pets, label: l10n.animals, value: '128', color: AppColors.worker),
      _StatData(icon: Icons.heart_broken, label: l10n.mortality, value: '1', color: AppColors.alert),
      _StatData(icon: Icons.grain, label: l10n.feedGiven, value: '95 kg', color: AppColors.warning),
      _StatData(icon: Icons.check_circle, label: l10n.disinfection, value: '2/3', color: AppColors.success),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.todaysOverview,
          style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.6,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
          ),
          itemCount: stats.length,
          itemBuilder: (context, index) {
            return _AnimatedStatCell(
              data: stats[index],
              index: index,
              baseDelay: 200,
            );
          },
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    final l10n = context.l10n;
    final actions = [
      _ActionData(
        title: l10n.scanQR,
        subtitle: 'Gate / Shed',
        icon: Icons.qr_code_scanner,
        color: AppColors.worker,
        gradient: AppGradients.workerGradient,
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ScanQrScreen(role: 'worker'))),
      ),
      _ActionData(
        title: l10n.addLog,
        subtitle: 'Voice / Manual',
        icon: Icons.mic,
        color: AppColors.primaryDark,
        gradient: AppGradients.workerGradient,
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddLogScreen(role: 'worker'))),
      ),
      _ActionData(
        title: l10n.disinfectionLog,
        subtitle: l10n.disinfectionRecord,
        icon: Icons.sanitizer,
        color: AppColors.worker,
        gradient: AppGradients.workerGradient,
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DisinfectionLogScreen(role: 'worker'))),
      ),
      _ActionData(
        title: l10n.carcassLog,
        subtitle: l10n.carcassRecord,
        icon: Icons.delete_outline,
        color: AppColors.alert,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.alert, AppColors.warning],
        ),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CarcassDisposalLogScreen(role: 'worker'))),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.quickActions,
          style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.4,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            return _AnimatedActionCard(
              data: actions[index],
              index: index,
              baseDelay: 600,
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentActivity() {
    final l10n = context.l10n;
    final activities = [
      _ActivityData(icon: Icons.check_circle, iconColor: AppColors.worker, title: l10n.disinfectionRecorded, subtitle: 'Shed 2 • 10:15 AM'),
      _ActivityData(icon: Icons.grain, iconColor: AppColors.warning, title: l10n.feedLogAdded, subtitle: 'Shed 1 • 09:30 AM'),
      _ActivityData(icon: Icons.person, iconColor: AppColors.vet, title: l10n.visitorEntry, subtitle: 'Ravi Kumar • 09:10 AM'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.recentActivity,
              style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary),
            ),
            TextButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                setState(() => _currentIndex = 1);
              },
              child: Text(
                l10n.viewAll,
                style: AppTextStyles.labelMedium.copyWith(color: AppColors.worker),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            children: List.generate(activities.length, (index) {
              return _AnimatedActivityRow(
                data: activities[index],
                index: index,
                baseDelay: 1000,
                showDivider: index < activities.length - 1,
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: AppElevation.xl,
            offset: const Offset(0, -AppElevation.md),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home,
                label: l10n.home,
                isActive: _currentIndex == 0,
                activeColor: AppColors.worker,
                onTap: () => setState(() => _currentIndex = 0),
              ),
              _NavItem(
                icon: Icons.description,
                label: l10n.logs,
                isActive: _currentIndex == 1,
                activeColor: AppColors.worker,
                onTap: () => setState(() => _currentIndex = 1),
              ),
              const SizedBox(width: 56),
              _NavItem(
                icon: Icons.notifications,
                label: l10n.alerts,
                isActive: _currentIndex == 3,
                activeColor: AppColors.worker,
                badgeCount: 5,
                onTap: () => setState(() => _currentIndex = 3),
              ),
              _NavItem(
                icon: Icons.person,
                label: l10n.profile,
                isActive: _currentIndex == 4,
                activeColor: AppColors.worker,
                onTap: () => setState(() => _currentIndex = 4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFab() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() {
          _isFabExpanded = !_isFabExpanded;
          if (_isFabExpanded) {
            _fabController.forward();
          } else {
            _fabController.reverse();
          }
        });
      },
      child: AnimatedBuilder(
        animation: _fabController,
        builder: (context, child) {
          return Transform.scale(
            scale: _fabScale.value,
            child: Transform.rotate(
              angle: _fabRotation.value * math.pi / 2,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppGradients.workerGradient,
                  boxShadow: AppShadows.glow(AppColors.worker, opacity: 0.5),
                ),
                child: Icon(
                  _isFabExpanded ? Icons.close : Icons.add,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.changeRole, style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary)),
        content: Text(l10n.changeRoleMessage, style: AppTextStyles.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.no, style: AppTextStyles.labelMedium),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
              );
            },
            child: Text(l10n.yes, style: AppTextStyles.labelMedium.copyWith(color: AppColors.alert)),
          ),
        ],
      ),
    );
  }
}

class _HeaderAvatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppGradients.workerGradient,
          boxShadow: AppShadows.glow(AppColors.worker, opacity: 0.3),
        ),
        child: const Icon(Icons.person, color: Colors.white, size: 22),
      ),
    );
  }
}

class _AnimatedStatCell extends StatefulWidget {
  final _StatData data;
  final int index;
  final int baseDelay;

  const _AnimatedStatCell({
    required this.data,
    required this.index,
    required this.baseDelay,
  });

  @override
  State<_AnimatedStatCell> createState() => _AnimatedStatCellState();
}

class _AnimatedStatCellState extends State<_AnimatedStatCell> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _slideAnimation = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    Future.delayed(Duration(milliseconds: widget.baseDelay + (widget.index * 120)), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value * (1 - _fadeAnimation.value)),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                boxShadow: AppShadows.soft,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [widget.data.color.withValues(alpha: 0.15), widget.data.color.withValues(alpha: 0.05)],
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Icon(widget.data.icon, size: 20, color: widget.data.color),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    widget.data.label,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  _AnimatedCounter(
                    value: widget.data.value,
                    color: widget.data.color,
                    style: AppTextStyles.headlineMedium,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AnimatedCounter extends StatefulWidget {
  final String value;
  final Color color;
  final TextStyle style;

  const _AnimatedCounter({
    required this.value,
    required this.color,
    required this.style,
  });

  @override
  State<_AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<_AnimatedCounter> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _counterAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    final numericPart = int.tryParse(widget.value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    _counterAnimation = IntTween(begin: 0, end: numericPart).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _counterAnimation,
      builder: (context, child) {
        final suffix = widget.value.replaceAll(RegExp(r'^[0-9]+'), '');
        return Text(
          '${_counterAnimation.value}$suffix',
          style: widget.style.copyWith(color: widget.color),
        );
      },
    );
  }
}

class _AnimatedActionCard extends StatefulWidget {
  final _ActionData data;
  final int index;
  final int baseDelay;

  const _AnimatedActionCard({
    required this.data,
    required this.index,
    required this.baseDelay,
  });

  @override
  State<_AnimatedActionCard> createState() => _AnimatedActionCardState();
}

class _AnimatedActionCardState extends State<_AnimatedActionCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    Future.delayed(Duration(milliseconds: widget.baseDelay + (widget.index * 100)), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.scale(
            scale: _scaleAnimation.value * (_isPressed ? 0.95 : 1.0),
            child: GestureDetector(
              onTapDown: (_) => setState(() => _isPressed = true),
              onTapUp: (_) {
                setState(() => _isPressed = false);
                HapticFeedback.lightImpact();
                widget.data.onTap();
              },
              onTapCancel: () => setState(() => _isPressed = false),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  gradient: widget.data.gradient,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  boxShadow: AppShadows.glow(widget.data.color, opacity: 0.25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: Icon(widget.data.icon, color: Colors.white, size: 24),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      widget.data.title,
                      style: AppTextStyles.labelMedium.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                    if (widget.data.subtitle.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        widget.data.subtitle,
                        style: AppTextStyles.bodySmall.copyWith(color: Colors.white.withValues(alpha: 0.85)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AnimatedActivityRow extends StatefulWidget {
  final _ActivityData data;
  final int index;
  final int baseDelay;
  final bool showDivider;

  const _AnimatedActivityRow({
    required this.data,
    required this.index,
    required this.baseDelay,
    this.showDivider = false,
  });

  @override
  State<_AnimatedActivityRow> createState() => _AnimatedActivityRowState();
}

class _AnimatedActivityRowState extends State<_AnimatedActivityRow> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    Future.delayed(Duration(milliseconds: widget.baseDelay + (widget.index * 120)), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.data.iconColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(widget.data.icon, color: widget.data.iconColor, size: 20),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.data.title,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        widget.data.subtitle,
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (widget.showDivider)
            Divider(
              height: 1,
              indent: AppSpacing.xl + AppSpacing.md + AppSpacing.md,
              color: const Color(0xFFE0E0E0),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final int? badgeCount;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.activeColor,
    this.badgeCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: isActive ? activeColor.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Icon(
                  icon,
                  color: isActive ? activeColor : AppColors.textSecondary,
                  size: 24,
                ),
                if (badgeCount != null)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(
                        color: AppColors.alert,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$badgeCount',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.labelMedium.copyWith(
                color: isActive ? activeColor : AppColors.textSecondary,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatData {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  _StatData({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });
}

class _ActionData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Gradient gradient;
  final VoidCallback onTap;

  _ActionData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.onTap,
  });
}

class _ActivityData {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  _ActivityData({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });
}

class _SpeedDialItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _SpeedDialItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
