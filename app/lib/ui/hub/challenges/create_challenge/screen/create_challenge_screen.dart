import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../widget/create_challenges_body_view.dart';

@RoutePage()
class CreateChallengeScreen extends StatefulWidget {
  const CreateChallengeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreateChallengeScreenState();
  }
}

class _CreateChallengeScreenState
    extends BasePageState<CreateChallengeScreen, CreateChallengeBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return const Scaffold(body: CreateChallengeBodyView());
  }
}
