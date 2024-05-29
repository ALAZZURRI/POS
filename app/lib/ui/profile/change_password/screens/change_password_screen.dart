import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';
import '../../../../common_view/common_scaffold.dart';

@RoutePage()
class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
        body: const ChangePasswordBodyView(),
        appBar: AppBar(
          title: Text(
            S.current.change_password_label,
          ),
        ));
  }
}
