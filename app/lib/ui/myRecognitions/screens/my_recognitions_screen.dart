import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/common_scaffold.dart';

@RoutePage()
class MyRecognitionsScreen extends StatelessWidget {
  const MyRecognitionsScreen({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        appBar: AppBar(
          title: Text(S.current.my_recognitions_label),
        ),
        body: SafeArea(
          child: MyRecognitionsBodyView(userId: userId),
        ));
  }
}
