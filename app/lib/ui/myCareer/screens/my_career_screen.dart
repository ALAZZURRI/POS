import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../widgets/my_career_body_view.dart';

@RoutePage()
class MyCareerScreen extends StatefulWidget {
  const MyCareerScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyCareerScreenState();
  }
}

class _MyCareerScreenState extends BasePageState<MyCareerScreen, MyCareerBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
        ],
        title: Text(
          S.current.my_career_label,
        ),
      ),
      body: const MyCareerBodyView(),
    );
  }
}
