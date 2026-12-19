import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:bioshield_ai/core/theme/theme.dart';
import 'package:bioshield_ai/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScale;
  late Animation<double> _logoRotation;
  late Animation<double> _logoGlow;
  late Animation<double> _titleFade;
  late Animation<double> _titleSlide;
  late Animation<double> _subtitleFade;
  late Animation<double> _subtitleSlide;
  late Animation<double> _particleFade;
  final math.Random _random = math.Random();
  final List<_Particle> _particles = List.generate(12, (index) => _Particle());

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _logoScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.elasticOut)),
    );

    _logoRotation = Tween<double>(begin: -0.2, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic)),
    );

    _logoGlow = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.3, 0.8, curve: Curves.easeInOut)),
    );

    _titleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.7, curve: Curves.easeIn)),
    );

    _titleSlide = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.7, curve: Curves.easeOut)),
    );

    _subtitleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.55, 0.8, curve: Curves.easeIn)),
    );

    _subtitleSlide = Tween<double>(begin: 15, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.55, 0.8, curve: Curves.easeOut)),
    );

    _particleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.1, 0.5, curve: Curves.easeIn)),
    );

    _controller.forward();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(milliseconds: 3200));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const OnboardingScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            decoration: const BoxDecoration(
              gradient: AppGradients.splashPrimary,
            ),
            child: Stack(
              children: [
                FadeTransition(
                  opacity: _particleFade,
                  child: CustomPaint(
                    painter: _ParticlePainter(_particles, _random),
                    size: Size.infinite,
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.rotate(
                        angle: _logoRotation.value,
                        child: Transform.scale(
                          scale: _logoScale.value,
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.auroraBlue.withValues(alpha: 0.3 + (_logoGlow.value * 0.4)),
                                  blurRadius: 30 + (_logoGlow.value * 20),
                                  spreadRadius: 2 + (_logoGlow.value * 4),
                                ),
                                BoxShadow(
                                  color: AppColors.auroraPurple.withValues(alpha: 0.2 + (_logoGlow.value * 0.3)),
                                  blurRadius: 50 + (_logoGlow.value * 30),
                                  spreadRadius: -5,
                                ),
                              ],
                            ),
                            child: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: AppGradients.aurora,
                              ),
                              child: const Icon(
                                Icons.shield,
                                size: 72,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      SlideTransition(
                        position: Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(_titleSlide),
                        child: FadeTransition(
                          opacity: _titleFade,
                          child: _AnimatedCharacterText(
                            text: 'BioShield AI',
                            style: AppTextStyles.displayLarge.copyWith(color: Colors.white),
                            controller: _controller,
                            startDelay: 0.45,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SlideTransition(
                        position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(_subtitleSlide),
                        child: FadeTransition(
                          opacity: _subtitleFade,
                          child: Text(
                            'Smart Biosecurity. Healthy Farms.',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                              letterSpacing: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _Particle {
  double x = 0.0;
  double y = 0.0;
  double radius = 2.0;
  double speed = 0.5;
  double opacity = 0.3;
  double phase = 0.0;

  _Particle();
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final math.Random random;
  final double time;

  _ParticlePainter(this.particles, this.random) : time = DateTime.now().millisecondsSinceEpoch / 1000;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (var i = 0; i < particles.length; i++) {
      final p = particles[i];
      if (p.x == 0 && p.y == 0) {
        p.x = random.nextDouble() * size.width;
        p.y = random.nextDouble() * size.height;
        p.radius = random.nextDouble() * 3 + 1;
        p.speed = random.nextDouble() * 0.3 + 0.1;
        p.opacity = random.nextDouble() * 0.3 + 0.1;
        p.phase = random.nextDouble() * math.pi * 2;
      }
      final floatY = p.y + math.sin(time * p.speed + p.phase) * 20;
      final floatX = p.x + math.cos(time * p.speed * 0.7 + p.phase) * 15;
      paint.color = Colors.white.withValues(alpha: p.opacity);
      canvas.drawCircle(Offset(floatX, floatY), p.radius, paint);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter oldDelegate) => true;
}

class _AnimatedCharacterText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final AnimationController controller;
  final double startDelay;

  const _AnimatedCharacterText({
    required this.text,
    required this.style,
    required this.controller,
    this.startDelay = 0.0,
  });

  @override
  State<_AnimatedCharacterText> createState() => _AnimatedCharacterTextState();
}

class _AnimatedCharacterTextState extends State<_AnimatedCharacterText> {
  late List<Animation<double>> _charAnimations;

  @override
  void initState() {
    super.initState();
    _charAnimations = List.generate(widget.text.length, (index) {
      final start = widget.startDelay + (index * 0.04);
      final end = start + 0.15;
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: widget.controller,
          curve: Interval(start.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: Curves.easeOut),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.text.length, (index) {
        return AnimatedBuilder(
          animation: _charAnimations[index],
          builder: (context, child) {
            final value = _charAnimations[index].value;
            return Transform.translate(
              offset: Offset(0, 15 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: child,
              ),
            );
          },
          child: Text(
            widget.text[index],
            style: widget.style,
          ),
        );
      }),
    );
  }
}