import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'challenges_event.freezed.dart';

abstract class ChallengesEvent extends BaseBlocEvent {
  const ChallengesEvent();
}

@freezed
class ChallengesScreenInitiated extends ChallengesEvent
    with _$ChallengesScreenInitiated {
  const factory ChallengesScreenInitiated() = _ChallengesScreenInitiated;
}
