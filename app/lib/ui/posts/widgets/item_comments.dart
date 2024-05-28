import 'package:flutter/material.dart';

import '../../../utils/app_theme.dart';

class ItemComment extends StatelessWidget {
  final String name;
  final String comment;
  final String imageUrl;

  final String date;

  const ItemComment({
    required this.name,
    required this.imageUrl,
    required this.comment,
    required this.date,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 32.0,
          backgroundImage: NetworkImage(imageUrl),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: AppThemes.textTheme()
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                date,
                textAlign: TextAlign.center,
                style: AppThemes.textTheme().bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500, color: Colors.grey.shade700),
              ),
              Text(
                comment,
                style: AppThemes.textTheme().labelLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
