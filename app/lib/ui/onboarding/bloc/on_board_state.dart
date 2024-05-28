// part 'on_board_state.freezed.dart';

// @freezed
// class OnboardState extends BaseBlocState with _$OnboardState {
//   const factory OnboardState() = _OnboardState;
// }

// @freezed
// class LoginState extends BaseBlocState with _$LoginState {
//   const factory LoginState({
//     @Default('') String currentIndex
//   }) = _LoginState;
// }

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'on_board_state.freezed.dart';

@freezed
class OnboardState extends BaseBlocState with _$OnboardState {
  const factory OnboardState({
    @Default(false) bool isCompleted,
  }) = _OnboardState;
}
