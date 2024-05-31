import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../resource/styles/app_colors.dart';

class ItemMyRequestCommunityView extends StatelessWidget {
  final RequestsCommunityEntity requestsCommunityEntity;
  final void Function() menuAction;

  const ItemMyRequestCommunityView({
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
      title: Text(requestsCommunityEntity.communityName),
      subtitle: Text(requestsCommunityEntity.requestDate.toString()),
      trailing: Container(
        width: 40.0,
        height: 40.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.colorScheme.primary.withOpacity(0.1),
        ),
        child: IconButton(
          icon: const Icon(Icons.close),
          color: AppColors.colorScheme.primary,
          onPressed: menuAction,
        ),
      ),
    );
  }
}
