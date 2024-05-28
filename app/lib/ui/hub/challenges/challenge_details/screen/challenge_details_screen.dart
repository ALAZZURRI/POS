import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';

@RoutePage()
class ChallengeDetailsScreen extends StatefulWidget {
  const ChallengeDetailsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ChallengeDetailsScreenState();
  }
}

class _ChallengeDetailsScreenState
    extends BasePageState<ChallengeDetailsScreen, ChallengesBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return const Scaffold(
      body: ChallengeDetailsBodyView(),
    );
  }
}
