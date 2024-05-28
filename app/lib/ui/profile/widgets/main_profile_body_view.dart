import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';
import '../../../common_view/custom_divider.dart';
import 'profile_app_bar.dart';

class MainProfileBodyView extends BaseWidget {
  MainProfileBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainProfileBloc, MainProfileState>(
        buildWhen: (previous, current) =>
            previous.profile != current.profile ||
            previous.isShimmerLoading != current.isShimmerLoading,
        builder: (context, state) {
          return Container(
            color: AppColors.white,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: <Widget>[
                ProfileAppBar(
                  isMyProfile: true,
                  title: S.current.my_profile_label,
                  profile: state.profile,
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(Dimens.d8.responsive()),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildProfileItems(state.profile),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  Widget _buildProfileItems(ProfileEntity profile) {
    return Column(
      children: [
        _buildProfileItem(
          title: S.current.my_profile_label,
          icon: Icons.person,
          onPressed: () {
            navigator.push(AppRouteInfo.editProfile(profile));
          },
        ),
        _buildDivider(),
        _buildProfileItem(
          title: S.current.my_activity,
          icon: Icons.list,
          onPressed: () {
            navigator.push(const AppRouteInfo.myActivity());
          },
        ),
        _buildDivider(),
        _buildProfileItem(
          title: S.current.my_recognitions_label,
          icon: Icons.star,
          onPressed: () {
            navigator.push(AppRouteInfo.myRecognitions(profile.id));
          },
        ),
        _buildDivider(),
        _buildProfileItem(
          title: S.current.my_career_label,
          icon: Icons.work,
          onPressed: () {
            navigator.push(const AppRouteInfo.myCareer());
          },
        ),
        _buildDivider(),
        _buildProfileItem(
          title: S.current.edit_my_requests_label,
          icon: Icons.person_add,
          onPressed: () {
            navigator.push(const AppRouteInfo.myRequests());
          },
        ),
      ],
    );
  }

  Widget _buildProfileItem(
      {required String title,
      required IconData icon,
      required VoidCallback onPressed}) {
    return ItemProfile(
      title: title,
      icon: icon,
      onPressed: onPressed,
    );
  }

  Widget _buildDivider() {
    return CustomDivider(
      axis: DividerAxis.vertical,
    );
  }
}
