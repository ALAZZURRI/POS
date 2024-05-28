import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/custom_spacer.dart';
import '../../../utils/app_extension.dart';
import 'circle_with_text_widget.dart';
import 'leaderboard_user_list_item.dart';
import 'top3of_users.dart';

class LeaderboardBodyView extends BaseWidget {
  LeaderboardBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.white,
        child: CustomScrollView(
          slivers: <Widget>[
            LeadSliverAppBar(),
            SliverList(
              delegate: _buildSliverChildBuilderDelegate(),
            ),
          ],
        ),
      ),
    );
  }

  SliverChildBuilderDelegate _buildSliverChildBuilderDelegate() {
    return SliverChildBuilderDelegate((BuildContext context, int index) {
      return LeaderboardUserListItem(
        name: 'User $index',
        rank: '${index}',
        postions: 'Android Developer',
        imageUrl: 'https://i.pravatar.cc/150?img==$index',
        pts: '10 Pts',
        onAddPressed: () {},
      );
    }, childCount: 10);
  }
}

class LeadSliverAppBar extends BaseWidget {
  LeadSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: Dimens.d242.responsive(),
      backgroundColor: AppColors.white,
      elevation: 0.0,
      stretch: true,
      flexibleSpace: buildFlexibleSpace(context, navigator),
    );
  }

  Widget buildFlexibleSpace(BuildContext context, AppNavigator appNavigator) {
    return FlexibleSpaceBar(
      stretchModes: const [
        StretchMode.blurBackground,
        StretchMode.zoomBackground,
      ],
      collapseMode: CollapseMode.pin,
      background: buildFlexibleSpaceBackground(context, appNavigator),
    );
  }

  Widget buildFlexibleSpaceBackground(
      BuildContext context, AppNavigator appNavigator) {
    final List<Widget> topItemsList = [
      _buildTopItem('2', 'Marah Mohmmad', '500 PTS',
          'https://i.pravatar.cc/150?img=1', AppColors.silver, 32),
      CustomSpace(
          type: SpaceType.horizontal, spaceValue: Dimens.d16.responsive()),
      _buildTopItem('1', 'Marah Mohmmad', '8570 PTS',
          'https://i.pravatar.cc/150?img=3', AppColors.gold, 0),
      CustomSpace(
          type: SpaceType.horizontal, spaceValue: Dimens.d16.responsive()),
      _buildTopItem('3', 'Marah Mohmmad', '850 PTS',
          'https://i.pravatar.cc/150?img=7', AppColors.bronze, 32),
    ];
    return Container(
      color: context.currentTheme.colorScheme.primary,
      child: Stack(
        children: [
          Top3ofUsers(
            topItems: topItemsList,
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomContainer(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomContainer() {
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

Widget _buildTopItem(String rank, String name, String points, String imageUrl,
    Color color, double size) {
  return Expanded(
    child: Stack(
      children: [
        Column(
          children: [
            SizedBox(
              height: size,
            ),
            CircleWithTextWidget(
              label: rank,
              imageUrl: imageUrl,
              color: color,
            ),
            Text(
              name,
              textAlign: TextAlign.center,
              style: AppTextStyles.s14w400Secondary(),
            ),
            Text(
              points,
              style: AppTextStyles.s16w700Scrim().copyWith(color: color),
            ),
          ],
        ),
      ],
    ),
  );
}
