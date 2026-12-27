import 'package:material_ui/material_ui.dart';

class AppColors {
  const AppColors._();

  static const primary = Color(0xFF246B4B);
  static const canvas = Color(0xFFF5F8F5);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFF0F5F1);
  static const onSurface = Color(0xFF17231C);
  static const onSurfaceVariant = Color(0xFF536158);
  static const outlineVariant = Color(0xFFD9E2DA);
  static const primaryContainer = Color(0xFFDCEFE2);
  static const onPrimaryContainer = Color(0xFF143D2B);

  static const darkCanvas = Color(0xFF101713);
  static const darkSurface = Color(0xFF171F1A);
  static const darkSurfaceContainerLow = Color(0xFF202A23);
  static const darkOutlineVariant = Color(0xFF414C44);
  static const darkPrimaryContainer = Color(0xFF244D38);
  static const darkOnPrimaryContainer = Color(0xFFD4F0DB);
}

class AppSpacing {
  const AppSpacing._();

  static const xSmall = 4.0;
  static const small = 8.0;
  static const medium = 16.0;
  static const large = 24.0;
  static const xLarge = 32.0;
}

class AppRadii {
  const AppRadii._();

  static const input = 16.0;
  static const button = 16.0;
  static const card = 24.0;
}

class AppTheme {
  const AppTheme._();

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      surface: isDark ? AppColors.darkSurface : AppColors.surface,
    ).copyWith(
      onSurface: isDark ? const Color(0xFFE3EAE4) : AppColors.onSurface,
      onSurfaceVariant:
          isDark ? const Color(0xFFB9C7BC) : AppColors.onSurfaceVariant,
      surfaceContainerLow: isDark
          ? AppColors.darkSurfaceContainerLow
          : AppColors.surfaceContainerLow,
      outlineVariant:
          isDark ? AppColors.darkOutlineVariant : AppColors.outlineVariant,
      primaryContainer:
          isDark ? AppColors.darkPrimaryContainer : AppColors.primaryContainer,
      onPrimaryContainer: isDark
          ? AppColors.darkOnPrimaryContainer
          : AppColors.onPrimaryContainer,
    );
    final base = ThemeData.from(colorScheme: colorScheme, useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor:
          isDark ? AppColors.darkCanvas : AppColors.canvas,
      textTheme: base.textTheme.copyWith(
        displaySmall: base.textTheme.displaySmall?.copyWith(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.2,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 1.15,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(
          fontSize: 16,
          height: 1.45,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.darkCanvas : AppColors.canvas,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.medium,
        ),
        prefixIconColor: colorScheme.primary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.button),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.button),
          ),
        ),
      ),
    );
  }
}
