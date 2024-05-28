import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../bloc/notifications.dart';

@RoutePage()
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _NotificationsScreenState();
  }
}

class _NotificationsScreenState
    extends BasePageState<NotificationsScreen, NotificationsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: () {}),
        ],
        title: Text(
          S.current.notifications_label,
        ),
      ),
      body: const NotificationsBodyView(),
    );
  }
}
