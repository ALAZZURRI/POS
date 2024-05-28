import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_app_bar.dart';
import '../../../../common_view/common_scaffold.dart';
import '../../../../common_view/container_background_gradient.dart';

@RoutePage()
class MainProfileScreen extends StatefulWidget {
  const MainProfileScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MainProfileScreenState();
  }
}

class _MainProfileScreenState
    extends BasePageState<MainProfileScreen, MainProfileBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const MainProfilePageInitiated(id: ''));
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
        foregroundColor: AppColors.white,
        actions: [
          IconButton(
              icon: const Icon(
                Icons.star_outline,
              ),
              onPressed: () {}),
        ],
        backgroundColor: AppColors.current.primaryColor,
        text: S.current.my_profile_label,
        leadingIcon: LeadingIcon.none,
      ),
      body: ContainerBackgroundGradient(
        child: MainProfileBodyView(),
      ),
    );
  }
}
