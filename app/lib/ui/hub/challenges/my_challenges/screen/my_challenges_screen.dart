import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../../../../common_view/common_app_bar.dart';

@RoutePage()
class MyChallengesScreen extends StatefulWidget {
  const MyChallengesScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyChallengesScreenState();
  }
}

class _MyChallengesScreenState
    extends BasePageState<MyChallengesScreen, MyChallengesBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        text: 'MyChallenges',
        titleType: AppBarTitle.text,
      ),
      body: MyChallengesBodyView(),
    );
  }
}
