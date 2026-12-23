import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../themes/colors.dart';
import '../../../widgets/DeskUi.dart';
import '../controllers/SplashControllers.dart';

class SplashIndex extends StatefulWidget {
  const SplashIndex({super.key});

  @override
  State<SplashIndex> createState() => _SplashIndexState();
}

class _SplashIndexState extends State<SplashIndex>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cinema;
  late final Animation<double> _bgReveal;
  late final Animation<double> _arcSweep;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _lineExpand;
  late final Animation<double> _footerFade;

  @override
  void initState() {
    super.initState();
    _cinema = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    );

    _bgReveal = CurvedAnimation(
      parent: _cinema,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _arcSweep = CurvedAnimation(
      parent: _cinema,
      curve: const Interval(0.15, 0.68, curve: Curves.easeInOutCubic),
    );
    _logoScale = Tween<double>(begin: 0.76, end: 1.0).animate(
      CurvedAnimation(
        parent: _cinema,
        curve: const Interval(0.12, 0.62, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _cinema,
      curve: const Interval(0.12, 0.45, curve: Curves.easeOut),
    );
    _titleFade = CurvedAnimation(
      parent: _cinema,
      curve: const Interval(0.45, 0.80, curve: Curves.easeOut),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 22),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _cinema,
        curve: const Interval(0.45, 0.82, curve: Curves.easeOutCubic),
      ),
    );
    _lineExpand = CurvedAnimation(
      parent: _cinema,
      curve: const Interval(0.55, 0.88, curve: Curves.easeOutCubic),
    );
    _footerFade = CurvedAnimation(
      parent: _cinema,
      curve: const Interval(0.68, 1.0, curve: Curves.easeOut),
    );

    _cinema.forward();
  }

  @override
  void dispose() {
    _cinema.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: const Color(0xFF4B93EC),
          body: AnimatedBuilder(
            animation: _cinema,
            builder: (context, _) {
              return Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF3B82F6),
                      Color(0xFF60A5FA),
                      Color(0xFFBBD9FA),
                      Color(0xFFEAF3FD),
                    ],
                    stops: [0.0, 0.35, 0.72, 1.0],
                  ),
                ),
                child: Stack(
                  children: [
                    // Subtle cinematic diagonal spotlight
                    Positioned.fill(
                      child: Opacity(
                        opacity: _bgReveal.value,
                        child: CustomPaint(
                          painter: _CinematicBackdropPainter(
                            progress: _bgReveal.value,
                          ),
                        ),
                      ),
                    ),

                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28, vertical: 24),
                        child: Column(
                          children: [
                            // Top subtle badge
                            Opacity(
                              opacity: _titleFade.value,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: AppColors.textWhite
                                          .withValues(alpha: 0.08),
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: AppColors.brandGold
                                            .withValues(alpha: 0.4),
                                      ),
                                    ),
                                    child: Text(
                                      'CRM · CLIENT DESK',
                                      style: deskText.copyWith(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textWhite,
                                        letterSpacing: 1.8,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const Spacer(),

                            // Cinematic Emblem Reveal + Self-Drawing Arc
                            Opacity(
                              opacity: _logoFade.value,
                              child: Transform.scale(
                                scale: _logoScale.value,
                                child: SizedBox(
                                  width: 148,
                                  height: 148,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      CustomPaint(
                                        size: const Size(148, 148),
                                        painter: _CinematicArcPainter(
                                          sweep: _arcSweep.value,
                                        ),
                                      ),
                                      Container(
                                        width: 112,
                                        height: 112,
                                        padding: const EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          color: AppColors.surface,
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.brandGold
                                                  .withValues(alpha: 0.25),
                                              blurRadius: 28,
                                              offset: const Offset(0, 10),
                                            ),
                                          ],
                                        ),
                                        child: Image.asset(
                                          'assets/system/logo_icon.png',
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            // Staggered Title & Expanding Coral Accent Line
                            Opacity(
                              opacity: _titleFade.value,
                              child: Transform.translate(
                                offset: _titleSlide.value,
                                child: Column(
                                  children: [
                                    Text(
                                      'CRM',
                                      textAlign: TextAlign.center,
                                      style: deskText.copyWith(
                                        fontSize: 21,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.textWhite,
                                        letterSpacing: 1.3,
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: Container(
                                        width: 76 * _lineExpand.value,
                                        height: 3.5,
                                        decoration: const BoxDecoration(
                                          gradient: AppColors.goldGradient,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      'Research, with clarity.',
                                      textAlign: TextAlign.center,
                                      style: deskText.copyWith(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textWhite
                                            .withValues(alpha: 0.8),
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const Spacer(),

                            // Cinematic Bottom Progress
                            Opacity(
                              opacity: _footerFade.value,
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: SizedBox(
                                      width: 180,
                                      child: LinearProgressIndicator(
                                        minHeight: 3.5,
                                        backgroundColor: AppColors.primary
                                            .withValues(alpha: 0.16),
                                        color: AppColors.primaryDark,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Securing your workspace...',
                                    style: deskText.copyWith(
                                      fontSize: 11.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _CinematicBackdropPainter extends CustomPainter {
  final double progress;
  const _CinematicBackdropPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final beam = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.brandGold.withValues(alpha: 0.10 * progress),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.65, 0)
      ..lineTo(size.width * 0.25, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, beam);
  }

  @override
  bool shouldRepaint(covariant _CinematicBackdropPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _CinematicArcPainter extends CustomPainter {
  final double sweep;
  const _CinematicArcPainter({required this.sweep});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [
          AppColors.brandGold,
          AppColors.goldBright,
          Color(0xFF6366F1),
          AppColors.brandGold,
        ],
      ).createShader(rect);

    canvas.drawArc(
      rect.deflate(4),
      -math.pi / 2,
      math.pi * 2 * sweep,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CinematicArcPainter oldDelegate) =>
      oldDelegate.sweep != sweep;
}
