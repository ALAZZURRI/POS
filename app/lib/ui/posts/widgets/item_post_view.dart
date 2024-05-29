import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../common_view/base_widget.dart';
import '../../../utils/app_theme.dart';
import 'item_comment_action.dart';
import 'item_favorite_action.dart';

class ItemPostView extends BaseWidget {
  ItemPostView({
    required this.postEntity,
    super.key,
  });

  final PostEntity postEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildUserAvatar(),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: _buildPostContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildUserAvatar() {
    return InkWell(
      onTap: () {
        navigator.push(AppRouteInfo.profile(postEntity.userId));
      },
      child: CircleAvatar(
        backgroundImage:
            NetworkImage('${UrlConstants.imageBaseUrl}${postEntity.userImage}'),
        radius: 24,
      ),
    );
  }

  Widget _buildPostContent(BuildContext context) {
    return InkWell(
      onTap: () {
        navigator.push(AppRouteInfo.postsDetails(postEntity));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFirstRow(context),
          const SizedBox(height: 8),
          _buildSecondRow(),
          const SizedBox(height: 8),
          _buildImagePost(),
          _buildThirdRow(),
        ],
      ),
    );
  }

  Widget _buildFirstRow(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  postEntity.userName,
                  style: AppThemes.textTheme()
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 4),
                const Image(
                  image: AssetImage('assets/images/android_bag.png'),
                  width: 24,
                  height: 24,
                ),
                Text(' ${postEntity.createdAt!.toStringWithFormat('MMM dd')}'),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSecondRow() {
    return Text(
      postEntity.content,
      style: const TextStyle(fontSize: 16),
    );
  }

  Widget _buildImagePost() {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: Image.network(
          '${UrlConstants.imageBaseUrl}${postEntity.image}',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildThirdRow() {
    return Row(
      children: [
        ItemFavoriteAction(
          numberOfLikes: postEntity.numberOfLikes,
          isFavorite: postEntity.isLikedByCurrentUser,
          postId: postEntity.postID,
        ),
        ItemCommentAction(
          numberOfComments: postEntity.numberOfComments.toString(),
          postId: postEntity.postID,
        ),
      ],
    );
  }
}
