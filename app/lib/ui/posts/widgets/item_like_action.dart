import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import 'likes_body_view.dart';

class ItemLikeAction extends StatelessWidget {
  const ItemLikeAction(
      {required this.entity, required this.onLikePressed, super.key});

  final PostEntity entity;
  final VoidCallback onLikePressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.favorite,
            color: entity.isLikedByCurrentUser ? Colors.red : Colors.black,
          ),
          onPressed: onLikePressed,
        ),
        InkWell(
            onTap: () {
              showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  showDragHandle: true,
                  builder: (context) {
                    return FractionallySizedBox(
                      heightFactor: 0.9,
                      child: LikesBodyView(postId: entity.postID),
                    );
                  });
            },
            child: Text(entity.numberOfLikes.toString())),
      ],
    );
  }
}

