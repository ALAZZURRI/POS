import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'polls_event.freezed.dart';

abstract class PollsEvent extends BaseBlocEvent {
  const PollsEvent();
}

@freezed
class PollsScreenInitiated extends PollsEvent with _$PollsScreenInitiated {
  const factory PollsScreenInitiated() = _PollsScreenInitiated;
}
