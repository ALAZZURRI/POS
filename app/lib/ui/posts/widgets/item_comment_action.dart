import 'package:flutter/material.dart';

import '../../../app.dart';
import '../comments/screens/comments_screen.dart';

class ItemCommentAction extends StatelessWidget {
  final String label;

  const ItemCommentAction({required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.comment),
          onPressed: () {
            showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                builder: (context) {
                  return const FractionallySizedBox(
                    heightFactor: 0.9,
                    child: CommentsScreen(),
                  );
                });
          },
        ),
        Text(label),
      ],
    );
  }
}
