import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'challenge_details_state.freezed.dart';

@freezed
class ChallengeDetailsState extends BaseBlocState with _$ChallengeDetailsState {
  const factory ChallengeDetailsState() = _ChallengeDetailsState;
}
