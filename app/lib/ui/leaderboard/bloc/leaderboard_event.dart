import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'leaderboard_event.freezed.dart';


abstract class LeaderboardEvent extends BaseBlocEvent {
  const LeaderboardEvent();
}

@freezed
class LeaderboardScreenInitiated extends LeaderboardEvent with _$LeaderboardScreenInitiated {
  const factory LeaderboardScreenInitiated() = _LeaderboardScreenInitiated;
}
