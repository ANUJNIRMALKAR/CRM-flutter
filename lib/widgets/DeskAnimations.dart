import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Smooth staggered entrance animation (fade + subtle upward slide).
class DeskFadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;
  final Curve curve;

  const DeskFadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 420),
    this.offsetY = 16,
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<DeskFadeSlideIn> createState() => _DeskFadeSlideInState();
}

class _DeskFadeSlideInState extends State<DeskFadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(parent: _controller, curve: widget.curve);
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _slide = Tween<Offset>(
      begin: Offset(0, widget.offsetY),
      end: Offset.zero,
    ).animate(curved);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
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
      builder: (context, child) => Opacity(
        opacity: _opacity.value,
        child: Transform.translate(
          offset: _slide.value,
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}

/// Tactile press micro-interaction that scales down subtly on pointer down.
class DeskAnimatedPress extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final Duration duration;

  const DeskAnimatedPress({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.975,
    this.duration = const Duration(milliseconds: 110),
  });

  @override
  State<DeskAnimatedPress> createState() => _DeskAnimatedPressState();
}

class _DeskAnimatedPressState extends State<DeskAnimatedPress> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: widget.onTap == null ? null : (_) => setState(() => _pressed = true),
      onTapUp: widget.onTap == null ? null : (_) => setState(() => _pressed = false),
      onTapCancel: widget.onTap == null ? null : () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Subtle breathing pulse dot for live / active compliance indicators.
class DeskPulseDot extends StatefulWidget {
  final Color color;
  final double size;

  const DeskPulseDot({
    super.key,
    this.color = const Color(0xFF10B981),
    this.size = 7,
  });

  @override
  State<DeskPulseDot> createState() => _DeskPulseDotState();
}

class _DeskPulseDotState extends State<DeskPulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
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
      builder: (context, _) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.25 + 0.35 * t),
                blurRadius: 4 + 5 * t,
                spreadRadius: 1 + 1.5 * t,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Smoothly floating ambient glow orb for gradient headers and hero cards.
class DeskFloatingOrb extends StatefulWidget {
  final double size;
  final Color color;
  final double driftY;
  final Duration duration;

  const DeskFloatingOrb({
    super.key,
    this.size = 140,
    this.color = const Color(0x33818CF8),
    this.driftY = 12,
    this.duration = const Duration(seconds: 4),
  });

  @override
  State<DeskFloatingOrb> createState() => _DeskFloatingOrbState();
}

