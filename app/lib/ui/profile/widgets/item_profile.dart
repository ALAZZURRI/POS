import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../utils/app_theme.dart';

class ItemProfile extends StatelessWidget {
  final String title;
  final IconData icon; // Added icon parameter
  final VoidCallback onPressed; // Added callback parameter

  const ItemProfile({
    required this.title,
    required this.icon,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed, // Use the provided callback when the item is tapped
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            IconCircleColored(
              icon: icon,
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: Text(
                title,
                style: AppThemes.textTheme()
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Icon(
              Icons.navigate_next_sharp,
              color: Colors.grey.shade500,
            ),
          ],
        ),
      ),
    );
  }
}
