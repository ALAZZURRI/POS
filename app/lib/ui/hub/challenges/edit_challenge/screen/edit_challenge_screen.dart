import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../app.dart';
import '../../widget/edit_challenges_body_view.dart';

@RoutePage()
class EditChallengeScreen extends StatefulWidget {
  const EditChallengeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _EditChallengeScreenState();
  }
}

class _EditChallengeScreenState
    extends BasePageState<EditChallengeScreen, EditChallengeBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return const Scaffold(body: EditChallengeBodyView());
  }
}
