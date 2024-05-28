import 'package:flutter/material.dart';

import '../../../app.dart';

class ChipCommunity extends StatelessWidget {
  final ChipType type;

  const ChipCommunity({required this.type, super.key});

  @override
  Widget build(BuildContext context) {
    late IconData icon;
    late String label;
    late Color color;

    switch (type) {
      case ChipType.Join:
        icon = Icons.add_circle_outline;
        label = S.current.join_label;
        color = AppColors.current.primaryColor;
        break;
      case ChipType.Joined:
        icon = Icons.check;
        label = S.current.joined_label;
        color = AppColors.green;
        break;
      case ChipType.Pending:
        icon = Icons.access_time;
        label = S.current.pending_label;
        color = AppColors.orange;
        break;
    }

    return Chip(
      avatar: Icon(
        icon,
        color: color,
      ),
      label: Text(
        label,
        style: AppTextStyles.s14w700Primary().copyWith(color: color),
      ),
      backgroundColor: color.withOpacity(0.2),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32.0),
      ),
    );
  }
}

enum ChipType { Join, Joined, Pending }
