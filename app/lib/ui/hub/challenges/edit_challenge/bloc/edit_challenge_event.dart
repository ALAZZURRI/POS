import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_event.dart';

part 'edit_challenge_event.freezed.dart';

abstract class EditChallengeEvent extends BaseBlocEvent {
  const EditChallengeEvent();
}

@freezed
class EditChallengeScreenInitiated extends EditChallengeEvent
    with _$EditChallengeScreenInitiated {
  const factory EditChallengeScreenInitiated() = _EditChallengeScreenInitiated;
}
