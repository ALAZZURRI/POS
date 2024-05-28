import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class QuizzesScreen extends StatefulWidget {
  const QuizzesScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizzesScreenState();
  }
}

class _QuizzesScreenState extends BasePageState<QuizzesScreen, QuizzesBloc> {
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
      body: const QuizzesBodyView(),
    );
  }
}
