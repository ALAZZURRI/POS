import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

@RoutePage()
class MyAwardsScreen extends StatefulWidget {
  const MyAwardsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyAwardsScreenState();
  }
}

class _MyAwardsScreenState extends BasePageState<MyAwardsScreen, MyAwardsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(icon: const Icon(Icons.delete), onPressed: () {}),
          ],
          backgroundColor: Colors.transparent,
          title: Text(
            S.current.my_recognitions_label,
          ),
        ),
        body: const MyAwardsBodyView(),
      ),
    );
  }
}
