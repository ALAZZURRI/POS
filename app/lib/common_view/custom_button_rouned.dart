import 'package:app/app.dart';
import 'package:flutter/material.dart';

class CustomButtonRouned extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final Color backgroundColor;

  const CustomButtonRouned({
    required this.title,
    required this.onPressed,
    required this.backgroundColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
      ),
      onPressed: onPressed,
      child: Text(
        title,
        style: AppTextStyles.s14w400Secondary(),
      ),
    );
  }
}
