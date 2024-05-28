import 'package:flutter/material.dart';

class Top3ofUsers extends StatelessWidget {
  final List<Widget> topItems;

  const Top3ofUsers({required this.topItems, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: topItems,
    );
  }
}
