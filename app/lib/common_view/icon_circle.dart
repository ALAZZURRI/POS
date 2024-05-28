import 'package:flutter/material.dart';

import '../../../app.dart';

class IconCircle extends StatelessWidget {
  const IconCircle({
    required this.icon,
    super.key,
    this.iconTint = Colors.white,
    this.backgroundColor = const Color.fromARGB(30, 246, 248, 254),
    this.onTap,
  });

  final IconData icon;
  final Color iconTint;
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
        child: Icon(
          icon,
          color: iconTint,
          size: Dimens.d24.responsive(),
        ),
      ),
    );
  }
}
