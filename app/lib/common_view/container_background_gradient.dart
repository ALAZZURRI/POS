import 'package:app/app.dart';
import 'package:flutter/material.dart';

class ContainerBackgroundGradient extends StatelessWidget {
  const ContainerBackgroundGradient({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
          gradient: AppColors.redGradient,
        ),
        child: child);
  }
}
