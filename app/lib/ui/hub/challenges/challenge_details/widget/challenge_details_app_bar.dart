import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../../app.dart';
import '../../../../../common_view/base_widget.dart';

class ChallengeDetailsAppBar extends BaseWidget {
  ChallengeDetailsAppBar(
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
      actions: [
        IconButton(icon: const Icon(Icons.share), onPressed: () {}),
        if (isMe)
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              navigator.showModalBottomSheet(
                AppPopupInfo.challengeActionsModalBottmSheet(
                  onEditChallengePressed: Func0(() async {}),
                  onDeleteChallengePressed: Func0(() async {}),
                ),
                useRootNavigator: true,
                enableDrag: true,
              );
            },
          ),
      ],
      title: Text(title),
      expandedHeight: Dimens.d300.responsive(),
      backgroundColor: AppColors.challengesColor,
      elevation: 0.0,
      floating: true,
      pinned: true,
      stretch: true,
      scrolledUnderElevation: 0.0,
      forceElevated: true,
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
          Positioned(
              bottom: Dimens.d32.responsive(),
              right: 16,
              child: Container(
                padding: EdgeInsets.all(Dimens.d8.responsive()),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
                  color: Colors.white.withOpacity(0.7),
                ),
                child: const Text(
                  '10 \n Days Left',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
              )),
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
