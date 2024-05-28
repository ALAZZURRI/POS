import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CommonScaffold(
        body: SafeArea(
      child: MyPostsListBodyView(
        userId: '19fe562c-ca7e-4fb5-b7c2-ddc3521e385f',
      ),
    ));
  }
}
