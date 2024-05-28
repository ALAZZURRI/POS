import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'create_password_event.freezed.dart';

abstract class CreatePasswordEvent extends BaseBlocEvent {
  const CreatePasswordEvent();
}

@freezed
class PasswordTextFieldCreatPasswordChanged extends CreatePasswordEvent
    with _$PasswordTextFieldCreatPasswordChanged {
  const factory PasswordTextFieldCreatPasswordChanged({
    required String password,
  }) = _PasswordTextFieldCreatPasswordChanged;
}

@freezed
class ConfirmPasswordTextFieldChanged extends CreatePasswordEvent
    with _$ConfirmPasswordTextFieldChanged {
  const factory ConfirmPasswordTextFieldChanged({
    required String password,
  }) = _ConfirmPasswordTextFieldChanged;
}

@freezed
class CreatePasswordButtonPressed extends CreatePasswordEvent
    with _$CreatePasswordButtonPressed {
  const factory CreatePasswordButtonPressed({required String email}) =
      _CreatePasswordButtonPressed;
}
