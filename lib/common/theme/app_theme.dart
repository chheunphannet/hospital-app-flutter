import 'package:material_ui/material_ui.dart';

extension ColorOpacityScale on Color {
  Color get p100 => this;
  Color get p90 => withValues(alpha: 0.90);
  Color get p80 => withValues(alpha: 0.80);
  Color get p70 => withValues(alpha: 0.70);
  Color get p60 => withValues(alpha: 0.60);
  Color get p50 => withValues(alpha: 0.50);
  Color get p40 => withValues(alpha: 0.40);
  Color get p30 => withValues(alpha: 0.30);
  Color get p20 => withValues(alpha: 0.20);
  Color get p10 => withValues(alpha: 0.10);
}

class AppColor {
  AppColor._(); //cannot AppColor() outside this file

  static const primary = Color(0xFF6993EB);
  static const secondary = Color(0xFF4F7BD7);
  static const tertiary = Color(0xFF395595);
  static const accent = Color(0xFF395691);
  static const error = Color(0xFFFC484D);
  static const neutral = Color(0xFFD8D8D8);
}

class AppTheme {
  // ThemData object that holds all the visual styling
  AppTheme._();

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      primary: AppColor.primary,
      secondary: AppColor.secondary,
      error: AppColor.error,
      surface: AppColor.neutral,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          AppColor.tertiary, // default background for every Scaffold
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColor.neutral.p80,
        hintStyle: TextStyle(
          color: AppColor.secondary.p60,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColor.primary, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColor.tertiary, width: 1.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.tertiary,
          foregroundColor: Colors.white, //text color
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
          textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ).copyWith(
          elevation: const WidgetStatePropertyAll(0),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: AppColor.accent.p40,
        thickness: 1,
      ), //line
    );
  }
}
