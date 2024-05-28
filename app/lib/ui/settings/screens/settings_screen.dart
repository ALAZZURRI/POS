import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/common_app_bar.dart';

@RoutePage()
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SettingsScreenState();
  }
}

class _SettingsScreenState extends BasePageState<SettingsScreen, SettingsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        text: S.current.settings_label,
      ),
      body: SettingsBodyView(
        onLogoutPressed: () {
          bloc.add(const LogoutButtonPressed());
        },
      ),
    );
  }
}
