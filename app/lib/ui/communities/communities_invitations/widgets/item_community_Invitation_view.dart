import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../resource/styles/app_colors.dart';

class ItemCommunityInvitationView extends StatelessWidget {
  final RequestsCommunityEntity requestsCommunityEntity;
  final void Function() menuAction;

  const ItemCommunityInvitationView({
    required this.requestsCommunityEntity,
    required this.menuAction,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(
            '${UrlConstants.imageBaseUrl}${requestsCommunityEntity.communityImage}'),
      ),
      title: Text(requestsCommunityEntity.userName),
      subtitle: Text(requestsCommunityEntity.userPostion),
      trailing: Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.colorScheme.primary.withOpacity(0.1),
        ),
        child: IconButton(
          icon: const Icon(Icons.more_vert),
          color: AppColors.colorScheme.primary,
          onPressed: menuAction,
        ),
      ),
    );
  }
}
