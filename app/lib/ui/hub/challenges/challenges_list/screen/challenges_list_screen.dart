import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../../../../common_view/common_app_bar.dart';

@RoutePage()
class ChallengesListScreen extends StatefulWidget {
  const ChallengesListScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ChallengesListScreenState();
  }
}

class _ChallengesListScreenState
    extends BasePageState<ChallengesListScreen, ChallengesListBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        text: S.current.challenges_title_label,
        titleType: AppBarTitle.text,
      ),
      body: ChallengesListBodyView(),
    );
  }
}
