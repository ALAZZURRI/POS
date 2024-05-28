import 'package:flutter/material.dart';

AppBar buildCustomAppBar({
  required BuildContext context,
  required String title, Widget? leading,
  VoidCallback? onLeadingPressed,
}) {
  return AppBar(
    backgroundColor: Colors.transparent,
    leading: leading ??
        IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: onLeadingPressed ??
              () {
                Navigator.pop(context);
              },
        ),
    title: Text(
      title,
    ),
  );
}
