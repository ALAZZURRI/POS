import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../resource/styles/app_colors.dart';

class ItemCommunityMember extends StatelessWidget {
  final CommunityMembersEntity communityMembersEntity;
  final void Function() onDeleteMemeber;
  final bool isOwnerCommunity;

  const ItemCommunityMember({
    required this.communityMembersEntity,
    required this.onDeleteMemeber,
    required this.isOwnerCommunity,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(
            '${UrlConstants.imageBaseUrl}${communityMembersEntity.userImage}'),
      ),
      title: Text(communityMembersEntity.userName!),
      subtitle: const Text('Postion'),
      trailing: isOwnerCommunity
          ? Container(
              width: 40.0,
              height: 40.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.colorScheme.primary.withOpacity(0.1),
              ),
              child: IconButton(
                icon: const Icon(Icons.delete),
                color: AppColors.colorScheme.primary,
                onPressed: onDeleteMemeber,
              ),
            )
          : null,
    );
  }
}
