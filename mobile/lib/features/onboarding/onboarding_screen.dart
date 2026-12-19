import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/features/role_selection/role_selection_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _indicatorController;

  final List<OnboardingModel> _pages = [
    OnboardingModel(
      icon: Icons.mic_rounded,
      title: 'Voice Logging',
      description: 'Log farm activities hands-free with voice commands. Just speak and let AI do the rest.',
      color: AppColors.worker,
      gradient: AppGradients.workerGradient,
    ),
    OnboardingModel(
      icon: Icons.qr_code_scanner_rounded,
      title: 'QR Scanner',
      description: 'Scan QR codes on sheds to instantly log entries and track animal movements.',
      color: AppColors.vet,
      gradient: AppGradients.vetGradient,
    ),
    OnboardingModel(
      icon: Icons.analytics_rounded,
      title: 'Real-time Analytics',
      description: 'Monitor farm health, track alerts, and make data-driven decisions with live dashboards.',
      color: AppColors.manager,
      gradient: AppGradients.managerGradient,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _indicatorController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _indicatorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                  HapticFeedback.lightImpact();
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index], index);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => _AnimatedIndicator(
                        isActive: _currentPage == index,
                        index: index,
                        currentIndex: _currentPage,
                      ),
                    ),
                  ),
                  _buildNextButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextButton() {
    final isLast = _currentPage == _pages.length - 1;
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        if (isLast) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) => const RoleSelectionScreen(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
              transitionDuration: const Duration(milliseconds: 500),
            ),
          );
        } else {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOutCubic,
          );
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          gradient: isLast ? AppGradients.aurora : AppGradients.workerGradient,
          borderRadius: BorderRadius.circular(AppRadius.full),
          boxShadow: AppShadows.glow(AppColors.worker),
        ),
        child: Text(
          isLast ? 'Get Started' : 'Next',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingModel model, int index) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder(
              duration: const Duration(milliseconds: 800),
              curve: Curves.elasticOut,
              tween: Tween<double>(begin: 0.5, end: 1.0),
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 2000),
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: model.gradient,
                      boxShadow: AppShadows.glow(model.color),
                    ),
                    child: Icon(
                      model.icon,
                      size: 72,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.xxl),
            Text(
              model.title,
              style: AppTextStyles.displayMedium.copyWith(color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              model.description,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
                height: 1.7,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedIndicator extends StatelessWidget {
  final bool isActive;
  final int index;
  final int currentIndex;

  const _AnimatedIndicator({
    required this.isActive,
    required this.index,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = index < currentIndex;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
      width: isActive ? 28 : 8,
      height: 8,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: isActive || isPast ? AppColors.primary : AppColors.textSecondary.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(4),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
    );
  }
}

class OnboardingModel {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final Gradient gradient;

  OnboardingModel({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.gradient,
  });
}