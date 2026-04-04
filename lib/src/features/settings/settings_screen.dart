import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../utils/constants.dart';
import '../../widgets/beautiful_background.dart';
import '../../widgets/glass_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BeautifulBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Profile
          GlassCard(
            child: Row(children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
                child: Center(child: Text(AppConstants.userName[0], style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white))),
              ),
              const SizedBox(width: 16),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(AppConstants.userName, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                Text('Personal Finance Companion', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textSecondary)),
              ]),
            ]),
          ),
          const SizedBox(height: 20),

          // App Info
          Text('Preferences', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          _settingsTile(Icons.currency_rupee_rounded, 'Currency', 'INR (₹)', AppColors.income),
          _settingsTile(Icons.dark_mode_rounded, 'Theme', 'Dark Mode', AppColors.savings),
          _settingsTile(Icons.language_rounded, 'Language', 'English', AppColors.primary),

          const SizedBox(height: 20),
          Text('Data', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          _settingsTile(Icons.download_rounded, 'Export Data', 'Export as JSON', AppColors.primary),
          _settingsTile(Icons.delete_outline_rounded, 'Clear All Data', 'Remove all transactions', AppColors.expense),

          const SizedBox(height: 20),
          Text('About', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          _settingsTile(Icons.info_outline_rounded, 'App Version', '1.0.0', AppColors.textSecondary),
          _settingsTile(Icons.code_rounded, 'Built with', 'Flutter + Dart', AppColors.primary),
          _settingsTile(Icons.person_outline_rounded, 'Developer', 'Arshad Pasha', AppColors.savings),

          const SizedBox(height: 30),
          Center(
            child: Column(children: [
              Text(AppConstants.appName, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
              const SizedBox(height: 4),
              Text('Made with ❤️ for Zorvyn', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textTertiary)),
            ]),
          ),
          const SizedBox(height: 20),
        ],
      ),
    ));
  }

  Widget _settingsTile(IconData icon, String title, String subtitle, Color iconColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider.withOpacity(0.3)),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: iconColor.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
          Text(subtitle, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textTertiary)),
        ])),
        const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20),
      ]),
    );
  }
}
