import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'change_password_state.freezed.dart';

@freezed
class ChangePasswordState extends BaseBlocState with _$ChangePasswordState {
  const factory ChangePasswordState({
    @Default('') String currentPassword,
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default(false) bool obscureText,
    @Default('') String onPageError,
    @Default(false) bool showLoginButtonLoading,
  }) = _ChangePasswordState;
}
