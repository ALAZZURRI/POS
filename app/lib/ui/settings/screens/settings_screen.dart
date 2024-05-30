import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../common_view/common_app_bar.dart';
import '../../../common_view/common_scaffold.dart';

@RoutePage()
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SettingsScreenState();
  }
}

class _SettingsScreenState
    extends BasePageState<SettingsScreen, SettingsBloc> {
  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
        appBar: CommonAppBar(
          leadingIcon: LeadingIcon.none,
          text: S.current.settings_label,
          titleType: AppBarTitle.text,
        ),
        body: const SafeArea(
          child: SettingsBodyView(),
        ));
  }
}
