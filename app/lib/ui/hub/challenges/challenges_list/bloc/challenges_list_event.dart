import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'challenges_list_event.freezed.dart';

abstract class ChallengesListEvent extends BaseBlocEvent {
  const ChallengesListEvent();
}

@freezed
class ChallengesListScreenInitiated extends ChallengesListEvent
    with _$ChallengesListScreenInitiated {
  const factory ChallengesListScreenInitiated() = _ChallengesListScreenInitiated;
}
