import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../utils/app_theme.dart';

class PostHeader extends StatelessWidget {
  const PostHeader({
    required this.entity,
    super.key,
  });

  final PostEntity entity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage:
                NetworkImage('${UrlConstants.imageBaseUrl}${entity.userImage}'),
            radius: 24,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // First Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              entity.userName,
                              style: AppThemes.textTheme()
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 4),
                            const Image(
                              image:
                                  AssetImage('assets/images/android_bag.png'),
                              width: 24,
                              height: 24,
                            ),
                            Text(
                                ' · ${entity.createdAt!.toStringWithFormat('MMM dd')}'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Second Row
                Text(
                  entity.content,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),

                // Show image post if available
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.network(
                      '${UrlConstants.imageBaseUrl}${entity.image}',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Third Row
                const Row(
                  children: [
                    // ItemFavoriteAction(
                    //   numberOfLikes: entity.numberOfLikes,
                    //   isFavorite: false,
                    //   postId: entity.postID,
                    // ),
                    // ItemCommentAction(
                    //   numberOfComments: entity.numberOfLikes.toString(),
                    //   postId:entity.postID,
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