class _DeskFloatingOrbState extends State<DeskFloatingOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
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
      builder: (context, _) {
        final t = Curves.easeInOutSine.transform(_controller.value);
        return Transform.translate(
          offset: Offset(0, (t - 0.5) * 2 * widget.driftY),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  widget.color,
                  widget.color.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Animated trading sparkline curve with glowing tip for fintech hero cards.
class DeskSparkline extends StatefulWidget {
  final Color color;
  final double height;

  const DeskSparkline({
    super.key,
    this.color = const Color(0xFF34D399),
    this.height = 46,
  });

  @override
  State<DeskSparkline> createState() => _DeskSparklineState();
}

class _DeskSparklineState extends State<DeskSparkline>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(
          painter: _SparklinePainter(
            progress: Curves.easeOutCubic.transform(_controller.value),
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final double progress;
  final Color color;

  _SparklinePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const pts = [0.72, 0.58, 0.64, 0.42, 0.48, 0.28, 0.34, 0.14, 0.20, 0.06];
    final path = Path();
    final fillPath = Path();
    final maxIdx = ((pts.length - 1) * progress).clamp(0.0, pts.length - 1.0);

    Offset pointAt(int i) => Offset(
          (i / (pts.length - 1)) * size.width,
          pts[i] * size.height,
        );

    final first = pointAt(0);
    path.moveTo(first.dx, first.dy);
    fillPath.moveTo(first.dx, size.height);
    fillPath.lineTo(first.dx, first.dy);

    final fullCount = maxIdx.floor();
    for (int i = 1; i <= fullCount; i++) {
      final prev = pointAt(i - 1);
      final curr = pointAt(i);
      final midX = (prev.dx + curr.dx) / 2;
      path.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
      fillPath.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
    }

    var tip = pointAt(fullCount);
    if (fullCount < pts.length - 1) {
      final frac = maxIdx - fullCount;
      final a = pointAt(fullCount);
      final b = pointAt(fullCount + 1);
      tip = Offset.lerp(a, b, frac)!;
      final midX = (a.dx + tip.dx) / 2;
      path.cubicTo(midX, a.dy, midX, tip.dy, tip.dx, tip.dy);
      fillPath.cubicTo(midX, a.dy, midX, tip.dy, tip.dx, tip.dy);
    }

    fillPath.lineTo(tip.dx, size.height);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withValues(alpha: 0.28),
          color.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    if (progress > 0.05) {
      canvas.drawCircle(
        tip,
        6,
        Paint()..color = color.withValues(alpha: 0.30),
      );
      canvas.drawCircle(tip, 3.2, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(_SparklinePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

/// Periodic diagonal light-sheen sweep for cinematic hero cards and banners.
class DeskShimmerSweep extends StatefulWidget {
  final Widget child;
  final Duration period;
  final Color sheenColor;

  const DeskShimmerSweep({
    super.key,
    required this.child,
    this.period = const Duration(milliseconds: 3600),
    this.sheenColor = const Color(0x1FFFFFFF),
  });

  @override
  State<DeskShimmerSweep> createState() => _DeskShimmerSweepState();
}

class _DeskShimmerSweepState extends State<DeskShimmerSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.period)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _controller.value;
                // Sweep across during the first 45% of the cycle, pause for the rest.
                if (t > 0.45) return const SizedBox.shrink();
                final pos = (t / 0.45) * 2.6 - 1.3;
                return FractionalTranslation(
                  translation: Offset(pos, 0),
                  child: Transform.rotate(
                    angle: 0.35,
                    child: Container(
                      width: 90,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            widget.sheenColor,
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Gentle continuous vertical levitation for 3D graphics and hero icons.
class DeskFloatingWidget extends StatefulWidget {
  final Widget child;
  final double distance;
  final Duration duration;

  const DeskFloatingWidget({
    super.key,
    required this.child,
    this.distance = 5,
    this.duration = const Duration(milliseconds: 2800),
  });

  @override
  State<DeskFloatingWidget> createState() => _DeskFloatingWidgetState();
}

class _DeskFloatingWidgetState extends State<DeskFloatingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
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
        final t = Curves.easeInOutSine.transform(_controller.value);
        return Transform.translate(
          offset: Offset(0, (t - 0.5) * 2 * widget.distance),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Smooth elastic pop-in for avatars, badges, and key icons.
class DeskScalePopIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;

  const DeskScalePopIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 480),
  });

  @override
  State<DeskScalePopIn> createState() => _DeskScalePopInState();
}

class _DeskScalePopInState extends State<DeskScalePopIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scale = Tween<double>(begin: 0.78, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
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
      builder: (context, child) => Opacity(
        opacity: _opacity.value,
        child: Transform.scale(scale: _scale.value, child: child),
      ),
      child: widget.child,
    );
  }
}

/// Cinematic circular logo with a continuously rotating gradient orbital ring.
class DeskCinematicLogo extends StatefulWidget {
  final String assetPath;
  final double size;

  const DeskCinematicLogo({
    super.key,
    this.assetPath = 'assets/system/logo.png',
    this.size = 96,
  });

  @override
  State<DeskCinematicLogo> createState() => _DeskCinematicLogoState();
}

class _DeskCinematicLogoState extends State<DeskCinematicLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final outerSize = widget.size + 18;
    return SizedBox(
      width: outerSize + 24,
      height: outerSize + 24,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft ambient glow behind the circular logo
          Container(
            width: outerSize + 14,
            height: outerSize + 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF2563EB).withValues(alpha: 0.16),
                  const Color(0xFF10B981).withValues(alpha: 0.06),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Continuously rotating gradient orbital ring
          RotationTransition(
            turns: _controller,
            child: Container(
              width: outerSize,
              height: outerSize,
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    Color(0xFF2563EB),
                    Color(0xFF10B981),
                    Color(0xFFD97706),
                    Color(0x332563EB),
                    Color(0xFF2563EB),
                  ],
                ),
              ),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF6F8FB),
                ),
              ),
            ),
          ),
          // Crisp circular white logo disc
          Container(
            width: widget.size,
            height: widget.size,
            padding: EdgeInsets.all(widget.size * 0.16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0B1220).withValues(alpha: 0.09),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                widget.assetPath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Understated, classy circular initial avatar with a slow-rotating thin ring.
class DeskInitialOrb extends StatefulWidget {
  final String initial;
  final double size;

  const DeskInitialOrb({
    super.key,
    required this.initial,
    this.size = 44,
  });

  @override
  State<DeskInitialOrb> createState() => _DeskInitialOrbState();
}

class _DeskInitialOrbState extends State<DeskInitialOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final outer = widget.size + 6;
    return SizedBox(
      width: outer,
      height: outer,
      child: Stack(
        alignment: Alignment.center,
        children: [
          RotationTransition(
            turns: _controller,
            child: Container(
              width: outer,
              height: outer,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    const Color(0xFF2563EB).withValues(alpha: 0.75),
                    const Color(0xFF10B981).withValues(alpha: 0.55),
                    const Color(0xFFE2E8F0),
                    const Color(0xFF2563EB).withValues(alpha: 0.75),
                  ],
                ),
              ),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF6F8FB),
                ),
              ),
            ),
          ),
          Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0B1220).withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Center(
              child: Text(
                widget.initial,
                style: const TextStyle(
                  fontFamily: 'DeskSans',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2563EB),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Animated "What unlocks after KYC" preview feed for the pre-verification space.
class DeskWorkspaceAnimation extends StatelessWidget {
  final bool isUnderReview;
  const DeskWorkspaceAnimation({super.key, this.isUnderReview = false});

  @override
  Widget build(BuildContext context) {
    return DeskFadeSlideIn(
      delay: const Duration(milliseconds: 120),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Animated 3-step unlock journey bar
            Row(
              children: [
                _stepChip('1. Submit KYC', active: !isUnderReview, done: isUnderReview),
                _stepConnector(filled: isUnderReview),
                _stepChip('2. Review', active: isUnderReview, done: false),
                _stepConnector(filled: false),
                _stepChip('3. Live Calls', active: false, done: false),
              ],
            ),
            const SizedBox(height: 16),

            // Animated shimmering preview of locked advisory messages
            DeskShimmerSweep(
              sheenColor: const Color(0x332563EB),
              child: Column(
                children: [
                  _previewRow(
                    icon: Icons.candlestick_chart_rounded,
                    tag: 'RESEARCH CALLS',
                    title: 'Intraday & Positional Equity Ideas',
                    subtitle: isUnderReview
                        ? 'Unlocking automatically once review completes'
                        : 'Unlocks immediately after KYC verification',
                    accent: const Color(0xFF2563EB),
                  ),
                  const SizedBox(height: 10),
                  _previewRow(
                    icon: Icons.analytics_outlined,
                    tag: 'MARKET BRIEF',
                    title: 'Daily Index Outlook & Risk Levels',
                    subtitle: 'Real-time SEBI registered desk updates',
                    accent: const Color(0xFF10B981),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepChip(String label, {required bool active, required bool done}) {
    final bg = active
        ? const Color(0xFF2563EB).withValues(alpha: 0.10)
        : done
            ? const Color(0xFF10B981).withValues(alpha: 0.10)
            : Colors.white.withValues(alpha: 0.7);
    final fg = active
        ? const Color(0xFF2563EB)
        : done
            ? const Color(0xFF047857)
            : const Color(0xFF94A3B8);
    final border = active
        ? const Color(0xFF2563EB).withValues(alpha: 0.30)
        : done
            ? const Color(0xFF10B981).withValues(alpha: 0.30)
            : const Color(0xFFE2E8F0);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (active) ...[
            DeskPulseDot(color: fg, size: 5.5),
            const SizedBox(width: 5),
          ] else if (done) ...[
            Icon(Icons.check_circle_rounded, size: 11, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontFamily: 'DeskSans',
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepConnector({required bool filled}) {
    return Expanded(
      child: Container(
        height: 1.5,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        color: filled
            ? const Color(0xFF10B981).withValues(alpha: 0.45)
            : const Color(0xFFE2E8F0),
      ),
    );
  }

  Widget _previewRow({
    required IconData icon,
    required String tag,
    required String title,
    required String subtitle,
    required Color accent,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 19, color: accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tag,
                  style: TextStyle(
                    fontFamily: 'DeskSans',
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: accent,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'DeskSans',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0B1220),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'DeskSans',
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.lock_outline_rounded,
            size: 16,
            color: const Color(0xFF94A3B8).withValues(alpha: 0.8),
          ),
        ],
      ),
    );
  }
}

/// Smooth animated integer/decimal count-up for dashboard KPIs and metrics.
class DeskCountUp extends StatelessWidget {
  final num value;
  final TextStyle style;
  final String prefix;
  final String suffix;
  final Duration duration;
  final int decimals;

  const DeskCountUp({
    super.key,
    required this.value,
    required this.style,
    this.prefix = '',
    this.suffix = '',
    this.duration = const Duration(milliseconds: 700),
    this.decimals = 0,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, val, _) {
        final formatted = decimals > 0
            ? val.toStringAsFixed(decimals)
            : val.round().toString();
        return Text('$prefix$formatted$suffix', style: style);
      },
    );
  }
}

/// Signature animated warm-gold accent bar beneath headings (inspired by reference UI).
class DeskGoldAccentBar extends StatefulWidget {
  final double width;
  final double height;
  final Duration delay;

  const DeskGoldAccentBar({
    super.key,
    this.width = 40,
    this.height = 3.5,
    this.delay = const Duration(milliseconds: 120),
  });

  @override
  State<DeskGoldAccentBar> createState() => _DeskGoldAccentBarState();
}

class _DeskGoldAccentBarState extends State<DeskGoldAccentBar> {
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _expanded = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      width: _expanded ? widget.width : 8,
      height: widget.height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF34D399), Color(0xFF0F9D7A)],
        ),
        borderRadius: BorderRadius.circular(widget.height),
      ),
    );
  }
}

/// Subtle decorative Navy + Gold corner ribbon & faint candlestick watermark.
class DeskRibbonBackdrop extends StatelessWidget {
  final Widget child;
  final bool showWatermark;

  const DeskRibbonBackdrop({
    super.key,
    required this.child,
    this.showWatermark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (showWatermark)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 110,
            child: IgnorePointer(
              child: CustomPaint(
                painter: _DeskRibbonPainter(),
              ),
            ),
          ),
        child,
      ],
    );
  }
}

