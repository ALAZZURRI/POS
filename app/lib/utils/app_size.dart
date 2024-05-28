import 'package:flutter/material.dart';

class AppSize {
  AppSize._();


  static const double borderRadius = 8.0;
  static const double buttonHeight = 48.0;
  static const double appBarHeight = 56.0;

  static const double imageSmallSize = 16.0;
  static const double imageMediumSize = 32.0;
  static const double imageLargeSize = 42.0;
  static const double imageXLargeSize = 100.0;
}

class FontSize {
  static const double paragraph = 12.0;
  static const double details = 14.0;
  static const double bodyText = 16.0;
  static const double subTitle = 18.0;
  static const double title = 24.0;
  static const double mainTitle = 32.0;
}

class FontWeights {
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
}

class Spacing {
  final double small;
  final double medium;
  final double large;

  Spacing({
    required this.small,
    required this.medium,
    required this.large,
  });
}

class ImageSize {
  final double small;
  final double medium;
  final double large;

  ImageSize({
    required this.small,
    required this.medium,
    required this.large,
  });
}

class IconSize {
  final double small;
  final double medium;
  final double large;

  IconSize({
    required this.small,
    required this.medium,
    required this.large,
  });
}
