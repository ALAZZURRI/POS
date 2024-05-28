import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'my_challenges_state.freezed.dart';

@freezed
class MyChallengesState extends BaseBlocState with _$MyChallengesState {
  const factory MyChallengesState() = _MyChallengesState;
}
