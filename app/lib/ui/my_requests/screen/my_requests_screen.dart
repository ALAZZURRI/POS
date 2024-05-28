import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../widgets/my_requests_body_view.dart';

@RoutePage()
class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.current.edit_my_requests_label),
      ),
      body: const MyRequestsBodyView(),
    );
  }
}
