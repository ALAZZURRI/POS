import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../app.dart';
import 'app_size.dart';
import 'app_values.dart';

class AppThemes {
  static final imageSize = ImageSize(
      small: AppSize.imageSmallSize,
      medium: AppSize.imageMediumSize,
      large: AppSize.imageLargeSize);

  static final space =
      Spacing(small: AppValues.s4, medium: AppValues.s8, large: AppValues.s16);

  static final iconSize = Spacing(
      small: Dimens.d8.responsive(),
      medium: Dimens.d16.responsive(),
      large: Dimens.d24.responsive());

  static TextTheme textTheme() {
    final TextTheme textTheme = TextTheme(
      displayLarge:
          GoogleFonts.poppins(fontSize: 97, fontWeight: FontWeight.w300),
      displayMedium:
          GoogleFonts.poppins(fontSize: 61, fontWeight: FontWeight.w300),
      displaySmall:
          GoogleFonts.poppins(fontSize: 48, fontWeight: FontWeight.w400),
      headlineMedium:
          GoogleFonts.poppins(fontSize: 34, fontWeight: FontWeight.w400),
      headlineSmall:
          GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w400),
      titleLarge:
          GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w500),
      titleMedium:
          GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400),
      titleSmall:
          GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
      bodyLarge: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400),
      bodyMedium:
          GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w400),
      labelLarge:
          GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
      bodySmall: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400),
      labelSmall: GoogleFonts.openSans(
          fontSize: 10, fontWeight: FontWeight.w400, letterSpacing: 0.5),
    ).copyWith();

    return textTheme;
  }
}
