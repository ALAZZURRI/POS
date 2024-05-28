import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../app.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar({
    required this.title,
    required this.mode,
    this.coverImageUrl = '',
    this.backgroundColor = const Color(0xFFB41F4B),
    this.actions,
    super.key,
  });

  final String title;
  final String coverImageUrl;
  final Color backgroundColor;
  final List<Widget>? actions;
  final SliverAppBarMode mode;

  @override
  Widget build(BuildContext context) {
    return mode == SliverAppBarMode.color
        ? _buildSliverAppBarColored(context)
        : _buildSliverAppBarImage(context);
  }

  Widget _buildSliverAppBarColored(BuildContext context) {
    return SliverAppBar(
      title: Text(RouteData.of(context).title(context)),
      backgroundColor: AppColors.challengesColor,
      elevation: 0.0,
      scrolledUnderElevation: 0.0,
      pinned: false,
    );
  }

  Widget _buildSliverAppBarImage(BuildContext context) {
    return SliverAppBar(
      title: Text(title),
      actions: actions,
      expandedHeight: Dimens.d300.responsive(),
      backgroundColor: backgroundColor,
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
      background: buildFlexibleSpaceBackground(context),
    );
  }

  Widget buildFlexibleSpaceBackground(BuildContext context) {
    return Container(
      color: AppColors.current.primaryColor,
      child: Stack(
        children: [
          Positioned.fill(
              child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(coverImageUrl),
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

enum SliverAppBarMode { image, color }
