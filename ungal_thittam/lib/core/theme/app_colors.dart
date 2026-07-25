import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFFFF6B35);       // Orange (#FF6B35)
  static const Color primaryDark = Color(0xFFE85A22);
  static const Color primaryLight = Color(0xFFFF8C5A);
  static const Color secondary = Color(0xFF2E7D32);     // Green (#2E7D32)
  static const Color secondaryLight = Color(0xFF4CAF50);
  static const Color info = Color(0xFF2563EB);          // Blue (#2563EB)
  static const Color accent = Color(0xFFFFB703);        // Yellow/Gold

  // Backgrounds & Surface
  static const Color background = Color(0xFFF9FAFB);    // Soft white
  static const Color surface = Colors.white;
  static const Color cardBackground = Colors.white;

  // Text Colors
  static const Color textPrimary = Color(0xFF111827);   // Dark Charcoal
  static const Color textSecondary = Color(0xFF6B7280); // Medium Grey
  static const Color textHint = Color(0xFF9CA3AF);      // Light Grey
  static const Color textOnPrimary = Colors.white;

  // Status
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Border & Divider
  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFF3F4F6);

  // Category Colors
  static const Color educationColor = Color(0xFF2563EB);    // Blue
  static const Color farmerColor = Color(0xFF2E7D32);       // Green
  static const Color womenColor = Color(0xFFE11D48);        // Pink/Red
  static const Color scholarshipColor = Color(0xFFEA580C);  // Orange
  static const Color healthColor = Color(0xFFDC2626);       // Red
  static const Color employmentColor = Color(0xFF7C3AED);   // Purple

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFE85A22)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFE8543A), Color(0xFF2E7D32)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient aiBannerGradient = LinearGradient(
    colors: [Color(0xFFECFDF5), Color(0xFFD1FAE5)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}