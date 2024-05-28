import 'package:flutter/material.dart';

enum SpaceType { horizontal, vertical, verticalSpace }

class CustomSpace extends StatelessWidget {
  final SpaceType type;
  final double spaceValue;

  const CustomSpace({
    required this.type,
    required this.spaceValue,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return type == SpaceType.horizontal
        ? SizedBox(width: spaceValue)
        : SizedBox(height: spaceValue);
  }
}
