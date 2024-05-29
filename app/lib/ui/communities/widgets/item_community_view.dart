import 'package:avatar_stack/avatar_stack.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/custom_spacer.dart';
import 'chip_community.dart';

class ItemCommunityView extends BaseWidget {
  ItemCommunityView({required this.communityEntity, super.key});

  final CommunityEntity communityEntity;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Dimens.d100.responsive(),
      child: InkWell(
        onTap: () {
          navigator.push(AppRouteInfo.communityDetails(communityEntity));
        },
        child: Padding(
          padding: EdgeInsets.all(Dimens.d8.responsive()),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCircleAvatar(),
              CustomSpace(
                  type: SpaceType.horizontal,
                  spaceValue: Dimens.d8.responsive()),
              Expanded(
                child: _buildCommunityDetails(communityEntity.title),
              ),
              _buildJoinChip(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCircleAvatar() {
    return Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
        ),
        elevation: 1,
        child: ClipRRect(
          borderRadius:
              BorderRadius.all(Radius.circular(Dimens.d8.responsive())),
          child: CustomNetworkImage(
            height: Dimens.d100.responsive(),
            width: Dimens.d100.responsive(),
            url: '${UrlConstants.imageBaseUrl}${communityEntity.coverImageUrl}',
            type: ImageType.Box,
          ),
        ));
  }

  Widget _buildCommunityDetails(String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(
          name,
          style: AppTextStyles.s16w700Scrim(),
        ),
        CustomSpace(
            type: SpaceType.vertical, spaceValue: Dimens.d16.responsive()),
        _buildAvatarStack(),
      ],
    );
  }

  Widget _buildAvatarStack() {
    return AvatarStack(
      height: Dimens.d42.responsive(),
      avatars: [
        for (var memeber in communityEntity.communityMembers)
          NetworkImage('${UrlConstants.imageBaseUrl}${memeber.userImage!}'),
      ],
    );
  }

  Widget _buildJoinChip() {
    return InkWell(
      onTap: () {
        navigator.showDialog(
          AppPopupInfo.successDialog(
            title: S.current.request_sent_title,
            message: S.current.request_sent_desc,
            onPositiveButtonPressed: Func0(() async {}),
            onNeutralButtonPressed: Func0(() async {}),
          ),
          useRootNavigator: true,
        );
      },
      child: const ChipCommunity(
        type: ChipType.Join,
      ),
    );
  }
}
