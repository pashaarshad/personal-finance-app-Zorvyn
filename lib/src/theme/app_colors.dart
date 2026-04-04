import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Premium Light / Pearlescent Background
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color surfaceLight = Color(0xFFE2E8F0);

  // Vibrant Premium Accents
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);

  // Semantic Colors (Bright & Professional)
  static const Color income = Color(0xFF10B981); // Emerald Green
  static const Color incomeLight = Color(0xFF34D399);
  static const Color expense = Color(0xFFF43F5E); // Rose Red
  static const Color expenseLight = Color(0xFFFB7185);
  static const Color savings = Color(0xFF0EA5E9); // Electric Cyan
  static const Color savingsLight = Color(0xFF38BDF8);

  // Text
  static const Color textPrimary = Color(0xFF0F172A); // Very Dark Slate
  static const Color textSecondary = Color(0xFF64748B); // Slate Gray
  static const Color textTertiary = Color(0xFF94A3B8); // Light Slate Gray

  // Others
  static const Color divider = Color(0xFFE2E8F0);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);

  // Category Colors
  static const List<Color> categoryColors = [
    Color(0xFF6366F1), // Indigo
    Color(0xFFEC4899), // Pink
    Color(0xFFF59E0B), // Amber
    Color(0xFF10B981), // Emerald
    Color(0xFF3B82F6), // Blue
    Color(0xFF8B5CF6), // Violet
    Color(0xFF14B8A6), // Teal
    Color(0xFFF43F5E), // Rose
    Color(0xFF0EA5E9), // Sky
    Color(0xFFEAB308), // Yellow
    Color(0xFF64748B), // Slate
    Color(0xFF84CC16), // Lime
  ];

  // Professional Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)], // Indigo to Violet
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xEEFFFFFF), Color(0xCCFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient incomeGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient expenseGradient = LinearGradient(
    colors: [Color(0xFFF43F5E), Color(0xFFE11D48)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient savingsGradient = LinearGradient(
    colors: [Color(0xFF0EA5E9), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient balanceGradient = LinearGradient(
    colors: [Color(0xFF0F172A), Color(0xFF1E293B)], // Premium Dark Slate
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
