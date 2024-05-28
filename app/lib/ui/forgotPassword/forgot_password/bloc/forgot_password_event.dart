import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'forgot_password_event.freezed.dart';

abstract class ForgotPasswordEvent extends BaseBlocEvent {
  const ForgotPasswordEvent();
}

@freezed
class EmailTextForgetPasswordFieldChanged extends ForgotPasswordEvent
    with _$EmailTextForgetPasswordFieldChanged {
  const factory EmailTextForgetPasswordFieldChanged({
    required String email,
  }) = _EmailTextForgetPasswordFieldChanged;
}

@freezed
class ForgotPasswordButtonPressed extends ForgotPasswordEvent
    with _$ForgotPasswordButtonPressed {
  const factory ForgotPasswordButtonPressed() = _ForgotPasswordButtonPressed;
}
