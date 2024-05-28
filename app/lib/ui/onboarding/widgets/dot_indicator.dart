import 'package:flutter/material.dart';

import '../../../resource/styles/app_colors.dart';

class DotIndicator extends StatelessWidget {
  final bool isActive;

  const DotIndicator({required this.isActive, super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: isActive
            ? AppColors.defaultAppColor.primaryColor
            : AppColors.current.primaryColor.withOpacity(0.3),
      ),
      margin: const EdgeInsets.only(right: 5),
      height: 10,
      curve: Curves.easeIn,
      width: isActive ? 20 : 10,
    );
  }
}
