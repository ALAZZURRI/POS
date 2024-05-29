import 'package:flutter/material.dart';

import '../../../app.dart';

class ItemCommentAction extends StatelessWidget {
  final String postId;
  final String numberOfComments;

  const ItemCommentAction(
      {required this.postId, required this.numberOfComments, super.key});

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
                  return FractionallySizedBox(
                    heightFactor: 0.9,
                    child: CommentsBodyView(
                      postId: postId,
                    ),
                  );
                });
          },
        ),
        Text(numberOfComments),
      ],
    );
  }
}
