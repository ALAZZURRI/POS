import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'create_challenge_state.freezed.dart';

@freezed
class CreateChallengeState extends BaseBlocState with _$CreateChallengeState {
  const factory CreateChallengeState() = _CreateChallengeState;
}
