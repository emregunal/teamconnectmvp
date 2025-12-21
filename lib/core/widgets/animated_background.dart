import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Animasyonlu arka plan widget
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  final bool isDark;

  const AnimatedBackground({
    super.key,
    required this.child,
    this.isDark = false,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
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
        // Gradient background
        Container(
          decoration: BoxDecoration(
            gradient: widget.isDark 
              ? AppColors.backgroundGradientDark 
              : AppColors.backgroundGradientLight,
          ),
        ),
        
        // Animated shapes
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: _BackgroundPainter(
                animation: _controller.value,
                isDark: widget.isDark,
              ),
              size: Size.infinite,
            );
          },
        ),
        
        // Content
        widget.child,
      ],
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  final double animation;
  final bool isDark;

  _BackgroundPainter({
    required this.animation,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Animated circles
    final circles = [
      _Circle(
        center: Offset(
          size.width * 0.2 + math.sin(animation * 2 * math.pi) * 30,
          size.height * 0.3 + math.cos(animation * 2 * math.pi) * 20,
        ),
        radius: 100,
        color: (isDark ? AppColors.primary : AppColors.primaryLight).withOpacity(0.1),
      ),
      _Circle(
        center: Offset(
          size.width * 0.8 + math.cos(animation * 2 * math.pi) * 25,
          size.height * 0.2 + math.sin(animation * 2 * math.pi) * 35,
        ),
        radius: 80,
        color: (isDark ? AppColors.secondary : AppColors.secondaryLight).withOpacity(0.08),
      ),
      _Circle(
        center: Offset(
          size.width * 0.5 + math.sin(animation * 2 * math.pi + 1) * 40,
          size.height * 0.7 + math.cos(animation * 2 * math.pi + 1) * 30,
        ),
        radius: 120,
        color: (isDark ? AppColors.accent : AppColors.accentLight).withOpacity(0.06),
      ),
      _Circle(
        center: Offset(
          size.width * 0.1 + math.cos(animation * 2 * math.pi + 2) * 20,
          size.height * 0.8 + math.sin(animation * 2 * math.pi + 2) * 25,
        ),
        radius: 60,
        color: (isDark ? AppColors.primary : AppColors.primaryLight).withOpacity(0.07),
      ),
    ];

    for (final circle in circles) {
      paint.color = circle.color;
      canvas.drawCircle(circle.center, circle.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}

class _Circle {
  final Offset center;
  final double radius;
  final Color color;

  _Circle({
    required this.center,
    required this.radius,
    required this.color,
  });
}
