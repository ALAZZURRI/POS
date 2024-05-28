import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'create_password_state.freezed.dart';

@freezed
class CreatePasswordState extends BaseBlocState with _$CreatePasswordState {
  const factory CreatePasswordState({
    @Default('') String email,
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default('') String onPageError,
    @Default(false) bool showLoading,
  }) = _CreatePasswordState;
}
