import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color primaryGreen = Color(0xFF0E7C3A);
  static const Color scaffoldBg = Color(0xFFF6F8F7);
  static const Color cardBg = Colors.white;
  static const Color softGreenBg = Color(0xFFE3ECE6);
  static const Color softRedBg = Color(0xFFFEE4E2);
  static const Color avatarIcon = Color(0xFF63786B);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color dangerRed = Color(0xFFD92D20);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.scaffoldBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryGreen,
        primary: AppColors.primaryGreen,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        shape: CircleBorder(),
      ),
    );
  }
}
