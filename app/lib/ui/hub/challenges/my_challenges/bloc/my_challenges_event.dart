import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'my_challenges_event.freezed.dart';

abstract class MyChallengesEvent extends BaseBlocEvent {
  const MyChallengesEvent();
}

@freezed
class MyChallengesScreenInitiated extends MyChallengesEvent
    with _$MyChallengesScreenInitiated {
  const factory MyChallengesScreenInitiated() = _MyChallengesScreenInitiated;
}
