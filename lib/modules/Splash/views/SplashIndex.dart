import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets/DeskUi.dart';
import '../controllers/SplashControllers.dart';

class SplashIndex extends StatefulWidget {
  const SplashIndex({super.key});

  @override
  State<SplashIndex> createState() => _SplashIndexState();
}

class _SplashIndexState extends State<SplashIndex>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _orbitController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.32, 0.9, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.32, 0.95, curve: Curves.easeOutCubic),
      ),
    );

    _introController.forward();
  }

  @override
  void dispose() {
    _introController.dispose();
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (controller) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.25),
                radius: 1.25,
                colors: [
                  Color(0xFF0E5E50),
                  Color(0xFF08352E),
                  Color(0xFF051D1A),
                ],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
            child: Stack(
              children: [
                // Subtle animated market candlestick & wave horizon
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 170,
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _orbitController,
                      builder: (context, _) => CustomPaint(
                        painter: _SplashHorizonPainter(
                          phase: _orbitController.value,
                        ),
                      ),
                    ),
                  ),
                ),
                // Ambient drifting glow orbs
                const Positioned(
                  top: -60,
                  right: -40,
                  child: DeskFloatingOrb(
                    size: 240,
                    color: Color(0x4034D399),
                    driftY: 16,
                  ),
                ),
                const Positioned(
                  bottom: -70,
                  left: -50,
                  child: DeskFloatingOrb(
                    size: 220,
                    color: Color(0x331E7E3E),
                    driftY: 14,
                    duration: Duration(seconds: 6),
                  ),
                ),

                SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 28, vertical: 24),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Cinematic Double-Ring Circular Emblem
                            AnimatedBuilder(
                              animation: _introController,
                              builder: (context, child) => Opacity(
                                opacity: _logoFade.value,
                                child: Transform.scale(
                                  scale: _logoScale.value,
                                  child: child,
                                ),
                              ),
                              child: DeskSonarRing(
                                size: 170,
                                color: const Color(0xFF34D399),
                                child: SizedBox(
                                  width: 158,
                                  height: 158,
                                  child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Outer pulsing glow
                                    Container(
                                      width: 152,
                                      height: 152,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: RadialGradient(
                                          colors: [
                                            const Color(0xFF34D399)
                                                .withValues(alpha: 0.35),
                                            const Color(0xFF0F9D7A)
                                                .withValues(alpha: 0.14),
                                            Colors.transparent,
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Outer counter-rotating subtle dashed/glow ring
                                    RotationTransition(
                                      turns: Tween<double>(begin: 1, end: 0)
                                          .animate(_orbitController),
                                      child: Container(
                                        width: 136,
                                        height: 136,
                                        padding: const EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: SweepGradient(
                                            colors: [
                                              Colors.white
                                                  .withValues(alpha: 0.0),
                                              const Color(0xFF6EE7B7)
                                                  .withValues(alpha: 0.85),
                                              Colors.white
                                                  .withValues(alpha: 0.0),
                                              const Color(0xFF2DD4BF)
                                                  .withValues(alpha: 0.55),
                                              Colors.white
                                                  .withValues(alpha: 0.0),
                                            ],
                                          ),
                                        ),
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color(0xFF08352E),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Inner forward-rotating orbital ring
                                    RotationTransition(
                                      turns: _orbitController,
                                      child: Container(
                                        width: 118,
                                        height: 118,
                                        padding: const EdgeInsets.all(3),
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: SweepGradient(
                                            colors: [
                                              Color(0xFF34D399),
                                              Color(0xFF0F9D7A),
                                              Color(0xFF2DD4BF),
                                              Color(0x22FFFFFF),
                                              Color(0xFF34D399),
                                            ],
                                          ),
                                        ),
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color(0xFF08352E),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Crisp circular white logo disc
                                    Container(
                                      width: 112,
                                      height: 112,
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(
                                          color: const Color(0xFF34D399),
                                          width: 2.5,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black
                                                .withValues(alpha: 0.32),
                                            blurRadius: 24,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: ClipOval(
                                        child: Image.asset(
                                          'assets/system/logo_icon.png',
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 22),

                            // Staggered Brand Typography + Market Sparkline
                            AnimatedBuilder(
                              animation: _introController,
                              builder: (context, child) => Opacity(
                                opacity: _textFade.value,
                                child: Transform.translate(
                                  offset: _textSlide.value,
                                  child: child,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'NM RESEARCH PARTNER',
                                    textAlign: TextAlign.center,
                                    style: deskText.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF34D399)
                                          .withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: const Color(0xFF34D399)
                                            .withValues(alpha: 0.45),
                                      ),
                                    ),
                                    child: Text(
                                      'PRIVATE LIMITED · ADVISORY DESK',
                                      textAlign: TextAlign.center,
                                      style: deskText.copyWith(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF6EE7B7),
                                        letterSpacing: 1.6,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Research, with clarity.',
                                    textAlign: TextAlign.center,
                                    style: deskText.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          Colors.white.withValues(alpha: 0.85),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  const SizedBox(
                                    width: 210,
                                    child: DeskCometWave(
                                      color: Color(0xFF34D399),
                                      height: 36,
                                    ),
                                  ),
                                  const SizedBox(height: 28),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: SizedBox(
                                      width: 170,
                                      child: LinearProgressIndicator(
                                        minHeight: 3.5,
                                        backgroundColor:
                                            Colors.white.withValues(alpha: 0.14),
                                        color: const Color(0xFF34D399),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const DeskPulseDot(
                                          color: Color(0xFF34D399), size: 6),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Preparing your workspace',
                                        style: deskText.copyWith(
                                          fontSize: 12,
                                          color: Colors.white
                                              .withValues(alpha: 0.72),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SplashHorizonPainter extends CustomPainter {
  final double phase;
  const _SplashHorizonPainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final wavePaint = Paint()
      ..color = const Color(0xFF34D399).withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final path = Path();
    for (double x = 0; x <= size.width; x += 6) {
      final norm = x / size.width;
      final y = size.height * 0.58 +
          16 *
              (0.6 * (1 - norm) + 0.4) *
              (phase < 0.5
                  ? (norm * 6.28 + phase * 6.28).sinApprox()
                  : (norm * 6.28 + phase * 6.28).sinApprox());
      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, wavePaint);

    // Subtle candlesticks across the bottom horizon
    final candlePaint = Paint()
      ..color = const Color(0xFF34D399).withValues(alpha: 0.08)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    const count = 14;
    final spacing = size.width / count;
    for (int i = 0; i < count; i++) {
      final x = spacing * (i + 0.5);
      final h = 16.0 + ((i * 13) % 28);
      final top = size.height - 26.0 - h - ((i * 7) % 18);
      canvas.drawLine(Offset(x, top - 6), Offset(x, top + h + 6), candlePaint);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 3, top, 6, h),
          const Radius.circular(1.5),
        ),
        candlePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SplashHorizonPainter oldDelegate) =>
      oldDelegate.phase != phase;
}

extension on double {
  double sinApprox() {
    // Fast smooth sine approximation for wave horizon
    final x = this % 6.28318530718;
    final norm = x > 3.14159265359 ? x - 6.28318530718 : x;
    const b = 4 / 3.14159265359;
    const c = -4 / (3.14159265359 * 3.14159265359);
    final y = b * norm + c * norm * norm.abs();
    return 0.225 * (y * y.abs() - y) + y;
  }
}