class _DeskRibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Top-left gold under-curve
    final goldPath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.24, 0)
      ..quadraticBezierTo(size.width * 0.10, 20, 0, 56)
      ..close();
    canvas.drawPath(
      goldPath,
      Paint()..color = const Color(0xFF10B981).withValues(alpha: 0.16),
    );

    // Top-left deep emerald inner curve
    final navyPath = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.19, 0)
      ..quadraticBezierTo(size.width * 0.08, 16, 0, 44)
      ..close();
    canvas.drawPath(
      navyPath,
      Paint()..color = const Color(0xFF0A5C4E).withValues(alpha: 0.14),
    );

    // Subtle top-right candlestick watermark
    final candlePaint = Paint()
      ..color = const Color(0xFF0F9D7A).withValues(alpha: 0.08)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    final baseX = size.width - 54;
    final heights = [18.0, 28.0, 14.0, 24.0];
    final tops = [10.0, 6.0, 14.0, 8.0];
    for (var i = 0; i < 4; i++) {
      final x = baseX + i * 11.0;
      final top = tops[i];
      final h = heights[i];
      canvas.drawLine(Offset(x, top - 5), Offset(x, top + h + 5), candlePaint);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 2.5, top, 5, h),
          const Radius.circular(1.5),
        ),
        candlePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Interactive 3D perspective tilt card that responds to touch/drag with specular sheen.
