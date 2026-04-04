import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class BeautifulBackground extends StatelessWidget {
  final Widget child;

  const BeautifulBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Ambient Glows
        Positioned(
          top: -100,
          left: -100,
          child: _GlowOrb(color: AppColors.primary.withValues(alpha: 0.15), size: 300),
        ),
        Positioned(
          bottom: -50,
          right: -50,
          child: _GlowOrb(color: AppColors.savings.withValues(alpha: 0.15), size: 250),
        ),
        Positioned(
          top: 300,
          right: -150,
          child: _GlowOrb(color: AppColors.income.withValues(alpha: 0.12), size: 300),
        ),
        // Content
        SafeArea(
          bottom: false,
          child: child,
        ),
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final Color color;
  final double size;

  const _GlowOrb({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
        child: Container(color: Colors.transparent),
      ),
    );
  }
}
