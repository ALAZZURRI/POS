import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'settings_event.freezed.dart';

abstract class SettingsEvent extends BaseBlocEvent {
  const SettingsEvent();
}

@freezed
class SettingsPageInitiated extends SettingsEvent with _$SettingsPageInitiated {
  const factory SettingsPageInitiated() = _SettingsPageInitiated;
}

@freezed
class NotificationSwitchChanged extends SettingsEvent
    with _$NotificationSwitchChanged {
  const factory NotificationSwitchChanged({
    required bool isEnabled,
  }) = _NotificationSwitchChanged;
}

@freezed
class LogoutButtonPressed extends SettingsEvent with _$LogoutButtonPressed {
  const factory LogoutButtonPressed() = _LogoutButtonPressed;
}
