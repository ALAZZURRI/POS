import 'package:flutter/material.dart';

enum DividerAxis { horizontal, vertical }

class CustomDivider extends StatelessWidget {
  final DividerAxis axis;
  final double? size;
  final Color? color = Colors.grey.shade300;

  CustomDivider({required this.axis, super.key, this.size});

  @override
  Widget build(BuildContext context) {
    if (axis == DividerAxis.vertical) {
      return Divider(
        height: size ?? 1.0,
        thickness: size ?? 1.0,
        color: color,
      );
    } else {
      return VerticalDivider(
        width: size ?? 1.0,
        thickness: size ?? 1.0,
        color: color,
      );
    }
  }
}
