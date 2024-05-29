import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'change_password_event.freezed.dart';

abstract class ChangePasswordEvent extends BaseBlocEvent {
  const ChangePasswordEvent();
}

@freezed
class CurrentPasswordTextFieldChangedChangePasswordEvent extends ChangePasswordEvent with _$CurrentPasswordTextFieldChangedChangePasswordEvent {
  const factory CurrentPasswordTextFieldChangedChangePasswordEvent({
    required String currentPassword,
  }) = _CurrentPasswordTextFieldChangedChangePasswordEvent;
}

@freezed
class PasswordTextFieldChangedChangePasswordEvent extends ChangePasswordEvent
    with _$PasswordTextFieldChangedChangePasswordEvent {
  const factory PasswordTextFieldChangedChangePasswordEvent({
    required String password,
  }) = _PasswordTextFieldChangedChangePasswordEvent;
}

@freezed
class ConfirmPasswordTextFieldChangedChangePasswordEvent extends ChangePasswordEvent
    with _$ConfirmPasswordTextFieldChangedChangePasswordEvent {
  const factory ConfirmPasswordTextFieldChangedChangePasswordEvent({
    required String confirmPassword,
  }) = _ConfirmPasswordTextFieldChangedChangePasswordEvent;
}


@freezed
class ChnagePasswordButtonPressed extends ChangePasswordEvent with _$ChnagePasswordButtonPressed {
  const factory ChnagePasswordButtonPressed() = _ChnagePasswordButtonPressed;
}
