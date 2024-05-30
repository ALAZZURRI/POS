import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../utils/app_theme.dart';

Widget homeAppBar(BuildContext context, AppNavigator navigator) {
  return AppBar(
    backgroundColor: Colors.transparent,
    centerTitle: true,
    automaticallyImplyLeading: false,
    title: Image.asset(
      Assets.images.icHomeAppLogo.path,
      width: AppThemes.imageSize.medium,
      height: AppThemes.imageSize.medium,
    ),
    actions: [
      IconCircle(
        icon: Icons.settings,
        onTap: () {
          navigator.push(const AppRouteInfo.settings());
        },
      ),
      const SizedBox(width: 8.0),
      buildStackedNotificationIcon(context, navigator),
    ],
    leading: Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
          onTap: () {
            navigator.push(const AppRouteInfo.mainProfile());
          },
          child: _buildProfileImage()),
    ),
  );
}

Widget buildStackedNotificationIcon(
    BuildContext context, AppNavigator navigator) {
  return Padding(
    padding: const EdgeInsets.only(right: 8),
    child: SizedBox(
      width: AppThemes.imageSize.large,
      height: AppThemes.imageSize.large,
      child: Stack(
        children: [
          Stack(children: [
            IconCircle(
              icon: Icons.notifications,
              onTap: () {
                navigator.push(const AppRouteInfo.notifications());
              },
            ),
          ]),
          _buildDot(),
        ],
      ),
    ),
  );
}

Widget _buildDot() {
  return Positioned(
    right: 10,
    top: 10,
    child: Container(
      width: 10,
      height: 10,
      decoration: const ShapeDecoration(
        color: Color(0xFFE53935),
        shape: CircleBorder(),
      ),
    ),
  );
}

Widget _buildProfileImage() {
  return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.posts != current.posts ||
          previous.isShimmerLoading != current.isShimmerLoading,
      builder: (context, state) {
        return CustomNetworkImage(
          source: Source.Network,
          url: '${UrlConstants.imageBaseUrl}${state.userProfileImage}',
          width: 100,
          height: 100,
          shape: ImageShape.Circle,
        );
      });
}
