import 'dart:math';

import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../../../../common_view/base_widget.dart';
import '../../../../../common_view/custom_spacer.dart';
import 'category_item.dart';
import 'challenge_item.dart';
import 'challenges_app_bar.dart';

class ChallengesBodyView extends BaseWidget {
  ChallengesBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: <Widget>[
          ChallengesAppBar(
            title: S.current.challenges_title_label,
            myChallengesPressed: () {
              navigator.push(const AppRouteInfo.myChallenges());
            },
            myParticipationsPressed: () {},
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(Dimens.d8.responsive()),
              child: _buildChallengesCategories(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(Dimens.d8.responsive()),
              child: Text(
                S.current.available_challenges_label,
                style: AppTextStyles.s18w700Primary(),
              ),
            ),
          ),
          SliverList(
            delegate: _buildSliverChildBuilderDelegate(),
          )
        ],
      ),
    );
  }

  Widget _buildChallengesCategories() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.current.explore_categories_label,
          style: AppTextStyles.s18w700Primary(),
        ),
        CustomSpace(
            type: SpaceType.verticalSpace, spaceValue: Dimens.d8.responsive()),
        SizedBox(
          height: Dimens.d128.responsive(),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: generateCategoryItems(),
          ),
        ),
      ],
    );
  }

  SliverChildBuilderDelegate _buildSliverChildBuilderDelegate() {
    return SliverChildBuilderDelegate(
      (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.all(Dimens.d4.responsive()),
          child: ChallengeItem(
            title: 'Responsive Mobile Layout',
            subtitle: 'Code · 7 days left',
            isJoined: true,
            iconColor: Colors.blue,
            onTapCallback: () {
              navigator.push(const AppRouteInfo.challengeDetails());
            },
          ),
        );
      },
      childCount: 10,
    );
  }

  List<CategoryItem> generateCategoryItems() {
    final List<Color> randomColors = List.generate(
      8,
      (index) =>
          Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0),
    );

    final List<String> randomIcons = List.generate(
      8,
      (index) {
        final List<String> icons = [
          'Icons.ac_unit',
          'Icons.access_alarm',
          'Icons.access_time',
          'Icons.accessibility',
          'Icons.account_balance',
          'Icons.account_circle',
          'Icons.adb',
          'Icons.add_alarm',
        ];
        return icons[index % icons.length];
      },
    );

    return List.generate(8, (index) {
      return CategoryItem(
        title: 'Title $index',
        subtitle: 'Subtitle $index',
        icon: randomIcons[index],
        cardColor: randomColors[index],
        onTapCallback: () {
          navigator.push(const AppRouteInfo.challengesList());
        },
      );
    });
  }
}
