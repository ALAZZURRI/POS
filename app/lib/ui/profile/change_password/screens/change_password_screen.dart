import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ChangePasswordScreenState();
  }
}

class _ChangePasswordScreenState
    extends BasePageState<ChangePasswordScreen, ChangePasswordBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
        body: const ChangePasswordBodyView(),
        appBar: AppBar(
          title: Text(
            S.current.change_password_label,
          ),
        ));
  }
}
