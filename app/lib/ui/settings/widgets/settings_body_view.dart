import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:settings_ui/settings_ui.dart';

import '../../../app.dart';
import '../../../common_view/base_widget.dart';

class SettingsBodyView extends BaseWidget {
  final Function() onLogoutPressed;

  SettingsBodyView({required this.onLogoutPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: SettingsList(
            lightTheme: SettingsThemeData(
                settingsListBackground: AppColors.colorScheme.background),
            sections: [
              SettingsSection(
                title: Text(
                  S.current.account_settings_label,
                  style: TextStyle(color: AppColors.colorScheme.primary),
                ),
                tiles: <SettingsTile>[
                  SettingsTile.navigation(
                    onPressed: (context) {
                      navigator.push(const AppRouteInfo.changePassword());
                    },
                    leading: const Icon(Icons.password),
                    title: Text(S.current.change_password_label),
                    trailing: Icon(
                      Icons.navigate_next_sharp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  SettingsTile.switchTile(
                    onToggle: (value) {},
                    initialValue: true,
                    leading: const Icon(Icons.notifications),
                    title: Text(S.current.push_notification_label),
                  ),
                ],
              ),
              SettingsSection(
                title: Text(
                  S.current.more_settings_label,
                  style: TextStyle(color: AppColors.colorScheme.primary),
                ),
                tiles: <SettingsTile>[
                  SettingsTile.navigation(
                    title: Text(S.current.about),
                    trailing: Icon(
                      Icons.navigate_next_sharp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  SettingsTile.navigation(
                    title: Text(S.current.privacy_policy_label),
                    trailing: Icon(
                      Icons.navigate_next_sharp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  SettingsTile.navigation(
                    title: Text(S.current.terms_and_conditions),
                    trailing: Icon(
                      Icons.navigate_next_sharp,
                      color: Colors.grey.shade500,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(Dimens.d24.responsive()),
          child: FilledButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(40),
            ),
            onPressed: onLogoutPressed,
            child: Text(S.current.logout_label),
          ),
        ),
        const SizedBox(
          height: 32,
        )
      ],
    );
  }
}
