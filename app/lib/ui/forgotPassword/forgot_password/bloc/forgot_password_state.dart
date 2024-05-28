import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'forgot_password_state.freezed.dart';

@freezed
class ForgotPasswordState extends BaseBlocState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    @Default('') String email,
    @Default('') String onPageError,
    @Default(false) bool showLoading,
  }) = _ForgotPasswordState;
}
