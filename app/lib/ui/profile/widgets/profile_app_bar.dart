import 'package:domain/src/profile/entities/profile_entity.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../app.dart';
import '../../../common_view/custom_spacer.dart';
import 'profile_image.dart';

class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({
    required this.profile,
    required this.isMyProfile,
    required this.title,
    super.key,
  });

  final bool isMyProfile;
  final String title;
  final ProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: Dimens.d300.responsive(),
      backgroundColor: AppColors.white,
      elevation: 0.0,
      floating: true,
      pinned: true,
      stretch: true,
      flexibleSpace: _buildFlexibleSpace(context),
    );
  }

  Widget _buildFlexibleSpace(BuildContext context) {
    return FlexibleSpaceBar(
      stretchModes: const [
        StretchMode.blurBackground,
        StretchMode.zoomBackground,
      ],
      collapseMode: CollapseMode.pin,
      background: _buildFlexibleSpaceBackground(context),
    );
  }

  Widget _buildFlexibleSpaceBackground(BuildContext context) {
    return Container(
      color: AppColors.current.primaryColor,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: Dimens.d16.responsive(),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ProfileImage(
                      isMe: isMyProfile,
                      imageUrl:
                          '${UrlConstants.imageBaseUrl}${profile.avatar}'),
                  Text(
                    '${profile.firstName} '
                    '${profile.lastName}',
                    style: AppTextStyles.s24w700Primary()
                        .copyWith(color: AppColors.orangeLite),
                  ),
                  CustomSpace(
                    type: SpaceType.vertical,
                    spaceValue: Dimens.d4.responsive(),
                  ),
                  Text(
                    profile.positionTitle,
                    style: AppTextStyles.s14w400Secondary(),
                  ),
                  CustomSpace(
                    type: SpaceType.vertical,
                    spaceValue: Dimens.d16.responsive(),
                  ),
                  _buildStatisticsRow(profile),
                ],
              ),
            ),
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

  Widget _buildStatisticsRow(ProfileEntity profile) {
    return Row(
      children: [
        _buildStatisticColumn(
            S.current.posts_label, profile.numberOfPosts.toString()),
        _buildVerticalDivider(),
        _buildStatisticColumn(
            S.current.Points, profile.numberOfPoints.toString()),
        _buildVerticalDivider(),
        _buildStatisticColumn(S.current.recognitions_label,
            profile.numberOfRecognitions.toString()),
      ],
    );
  }

  Widget _buildStatisticColumn(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: AppTextStyles.s14w400Secondary(),
          ),
          Text(
            value,
            style: AppTextStyles.s18w700Primary()
                .copyWith(color: AppColors.orangeLite),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: Dimens.d32.responsive(),
      width: Dimens.d1.responsive(),
      color: AppColors.white20,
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
