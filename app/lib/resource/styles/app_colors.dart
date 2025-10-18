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
  primary: Color(0xFF006B5D),
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFF79F8DC),
  onPrimaryContainer: Color(0xFF00201A),
  secondary: Color(0xFF4C635C),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFCFE9DF),
  onSecondaryContainer: Color(0xFF072019),
  tertiary: Color(0xFF3A6470),
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFBEEAF7),
  onTertiaryContainer: Color(0xFF001F27),
  error: Color(0xFFBA1A1A),
  errorContainer: Color(0xFFFFDAD6),
  onError: Color(0xFFFFFFFF),
  onErrorContainer: Color(0xFF410002),
  background: Color(0xFFFBFDFB),
  onBackground: Color(0xFF191C1B),
  surface: Color(0xFFFBFDFB),
  onSurface: Color(0xFF191C1B),
  surfaceVariant: Color(0xFFDBE5E0),
  onSurfaceVariant: Color(0xFF3F4945),
  outline: Color(0xFF6F7975),
  onInverseSurface: Color(0xFFEFF1EF),
  inverseSurface: Color(0xFF2D312F),
  inversePrimary: Color(0xFF57DBC0),
  shadow: Color(0xFF000000),
  surfaceTint: Color(0xFF006B5D),
  outlineVariant: Color(0xFFBFC9C4),
  scrim: Color(0xFF000000),
);

static const LinearGradient redGradient = LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: <Color>[Color(0xFF00BFA5), Color(0xFF006B5D)],
);

static const LinearGradient challengesColorGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: <Color>[Color(0xFF4CAF50), Color(0xFF81C784)],
);

static const LinearGradient quizzesColorGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: <Color>[Color(0xFFFFB300), Color(0xFFFFE082)],
);

static const LinearGradient pollsColorGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: <Color>[Color(0xFFFF5252), Color(0xFFD32F2F)],
);
}
