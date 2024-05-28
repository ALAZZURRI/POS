import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../base/bloc/base_bloc_state.dart';

part 'challenges_list_state.freezed.dart';

@freezed
class ChallengesListState extends BaseBlocState with _$ChallengesListState {
  const factory ChallengesListState() = _ChallengesListState;
}
