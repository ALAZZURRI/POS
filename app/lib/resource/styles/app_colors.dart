// ignore_for_file: avoid_hard_coded_colors
import 'package:flutter/material.dart';

import '../../app.dart';

class AppColors {
  const AppColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.primaryGradient,
  });

  static late AppColors current;

  static const green = Colors.green;
  static const orange = Colors.orange;
  static const white = Colors.white;
  static final black30 = Colors.black.withOpacity(0.3);
  static const gold = Color(0xFFFFD700);
  static const grey = Colors.grey;
  static const silver = Color(0xFFC0C0C0);
  static const bronze = Color(0xFFCD7F32);
  static const orangeLite = Color(0xFFE4897B);
  static final white20 = Colors.white.withOpacity(0.20);
  static final white70 = Colors.white.withOpacity(0.70);
  static const challengesColor = Color(0xFF4DA8F9);
  static const cyanColor = Color(0xFF2DD4BF);

  final Color primaryColor;
  final Color secondaryColor;
  final Color primaryTextColor;
  final Color secondaryTextColor;

  /// gradient
  final LinearGradient primaryGradient;

  static final defaultAppColor = AppColors(
      primaryColor: colorScheme.primary,
      secondaryColor: colorScheme.secondary,
      primaryTextColor: colorScheme.onPrimary,
      secondaryTextColor: colorScheme.onSecondary,
      primaryGradient: redGradient);

  static AppColors of(BuildContext context) {
    final appColor = Theme.of(context).appColor;

    current = appColor;

    return current;
  }

  AppColors copyWith({
    Color? primaryColor,
    Color? secondaryColor,
    Color? primaryTextColor,
    Color? secondaryTextColor,
    LinearGradient? primaryGradient,
  }) {
    return AppColors(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      primaryTextColor: primaryTextColor ?? this.primaryTextColor,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
      primaryGradient: primaryGradient ?? this.primaryGradient,
    );
  }

  static const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFFB41F4B),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFFFD9DD),
    onPrimaryContainer: Color(0xFF400013),
    secondary: Color(0xFF76565A),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFFD9DD),
    onSecondaryContainer: Color(0xFF2C1519),
    tertiary: Color(0xFF99405C),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFD9E1),
    onTertiaryContainer: Color(0xFF3F001A),
    error: Color(0xFFBA1A1A),
    errorContainer: Color(0xFFFFDAD6),
    onError: Color(0xFFFFFFFF),
    onErrorContainer: Color(0xFF410002),
    background: Color(0xFFFFFBFF),
    onBackground: Color(0xFF201A1B),
    surface: Color(0xFFFFFBFF),
    onSurface: Color(0xFF201A1B),
    surfaceVariant: Color(0xFFF3DDDF),
    onSurfaceVariant: Color(0xFF524345),
    outline: Color(0xFF847374),
    onInverseSurface: Color(0xFFFBEEEE),
    inverseSurface: Color(0xFF362F2F),
    inversePrimary: Color(0xFFFFB2BC),
    shadow: Color(0xFF000000),
    surfaceTint: Color(0xFFB41F4B),
    outlineVariant: Color(0xFFD7C1C3),
    scrim: Color(0xFF000000),
  );

  static const LinearGradient redGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: <Color>[Color(0xFFB41F4B), Color(0xFF312048)],
  );

  static const LinearGradient challengesColorGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[Color(0xFF51D2F4), Color(0xFF4C9AFC)],
  );

  static const LinearGradient quizzesColorGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[Color(0xFFFF8601), Color(0xFFFFBE01)],
  );

  static const LinearGradient pollsColorGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[Color(0xFFFC5550), Color(0xFFF74172)],
  );
}
