import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

class ItemCommentAction extends StatelessWidget {
  final PostEntity entity;

  const ItemCommentAction({required this.entity, super.key});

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
                      postId: entity.postID,
                    ),
                  );
                });
          },
        ),
        Text('${entity.numberOfComments}'),
      ],
    );
  }
}
