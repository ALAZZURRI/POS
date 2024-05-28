import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'quizzes_state.freezed.dart';

@freezed
class QuizzesState extends BaseBlocState with _$QuizzesState {
  const factory QuizzesState() = _QuizzesState;
}
