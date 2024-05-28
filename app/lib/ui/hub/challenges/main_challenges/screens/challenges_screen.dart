import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';

@RoutePage()
class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ChallengesScreenState();
  }
}

class _ChallengesScreenState
    extends BasePageState<ChallengesScreen, ChallengesBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      body: ChallengesBodyView(),
      floatingActionButton: FloatingActionButton(
        isExtended: true,
        child: const Icon(Icons.add),
        onPressed: () {
          navigator.push(const AppRouteInfo.createChallenge());
        },
      ),
    );
  }
}
