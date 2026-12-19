import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/core/utils/localization_extension.dart';
import 'package:bioshield_ai/providers/language_provider.dart';
import 'package:bioshield_ai/features/login/login_screen.dart';

class RoleSelectionScreen extends ConsumerWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProviderNotifier);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.splashPrimary,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.huge),
                      _buildHeroLogo(),
                      const SizedBox(height: AppSpacing.lg),
                      _buildTitle(context),
                      const SizedBox(height: AppSpacing.xs),
                      _buildSubtitle(context),
                      const SizedBox(height: AppSpacing.xxl),
                      _buildRoleCards(context),
                      const SizedBox(height: AppSpacing.xl),
                    ],
                  ),
                ),
              ),
              _buildLanguageSelector(context, language, ref),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroLogo() {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1000),
      curve: Curves.elasticOut,
      tween: Tween<double>(begin: 0.3, end: 1.0),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.aurora,
              boxShadow: AppShadows.glow(AppColors.auroraBlue, opacity: 0.5),
            ),
            child: const Icon(
              Icons.shield,
              size: 56,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle(BuildContext context) {
    final l10n = context.l10n;
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 800),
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
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Colors.white, AppColors.auroraBlue],
        ).createShader(bounds),
        child: Text(
          l10n.appTitle,
          style: AppTextStyles.displayMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    final l10n = context.l10n;
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 15 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Text(
        l10n.smartBiosecurity,
        style: AppTextStyles.bodyMedium.copyWith(
          color: Colors.white.withValues(alpha: 0.75),
          letterSpacing: 1.2,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildRoleCards(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        _GlassRoleCard(
          title: l10n.roleWorker,
          description: l10n.workerDescription,
          icon: Icons.agriculture,
          color: AppColors.worker,
          gradient: AppGradients.workerGradient,
          paleColor: AppColors.paleGreen,
          delay: 200,
          onTap: () {
            HapticFeedback.lightImpact();
            _navigate(context, 'worker');
          },
        ),
        const SizedBox(height: AppSpacing.md),
        _GlassRoleCard(
          title: l10n.roleVet,
          description: l10n.vetDescription,
          icon: Icons.medical_services,
          color: AppColors.vet,
          gradient: AppGradients.vetGradient,
          paleColor: AppColors.paleBlue,
          delay: 350,
          onTap: () {
            HapticFeedback.lightImpact();
            _navigate(context, 'vet');
          },
        ),
        const SizedBox(height: AppSpacing.md),
        _GlassRoleCard(
          title: l10n.roleManager,
          description: l10n.managerDescription,
          icon: Icons.bar_chart,
          color: AppColors.manager,
          gradient: AppGradients.managerGradient,
          paleColor: AppColors.palePurple,
          delay: 500,
          onTap: () {
            HapticFeedback.lightImpact();
            _navigate(context, 'manager');
          },
        ),
      ],
    );
  }

  Widget _buildLanguageSelector(BuildContext context, String language, WidgetRef ref) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.all(AppSpacing.lg),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.medium,
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: language,
              icon: Icon(Icons.keyboard_arrow_down, size: 20, color: AppColors.primary),
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
              items: [
                DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                DropdownMenuItem(value: 'hi', child: Text(l10n.hindi)),
                DropdownMenuItem(value: 'kn', child: Text(l10n.kannada)),
                DropdownMenuItem(value: 'mr', child: Text(l10n.marathi)),
                DropdownMenuItem(value: 'pa', child: Text(l10n.punjabi)),
                DropdownMenuItem(value: 'or', child: Text(l10n.odia)),
                DropdownMenuItem(value: 'bn', child: Text(l10n.bengali)),
                DropdownMenuItem(value: 'gu', child: Text(l10n.gujarati)),
                DropdownMenuItem(value: 'ml', child: Text(l10n.malayalam)),
                DropdownMenuItem(value: 'as', child: Text(l10n.assamese)),
                DropdownMenuItem(value: 'ta', child: Text(l10n.tamil)),
                DropdownMenuItem(value: 'te', child: Text(l10n.telugu)),
                DropdownMenuItem(value: 'ks', child: Text(l10n.kashmiri)),
              ],
              onChanged: (lang) async {
                if (lang != null) {
                  await ref.read(languageProviderNotifier.notifier).setLanguage(lang);
                  HapticFeedback.lightImpact();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  void _navigate(BuildContext context, String role) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(role: role),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }
}

class _GlassRoleCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Gradient gradient;
  final Color paleColor;
  final int delay;
  final VoidCallback onTap;

  const _GlassRoleCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.paleColor,
    required this.delay,
    required this.onTap,
  });

  @override
  State<_GlassRoleCard> createState() => _GlassRoleCardState();
}

class _GlassRoleCardState extends State<_GlassRoleCard> {
  bool _isPressed = false;
  double _tiltX = 0.0;
  double _tiltY = 0.0;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + widget.delay),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: GestureDetector(
              onTapDown: (_) {
                setState(() => _isPressed = true);
                HapticFeedback.lightImpact();
              },
              onTapUp: (_) {
                setState(() => _isPressed = false);
                widget.onTap();
              },
              onTapCancel: () => setState(() => _isPressed = false),
              onPanUpdate: (details) {
                setState(() {
                  _tiltX = (details.localPosition.dy / 200 - 0.5).clamp(-0.15, 0.15);
                  _tiltY = -(details.localPosition.dx / 200 - 0.5).clamp(-0.15, 0.15);
                });
              },
              onPanEnd: (_) {
                setState(() {
                  _tiltX = 0.0;
                  _tiltY = 0.0;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateX(_tiltX)
                  ..rotateY(_tiltY)
                  ..scale(_isPressed ? 0.97 : 1.0),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                    boxShadow: [
                      BoxShadow(
                        color: widget.color.withValues(alpha: 0.2),
                        blurRadius: _isPressed ? 16 : 24,
                        offset: Offset(0, _isPressed ? 4 : 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white.withValues(alpha: 0.25),
                              Colors.white.withValues(alpha: 0.05),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                        ),
                        child: _ShimmerOverlay(
                          gradient: widget.gradient,
                          child: Row(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  gradient: widget.gradient,
                                  borderRadius: BorderRadius.circular(AppRadius.md),
                                  boxShadow: AppShadows.glow(widget.color, opacity: 0.3),
                                ),
                                child: Icon(
                                  widget.icon,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.title,
                                      style: AppTextStyles.titleMedium.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      widget.description,
                                      style: AppTextStyles.bodySmall.copyWith(
                                        color: Colors.white.withValues(alpha: 0.8),
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 18,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ShimmerOverlay extends StatefulWidget {
  final Gradient gradient;
  final Widget child;

  const _ShimmerOverlay({required this.gradient, required this.child});

  @override
  State<_ShimmerOverlay> createState() => _ShimmerOverlayState();
}

class _ShimmerOverlayState extends State<_ShimmerOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
    _shimmerAnimation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.transparent,
                Colors.white.withValues(alpha: 0.15),
                Colors.transparent,
              ],
              stops: const [0.0, 0.5, 1.0],
              transform: _ShimmerTransform(_shimmerAnimation.value * bounds.width),
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class _ShimmerTransform extends GradientTransform {
  final double translation;
  const _ShimmerTransform(this.translation);

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(translation, 0, 0);
  }
}