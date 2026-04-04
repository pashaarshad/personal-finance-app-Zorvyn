import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedCounter extends StatelessWidget {
  final double value;
  final String prefix;
  final String suffix;
  final TextStyle? style;
  final Duration duration;

  const AnimatedCounter({
    super.key,
    required this.value,
    this.prefix = '',
    this.suffix = '',
    this.style,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, child) {
        String formatted;
        if (animatedValue >= 10000000) {
          formatted = '${(animatedValue / 10000000).toStringAsFixed(1)}Cr';
        } else if (animatedValue >= 100000) {
          formatted = '${(animatedValue / 100000).toStringAsFixed(1)}L';
        } else {
          formatted = _formatIndian(animatedValue.toInt());
        }
        return Text(
          '$prefix$formatted$suffix',
          style: style ??
              GoogleFonts.outfit(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
        );
      },
    );
  }

  String _formatIndian(int number) {
    if (number < 0) return '-${_formatIndian(-number)}';
    if (number < 1000) return number.toString();
    final str = number.toString();
    final len = str.length;
    String result = str.substring(len - 3);
    int pos = len - 3;
    while (pos > 0) {
      final take = pos >= 2 ? 2 : pos;
      result = '${str.substring(pos - take, pos)},$result';
      pos -= take;
    }
    return result;
  }
}
