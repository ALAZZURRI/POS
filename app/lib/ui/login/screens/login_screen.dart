import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends BasePageState<LoginScreen, LoginBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      body: LoginBodyView(),
    );
  }
}
