import 'package:flutter/material.dart';

import '../../../../app.dart';

class AwardItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color cardColor;
  final VoidCallback? onTapCallback;

  const AwardItem({
    required this.title,
    required this.subtitle,
    required this.cardColor,
    this.onTapCallback, // Optional callback parameter
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCallback, // Assign the callback function to the onTap event
      child: Container(
        height: Dimens.d72.responsive(),
        margin: const EdgeInsets.all(0),
        child: Card(
          color: cardColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14, color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
