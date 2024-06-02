import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../utils/app_extension.dart';
import '../../../utils/app_style.dart';

class HomeSliverAppBar extends BaseWidget {
  HomeSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: Dimens.d332.responsive(),
      backgroundColor: Colors.white,
      elevation: 0.0,
      floating: true,
      pinned: true,
      stretch: true,
      automaticallyImplyLeading: false,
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
    return Container(
      color: context.currentTheme.colorScheme.primary,
      child: Stack(
        children: [
          homeAppBar(context, appNavigator),
          _buildHeader(context),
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

  Widget _buildHeader(BuildContext context) {
    return Positioned(
      top: 100,
      left: 0,
      right: 0,
      bottom: 32,
      child: Column(
        children: [
          buildHeaderText(context),
          Padding(
            padding: EdgeInsets.all(Dimens.d16.responsive()),
            child: const HomeSearchBarView(),
          ),
        ],
      ),
    );
  }

  Widget buildHeaderText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimens.d8.responsive()),
      child: Text.rich(
        TextSpan(
          text: S.current.appName,
          style: headTitleStyle.copyWith(color: const Color(0xFFE4897B)),
          children: [
            TextSpan(
              text: S.current.slogin,
              style: headTitleStyle.copyWith(color: Colors.white),
            ),
            TextSpan(
              text: S.current.here,
              style: headTitleStyle.copyWith(color: const Color(0xFFE4897B)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomContainer() {
    return Container(
      height: 24,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(40),
        ),
      ),
    );
  }
}