class Desk3DTiltCard extends StatefulWidget {
  final Widget child;
  final double maxTilt;
  final double borderRadius;

  const Desk3DTiltCard({
    super.key,
    required this.child,
    this.maxTilt = 0.065,
    this.borderRadius = 22,
  });

  @override
  State<Desk3DTiltCard> createState() => _Desk3DTiltCardState();
}

class _Desk3DTiltCardState extends State<Desk3DTiltCard> {
  double _rx = 0.0;
  double _ry = 0.0;
  Alignment _sheenAlign = Alignment.center;

  void _updateFromLocal(Offset localPos, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final dx = ((localPos.dx / size.width) - 0.5) * 2.0; // -1..1
    final dy = ((localPos.dy / size.height) - 0.5) * 2.0; // -1..1
    setState(() {
      _rx = (-dy * widget.maxTilt).clamp(-widget.maxTilt, widget.maxTilt);
      _ry = (dx * widget.maxTilt).clamp(-widget.maxTilt, widget.maxTilt);
      _sheenAlign = Alignment(dx.clamp(-1.0, 1.0), dy.clamp(-1.0, 1.0));
    });
  }

  void _reset() {
    if (_rx == 0 && _ry == 0) return;
    setState(() {
      _rx = 0;
      _ry = 0;
      _sheenAlign = Alignment.center;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onPanDown: (d) =>
              _updateFromLocal(d.localPosition, context.size ?? Size.zero),
          onPanUpdate: (d) =>
              _updateFromLocal(d.localPosition, context.size ?? Size.zero),
          onPanEnd: (_) => _reset(),
          onPanCancel: _reset,
          child: TweenAnimationBuilder<Offset>(
            tween: Tween(begin: Offset.zero, end: Offset(_rx, _ry)),
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            builder: (context, rot, child) {
              final matrix = Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateX(rot.dx)
                ..rotateY(rot.dy);
              return Transform(
                alignment: Alignment.center,
                transform: matrix,
                child: Stack(
                  children: [
                    child!,
                    if (rot.dx.abs() > 0.002 || rot.dy.abs() > 0.002)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(widget.borderRadius),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: RadialGradient(
                                  center: _sheenAlign,
                                  radius: 0.9,
                                  colors: [
                                    Colors.white.withValues(alpha: 0.14),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// Luxury orbiting Champagne Gold border light beam around hero cards.
class DeskLiquidGoldBorder extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final double strokeWidth;
  final Duration duration;

  const DeskLiquidGoldBorder({
    super.key,
    required this.child,
    this.borderRadius = 22,
    this.strokeWidth = 1.6,
    this.duration = const Duration(seconds: 5),
  });

  @override
  State<DeskLiquidGoldBorder> createState() => _DeskLiquidGoldBorderState();
}

class _DeskLiquidGoldBorderState extends State<DeskLiquidGoldBorder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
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
        return CustomPaint(
          foregroundPainter: _LiquidGoldBorderPainter(
            progress: _controller.value,
            radius: widget.borderRadius,
            strokeWidth: widget.strokeWidth,
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class _LiquidGoldBorderPainter extends CustomPainter {
  final double progress;
  final double radius;
  final double strokeWidth;

  _LiquidGoldBorderPainter({
    required this.progress,
    required this.radius,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(strokeWidth / 2),
      Radius.circular(radius),
    );
    final angle = progress * math.pi * 2;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = SweepGradient(
        center: Alignment.center,
        startAngle: 0,
        endAngle: math.pi * 2,
        transform: GradientRotation(angle),
        colors: [
          const Color(0xFF10B981).withValues(alpha: 0.08),
          const Color(0xFF6EE7B7).withValues(alpha: 0.85),
          const Color(0xFF0F9D7A).withValues(alpha: 0.25),
          const Color(0xFF10B981).withValues(alpha: 0.05),
          const Color(0xFF34D399).withValues(alpha: 0.70),
          const Color(0xFF10B981).withValues(alpha: 0.08),
        ],
        stops: const [0.0, 0.16, 0.34, 0.52, 0.78, 1.0],
      ).createShader(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _LiquidGoldBorderPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Flowing Bezier market wave with a glowing traveling comet dot.
class DeskCometWave extends StatefulWidget {
  final Color color;
  final double height;
  final Duration duration;

  const DeskCometWave({
    super.key,
    this.color = const Color(0xFF34D399),
    this.height = 36,
    this.duration = const Duration(seconds: 4),
  });

  @override
  State<DeskCometWave> createState() => _DeskCometWaveState();
}

class _DeskCometWaveState extends State<DeskCometWave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => CustomPaint(
          painter: _CometWavePainter(
            progress: _controller.value,
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

class _CometWavePainter extends CustomPainter {
  final double progress;
  final Color color;

  _CometWavePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final cometX = progress * size.width;
    double cometY = size.height * 0.5;

    for (double x = 0; x <= size.width; x += 3) {
      final norm = x / size.width;
      final y = size.height * 0.55 +
          math.sin(norm * math.pi * 3.0 + progress * math.pi * 2) *
              (size.height * 0.24) +
          math.cos(norm * math.pi * 1.5 - progress * math.pi * 2) *
              (size.height * 0.10);
      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      if ((x - cometX).abs() < 3) {
        cometY = y;
      }
    }

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..shader = LinearGradient(
        colors: [
          color.withValues(alpha: 0.05),
          color.withValues(alpha: 0.45),
          color.withValues(alpha: 0.05),
        ],
      ).createShader(Offset.zero & size);

    canvas.drawPath(path, linePaint);

    // Traveling glowing comet
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.32)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7);
    canvas.drawCircle(Offset(cometX, cometY), 6.5, glowPaint);

    final corePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(cometX, cometY), 2.6, corePaint);
  }

  @override
  bool shouldRepaint(covariant _CometWavePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// 3D perspective flip-in entrance (horizontal rotateY or vertical rotateX).
class DeskFlipIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final bool horizontal;

  const DeskFlipIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 520),
    this.horizontal = false,
  });

  @override
  State<DeskFlipIn> createState() => _DeskFlipInState();
}

class _DeskFlipInState extends State<DeskFlipIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _flip;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved =
        CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _flip = Tween<double>(begin: 0.45, end: 0.0).animate(curved);
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.0, 0.55, curve: Curves.easeOut)),
    );

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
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
        final matrix = Matrix4.identity()..setEntry(3, 2, 0.0014);
        if (widget.horizontal) {
          matrix.rotateY(_flip.value);
        } else {
          matrix.rotateX(_flip.value);
        }
        return Opacity(
          opacity: _fade.value.clamp(0.0, 1.0),
          child: Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Expanding multi-ring sonar radar pulse for seals, alerts, and empty states.
class DeskSonarRing extends StatefulWidget {
  final Widget child;
  final Color color;
  final double size;

  const DeskSonarRing({
    super.key,
    required this.child,
    this.color = const Color(0xFF0F9D7A),
    this.size = 88,
  });

  @override
  State<DeskSonarRing> createState() => _DeskSonarRingState();
}

class _DeskSonarRingState extends State<DeskSonarRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              for (final offset in [0.0, 0.5])
                Builder(builder: (context) {
                  final t = (_controller.value + offset) % 1.0;
                  final scale = 0.55 + 0.55 * t;
                  final alpha = (1.0 - t) * 0.38;
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: widget.color.withValues(alpha: alpha),
                          width: 1.6,
                        ),
                      ),
                    ),
                  );
                }),
              child!,
            ],
          );
        },
        child: widget.child,
      ),
    );
  }
}

