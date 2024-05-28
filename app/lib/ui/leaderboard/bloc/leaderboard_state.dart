import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'leaderboard_state.freezed.dart';

@freezed
class LeaderboardState extends BaseBlocState with _$LeaderboardState {
  const factory LeaderboardState() = _LeaderboardState;
}
