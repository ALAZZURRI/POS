import 'package:flutter/material.dart';

import '../app.dart';
import '../utils/app_extension.dart';

class IconCircleColored extends StatelessWidget {
  final IconData icon;

  const IconCircleColored({required this.icon, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: Dimens.d42.responsive(),
          height: Dimens.d42.responsive(),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            borderRadius: BorderRadius.circular(150),
          ),
        ),
        Positioned.fill(
          child: Center(
            child: Icon(
              icon,
              color: context.currentTheme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
