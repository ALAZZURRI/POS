import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';

class CommunityDetailsAppBar extends BaseWidget {
  CommunityDetailsAppBar(
      {required this.isMe,
      required this.title,
      required this.coverImageUrl,
      super.key});

  final bool isMe;
  final String title;
  final coverImageUrl;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: Dimens.d300.responsive(),
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      floating: true,
      pinned: true,
      stretch: true,
      flexibleSpace: buildFlexibleSpace(context),
    );
  }

  Widget buildFlexibleSpace(BuildContext context) {
    return FlexibleSpaceBar(
      stretchModes: const [
        StretchMode.blurBackground,
        StretchMode.zoomBackground,
      ],
      collapseMode: CollapseMode.pin,
      background: buildFlexibleSpaceBackground(title, coverImageUrl, context),
    );
  }

  Widget buildFlexibleSpaceBackground(
      String title, String imageUrl, BuildContext context) {
    return Container(
      color: AppColors.current.primaryColor,
      child: Stack(
        children: [
          Positioned.fill(
              child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  AppColors.black30,
                  BlendMode.srcOver,
                ),
              ),
            ),
          )),
          AppBar(
            actions: [
              IconButton(icon: const Icon(Icons.share), onPressed: () {}),
              if (isMe)
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    navigator.showModalBottomSheet(
                      AppPopupInfo.communityActionsModalBottmSheet(
                        onAddMemberPressed: Func0(() async {}),
                        onEditCommunityPressed: Func0(() async {}),
                        onDeleteCommunityPressed: Func0(() async {}),
                        onMembersPressed: Func0(() async {}),
                      ),
                      useRootNavigator: true,
                      enableDrag: true,
                    );
                  },
                ),
            ],
            backgroundColor: Colors.transparent,
            leading: IconButton(
                icon: const Icon(Icons.arrow_back), onPressed: () {}),
            title: Text(title),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: buildBottomContainer(),
          ),
        ],
      ),
    );
  }

  Widget buildBottomContainer() {
    return Container(
      height: Dimens.d24.responsive(),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Dimens.d40.responsive()),
        ),
      ),
    );
  }
}
