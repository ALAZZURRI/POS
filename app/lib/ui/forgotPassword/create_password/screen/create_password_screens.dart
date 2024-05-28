import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../app.dart';

@RoutePage()
class CreatePasswordScreen extends StatefulWidget {
  final String email;
  const CreatePasswordScreen({required this.email, super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreatePasswordScreenState();
  }
}

class _CreatePasswordScreenState
    extends BasePageState<CreatePasswordScreen, CreatePasswordBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: null,
      ),
      body: CreatePasswordBodyView(
        email: widget.email,
      ),
    );
  }
}
