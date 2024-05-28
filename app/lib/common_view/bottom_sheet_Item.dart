import 'package:flutter/material.dart';

import '../utils/app_values.dart';
import 'icon_circle.dart';

class BottomSheetItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color color;

  const BottomSheetItem({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap != null
          ? () {
              onTap!(); // Execute onTap callback if not null
              Navigator.pop(context);
            }
          : null,
      child: Ink(
        child: Row(
          children: [
            IconCircle(icon: icon),
            const SizedBox(width: AppValues.s8),
            Text(label),
          ],
        ),
      ),
    );
  }
}

Widget buildBottomSheetItem({
  required IconData icon,
  required String label,
  required VoidCallback onTap,
  required Color color,
}) {
  return InkWell(
    onTap: onTap,
    child: Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: ShapeDecoration(
            color: color.withOpacity(0.10),
            shape: const CircleBorder(
              side: BorderSide(width: 1, color: Colors.transparent),
            ),
          ),
          child: Icon(
            icon,
            size: 24,
            color: color,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(color: color),
        ),
      ],
    ),
  );
}
