import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../utils/app_theme.dart';

class ItemNotification extends StatelessWidget {
  const ItemNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            const CircleAvatarColored(
              label: 'A',
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'June 31, 2023',
                    style: AppThemes.textTheme().bodyMedium?.copyWith(
                        color: AppColors.colorScheme.primary,
                        fontWeight: FontWeight.bold),
                  ),
                  Text('Great news! A new course has been added by',
                      style: AppThemes.textTheme()
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  Text(
                      style: AppThemes.textTheme()
                          .bodyLarge
                          ?.copyWith(color: Colors.blueGrey),
                      'This comprehensive course dives into the world of digital marketing strategies, covering topics such as search engine optimization (SEO), social media marketing, content marketing, and more. Learn how '),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CircleAvatarColored extends StatelessWidget {
  final String label; // Add label parameter

  const CircleAvatarColored({required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            borderRadius: BorderRadius.circular(
                150), // half of width/height for a perfect circle
          ),
        ),
        Positioned.fill(
          child: Center(
            child: Text(
              label,
              style: AppThemes.textTheme().bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: AppColors.colorScheme.primary),
            ),
          ),
        ),
      ],
    );
  }
}
