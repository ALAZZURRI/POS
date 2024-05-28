import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/common_app_bar.dart';
import '../../../common_view/container_background_gradient.dart';
import '../widgets/leaderboard_body_view.dart';

@RoutePage()
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _LeaderboardScreenState();
  }
}

class _LeaderboardScreenState
    extends BasePageState<LeaderboardScreen, LeaderboardBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        foregroundColor: AppColors.white,
        actions: [
          IconButton(
              icon: const Icon(
                Icons.filter_list,
              ),
              onPressed: () {}),
        ],
        backgroundColor: AppColors.current.primaryColor,
        text: S.current.leaderboard_label,
        leadingIcon: LeadingIcon.none,
      ),
      body: ContainerBackgroundGradient(
        child: LeaderboardBodyView(),
      ),
    );
  }
}
