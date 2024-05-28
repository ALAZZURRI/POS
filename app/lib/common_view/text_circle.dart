import 'package:flutter/material.dart';

import '../app.dart';

class TextCircle extends StatelessWidget {
  const TextCircle({
    required this.title,
    super.key,
    this.color = AppColors.white,
    this.backgroundColor = const Color.fromARGB(30, 246, 248, 254),
    this.onTap,
  });

  final String title;
  final Color color;
  final Color backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return onTap != null
        ? InkWell(
            onTap: onTap,
            child: Ink(
              child: _buildContainer(),
            ),
          )
        : _buildContainer();
  }

  Widget _buildContainer() {
    return Container(
      width: Dimens.d42.responsive(),
      height: Dimens.d42.responsive(),
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          title,
          style: AppTextStyles.s16w700Scrim().copyWith(color: color),
        ),
      ),
    );
  }
}
