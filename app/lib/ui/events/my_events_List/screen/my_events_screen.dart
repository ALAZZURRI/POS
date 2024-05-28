import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class MyEventsScreen extends StatelessWidget {
  const MyEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CommonScaffold(
        body: SafeArea(
      child: EventsBodyView(),
    ));
  }
}
