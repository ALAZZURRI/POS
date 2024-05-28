import 'dart:math';

import 'package:flutter/material.dart';

import '../../../common_view/base_widget.dart';
import '../../../utils/app_theme.dart';

class ChipsItems extends BaseWidget {
  ChipsItems(
      {required this.title,
      required this.items,
      required this.isEditMode,
      this.callback,
      super.key});

  final String title;
  final List<String> items;

  final bool isEditMode;
  final VoidCallback? callback;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Text(
                title,
                style: AppThemes.textTheme().titleLarge,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: callback,
            ),
          ],
        ),
        const SizedBox(
          height: 8,
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8.0,
          runSpacing: 8.0,
          children: [
            ...List.generate(
                items.length,
                (index) => Chip(
                      label: Text(items[index]),
                      backgroundColor: _getRandomColor(),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32.0),
                      ),
                    )),

            // Add more Chip widgets as needed
          ],
        ),
      ],
    );
  }
}

Color _getRandomColor() {
  final Random random = Random();
  return Color.fromARGB(
    255,
    random.nextInt(256),
    random.nextInt(256),
    random.nextInt(256),
  );
}
