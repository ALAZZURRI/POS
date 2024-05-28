import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'challenges_state.freezed.dart';

@freezed
class ChallengesState extends BaseBlocState with _$ChallengesState {
  const factory ChallengesState() = _ChallengesState;
}
