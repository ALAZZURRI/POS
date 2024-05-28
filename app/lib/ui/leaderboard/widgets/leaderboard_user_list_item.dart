import 'package:flutter/material.dart';

import '../../../app.dart';

class LeaderboardUserListItem extends StatelessWidget {
  final String name;
  final String rank;
  final String postions;
  final String imageUrl;
  final String pts;
  final VoidCallback onAddPressed;

  const LeaderboardUserListItem({
    required this.rank,
    required this.name,
    required this.postions,
    required this.imageUrl,
    required this.onAddPressed,
    required this.pts,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _buildUserRankAndImage(),
      title: _buildUserName(),
      subtitle: _buildUserPositions(),
      trailing: _buildUserPointsChip(),
    );
  }

  Widget _buildUserRankAndImage() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          rank,
          style: AppTextStyles.s16w700Scrim(),
        ),
        const SizedBox(
          width: 8,
        ),
        Center(
          child: CircleAvatar(
            backgroundImage: NetworkImage(imageUrl),
          ),
        ),
      ],
    );
  }

  Widget _buildUserName() {
    return Text(
      name,
      style: AppTextStyles.s14w700Scrim(),
    );
  }

  Widget _buildUserPositions() {
    return Text(
      postions,
      style: AppTextStyles.s14w400Scrim(),
    );
  }

  Widget _buildUserPointsChip() {
    return Chip(
      label: Text(
        pts,
        style: AppTextStyles.s14w700Primary(),
      ),
      backgroundColor: AppColors.current.primaryColor.withOpacity(0.1),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.d32.responsive()),
      ),
    );
  }
}
