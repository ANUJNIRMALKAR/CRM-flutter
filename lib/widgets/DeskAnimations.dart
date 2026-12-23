import 'package:flutter/material.dart';
import '../themes/colors.dart';

/// Smooth, subtle staggered entrance animation (fade + gentle upward lift).
class DeskFadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;
  final double horizontal;
  final Curve curve;

  const DeskFadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 340),
    this.offsetY = 12,
    this.horizontal = 0,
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

/// Subtle tactile press micro-interaction.
class DeskAnimatedPress extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final Duration duration;

  const DeskAnimatedPress({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.97,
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
      onTapDown: widget.onTap == null ? null : (_) => setState(() => _pressed = true),
      onTapUp: widget.onTap == null ? null : (_) => setState(() => _pressed = false),
      onTapCancel: widget.onTap == null ? null : () => setState(() => _pressed = false),
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Clean status dot (replaces old pulsing dot clutter).
class DeskPulseDot extends StatelessWidget {
  final Color color;
  final double size;

  const DeskPulseDot({
    super.key,
    this.color = AppColors.brandGold,
    this.size = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 6,
          ),
        ],
      ),
    );
  }
}

/// Smooth scale + fade entrance.
class DeskScalePopIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;

  const DeskScalePopIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 300),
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
    final curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _scale = Tween<double>(begin: 0.92, end: 1.0).animate(curved);
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);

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

/// Clean Sunset Coral -> Royal Indigo accent bar.
class DeskGoldAccentBar extends StatelessWidget {
  final double width;
  final double height;
  final Duration delay;

  const DeskGoldAccentBar({
    super.key,
    this.width = 42,
    this.height = 3.5,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(height),
      ),
    );
  }
}

/// Smooth numeric count-up text.
class DeskCountUp extends StatelessWidget {
  final int? target;
  final int? value;
  final TextStyle? style;
  final Duration duration;
  final String prefix;
  final String suffix;

  const DeskCountUp({
    super.key,
    this.target,
    this.value,
    this.style,
    this.duration = const Duration(milliseconds: 600),
    this.prefix = '',
    this.suffix = '',
  });

  @override
  Widget build(BuildContext context) {
    final endValue = target ?? value ?? 0;
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: endValue),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, current, _) => Text(
        '$prefix$current$suffix',
        style: style,
      ),
    );
  }
}

/// Clean input wrapper.
class DeskAnimatedInput extends StatelessWidget {
  final Widget child;
  final TextEditingController? controller;
  final bool showCheckBadge;

  const DeskAnimatedInput({
    super.key,
    required this.child,
    this.controller,
    this.showCheckBadge = false,
  });

  @override
  Widget build(BuildContext context) => child;
}

// ---------------------------------------------------------------------------
// Clean pass-through wrappers for legacy animation names (old clutter removed)
// ---------------------------------------------------------------------------

class DeskShimmerSweep extends StatelessWidget {
  final Widget child;
  final Color? sheenColor;
  final Duration duration;
  final Duration pause;

  const DeskShimmerSweep({
    super.key,
    required this.child,
    this.sheenColor,
    this.duration = const Duration(milliseconds: 1400),
    this.pause = const Duration(seconds: 3),
  });

  @override
  Widget build(BuildContext context) => child;
}

class DeskFloatingWidget extends StatelessWidget {
  final Widget child;
  final double distance;
  final Duration duration;

  const DeskFloatingWidget({
    super.key,
    required this.child,
    this.distance = 4,
    this.duration = const Duration(seconds: 3),
  });

  @override
  Widget build(BuildContext context) => child;
}

class DeskRibbonBackdrop extends StatelessWidget {
  final Widget child;
  const DeskRibbonBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) => child;
}

class Desk3DTiltCard extends StatelessWidget {
  final Widget child;
  final double maxTilt;
  final double borderRadius;

  const Desk3DTiltCard({
    super.key,
    required this.child,
    this.maxTilt = 0.04,
    this.borderRadius = 22,
  });

  @override
  Widget build(BuildContext context) => child;
}

class DeskLiquidGoldBorder extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double strokeWidth;

  const DeskLiquidGoldBorder({
    super.key,
    required this.child,
    this.borderRadius = 22,
    this.strokeWidth = 1.4,
  });

  @override
  Widget build(BuildContext context) => child;
}

class DeskCometWave extends StatelessWidget {
  final Color color;
  final double height;

  const DeskCometWave({
    super.key,
    this.color = AppColors.brandGold,
    this.height = 24,
  });

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class DeskFlipIn extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final bool horizontal;

  const DeskFlipIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 360),
    this.horizontal = false,
  });

  @override
  Widget build(BuildContext context) => DeskFadeSlideIn(
        delay: delay,
        duration: duration,
        child: child,
      );
}

class DeskSonarRing extends StatelessWidget {
  final Widget child;
  final double size;
  final Color color;

  const DeskSonarRing({
    super.key,
    required this.child,
    this.size = 90,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) => child;
}

class DeskFloatingOrb extends StatelessWidget {
  final double size;
  final Color color;
  final double driftY;
  final Duration duration;

  const DeskFloatingOrb({
    super.key,
    this.size = 180,
    this.color = const Color(0x222B3A8C),
    this.driftY = 12,
    this.duration = const Duration(seconds: 5),
  });

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class DeskSparkline extends StatelessWidget {
  final List<double> points;
  final Color color;
  final double height;

  const DeskSparkline({
    super.key,
    required this.points,
    this.color = AppColors.primary,
    this.height = 40,
  });

  @override
  Widget build(BuildContext context) => SizedBox(height: height);
}

class DeskCinematicLogo extends StatelessWidget {
  final double size;
  const DeskCinematicLogo({super.key, this.size = 84});

  @override
  Widget build(BuildContext context) => Image.asset(
        'assets/system/logo_icon.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
      );
}

class DeskInitialOrb extends StatelessWidget {
  final String initial;
  final double size;

  const DeskInitialOrb({super.key, required this.initial, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: Center(
        child: Text(
          initial,
          style: const TextStyle(
            fontFamily: 'DeskSans',
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class DeskWorkspaceAnimation extends StatelessWidget {
  final Widget child;
  const DeskWorkspaceAnimation({super.key, required this.child});

  @override
  Widget build(BuildContext context) => DeskFadeSlideIn(child: child);
}
