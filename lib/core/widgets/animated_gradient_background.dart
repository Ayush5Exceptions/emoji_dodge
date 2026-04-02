import 'dart:ui';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class AnimatedGradientBackground extends StatefulWidget {
  const AnimatedGradientBackground({super.key});

  @override
  State<AnimatedGradientBackground> createState() =>
      _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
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
        final t = _controller.value;
        final gradientT = (math.sin((t * 2 * math.pi) - (math.pi / 2)) + 1) / 2;
        final wave1 = math.sin(t * 2 * math.pi);
        final wave2 = math.cos((t * 2 * math.pi * 0.9) + 1.1);
        final wave3 = math.sin((t * 2 * math.pi * 1.35) + 2.4);

        final topColor = Color.lerp(
          const Color(0xFF071124),
          const Color(0xFF1C1045),
          gradientT,
        )!;
        final bottomColor = Color.lerp(
          const Color(0xFF102B45),
          const Color(0xFF13302D),
          gradientT,
        )!;

        return Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [topColor, bottomColor],
                ),
              ),
            ),
            Positioned(
              top: -150 + (110 * wave1),
              left: -80 + (135 * wave2),
              child: _GlowOrb(
                color: const Color(0xFF58F4FF).withValues(alpha: 0.24),
                size: 300,
              ),
            ),
            Positioned(
              bottom: -150 + (95 * wave2),
              right: -70 + (120 * wave3),
              child: _GlowOrb(
                color: const Color(0xFFFF5DBA).withValues(alpha: 0.2),
                size: 260,
              ),
            ),
            Positioned(
              top: (MediaQuery.sizeOf(context).height * 0.38) + (80 * wave3),
              left: -120 + (165 * wave1),
              child: _GlowOrb(
                color: const Color(0xFF6DFEAA).withValues(alpha: 0.15),
                size: 240,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
      ),
    );
  }
}
