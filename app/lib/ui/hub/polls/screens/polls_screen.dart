import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class PollsScreen extends StatefulWidget {
  const PollsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PollsScreenState();
  }
}

class _PollsScreenState extends BasePageState<PollsScreen, PollsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: () {}),
        ],
        title: Text(
          S.current.notifications_label,
        ),
      ),
      body: const PollsBodyView(),
    );
  }
}
