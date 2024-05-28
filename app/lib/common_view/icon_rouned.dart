import 'package:flutter/material.dart';

class IconRound extends StatelessWidget {
  final IconData icon;
  final VoidCallback? callback;
  final Color iconTint;
  final Color backgroundColor;

  const IconRound({
    required this.icon, super.key,
    this.callback,
    this.iconTint = Colors.black,
    this.backgroundColor = const Color(0xB3FFFFFF),
  });

  @override
  Widget build(BuildContext context) {
    Widget iconWidget = Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: backgroundColor,
      ),
      child: Icon(
        icon,
        color: iconTint,
      ),
    );

    if (callback != null) {
      iconWidget = InkWell(
        onTap: callback,
        child: iconWidget,
      );
    }

    return Ink(child: iconWidget);
  }
}
