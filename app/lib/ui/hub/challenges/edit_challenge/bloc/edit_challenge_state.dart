import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'edit_challenge_state.freezed.dart';

@freezed
class EditChallengeState extends BaseBlocState with _$EditChallengeState {
  const factory EditChallengeState() = _EditChallengeState;
}
