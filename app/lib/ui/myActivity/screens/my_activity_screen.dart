import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

@RoutePage()
class MyActivityScreen extends StatefulWidget {
  const MyActivityScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyActivityScreenState();
  }
}

class _MyActivityScreenState
    extends BasePageState<MyActivityScreen, MyActivityBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.current.my_activity),
      ),
      body: const MyActivityBodyView(),
    );
  }
}
