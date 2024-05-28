import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'quizzes_event.freezed.dart';

abstract class QuizzesEvent extends BaseBlocEvent {
  const QuizzesEvent();
}

@freezed
class QuizzesScreenInitiated extends QuizzesEvent
    with _$QuizzesScreenInitiated {
  const factory QuizzesScreenInitiated() = _QuizzesScreenInitiated;
}
