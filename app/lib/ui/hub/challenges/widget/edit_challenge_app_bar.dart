import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/base_widget.dart';

class EditChallengeAppBar extends BaseWidget {
  EditChallengeAppBar(
      {required this.title, required this.coverImageUrl, super.key});

  final String title;
  final coverImageUrl;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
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
