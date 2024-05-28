import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class VerifyOtpScreen extends StatefulWidget {
  final String email;
  const VerifyOtpScreen({required this.email, super.key});

  @override
  State<StatefulWidget> createState() {
    return _VerifyOtpScreenState();
  }
}

class _VerifyOtpScreenState
    extends BasePageState<VerifyOtpScreen, VerifyOtpBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: null,
      ),
      body: VerifyOtpBodyView(
        email: widget.email,
      ),
    );
  }
}