/// Interactive gold-hover & animated filled-state wrapper for any input field.
class DeskAnimatedInput extends StatefulWidget {
  final Widget child;
  final TextEditingController? controller;
  final bool isFilled;
  final double borderRadius;
  final bool showCheckBadge;

  const DeskAnimatedInput({
    super.key,
    required this.child,
    this.controller,
    this.isFilled = false,
    this.borderRadius = 15,
    this.showCheckBadge = true,
  });

  @override
  State<DeskAnimatedInput> createState() => _DeskAnimatedInputState();
}

class _DeskAnimatedInputState extends State<DeskAnimatedInput> {
  bool _focused = false;
  bool _hovered = false;
  bool _pressed = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _hasText = widget.controller?.text.trim().isNotEmpty ?? false;
    widget.controller?.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant DeskAnimatedInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_onTextChanged);
      _hasText = widget.controller?.text.trim().isNotEmpty ?? false;
      widget.controller?.addListener(_onTextChanged);
    }
  }

  void _onTextChanged() {
    final now = widget.controller?.text.trim().isNotEmpty ?? false;
    if (now != _hasText && mounted) {
      setState(() => _hasText = now);
    }
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onTextChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const brandGold = Color(0xFF0F9D7A);
    final active = _focused || _hovered || _pressed;
    final filled = _hasText || widget.isFilled;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Listener(
        onPointerDown: (_) => setState(() => _pressed = true),
        onPointerUp: (_) => setState(() => _pressed = false),
        onPointerCancel: (_) => setState(() => _pressed = false),
        child: Focus(
          onFocusChange: (f) => setState(() => _focused = f),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              color: active
                  ? const Color(0xFFEBF9F5)
                  : filled
                      ? const Color(0xFFF6FCFA)
                      : Colors.transparent,
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: brandGold.withValues(alpha: 0.22),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : filled
                      ? [
                          BoxShadow(
                            color: brandGold.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
            ),
            child: Stack(
              alignment: Alignment.centerRight,
              children: [
                widget.child,
                if (widget.showCheckBadge)
                  Positioned(
                    right: 12,
                    child: IgnorePointer(
                      child: AnimatedScale(
                        scale: filled ? 1.0 : 0.4,
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutBack,
                        child: AnimatedOpacity(
                          opacity: filled ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 180),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: brandGold.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: brandGold.withValues(alpha: 0.55),
                              ),
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              size: 13,
                              color: brandGold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
