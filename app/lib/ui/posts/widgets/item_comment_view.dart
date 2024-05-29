import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../utils/app_theme.dart';

class ItemCommentView extends StatelessWidget {
  final CommentEntity commentEntity;
  final void Function(CommentEntity) onAddCommentCallback;

  const ItemCommentView({
    required this.commentEntity,
    required this.onAddCommentCallback,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 32.0,
          backgroundImage: NetworkImage(
              '${UrlConstants.imageBaseUrl}${commentEntity.userImage!}'),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                commentEntity.userName!,
                style: AppThemes.textTheme()
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                '',
                textAlign: TextAlign.center,
                style: AppThemes.textTheme().bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500, color: Colors.grey.shade700),
              ),
              Text(
                commentEntity.content!,
                style: AppThemes.textTheme().labelLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
