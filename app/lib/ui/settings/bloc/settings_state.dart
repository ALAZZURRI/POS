import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'settings_state.freezed.dart';

@freezed
class SettingsState extends BaseBlocState with _$SettingsState {
  factory SettingsState({
    @Default(NotificationPreferenceEntity())
    NotificationPreferenceEntity notificationPreferenceEntity,
    AppException? exception,
  }) = _SettingsState;
}
