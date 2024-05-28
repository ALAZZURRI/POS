import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../../../common_view/container_background_gradient.dart';
import '../../widgets/profile_body_view.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({required this.userId, super.key});

  final String userId;

  @override
  State<StatefulWidget> createState() {
    return _ProfileScreenState();
  }
}

class _ProfileScreenState extends BasePageState<ProfileScreen, ProfileBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(ProfilePageInitiated(id: widget.userId));
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.current.primaryColor,
        leadingIcon: LeadingIcon.none,
      ),
      body: const ContainerBackgroundGradient(
        child: ProfileBodyView(),
      ),
    );
    ;
  }
}
