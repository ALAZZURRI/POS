import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'create_challenge_event.freezed.dart';

abstract class CreateChallengeEvent extends BaseBlocEvent {
  const CreateChallengeEvent();
}

@freezed
class CreateChallengeScreenInitiated extends CreateChallengeEvent
    with _$CreateChallengeScreenInitiated {
  const factory CreateChallengeScreenInitiated() =
      _CreateChallengeScreenInitiated;
}
