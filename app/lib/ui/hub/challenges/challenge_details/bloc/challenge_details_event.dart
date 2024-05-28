import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'challenge_details_event.freezed.dart';

abstract class ChallengeDetailsEvent extends BaseBlocEvent {
  const ChallengeDetailsEvent();
}

@freezed
class ChallengeDetailsScreenInitiated extends ChallengeDetailsEvent
    with _$ChallengeDetailsScreenInitiated {
  const factory ChallengeDetailsScreenInitiated() = _ChallengeDetailsScreenInitiated;
}
