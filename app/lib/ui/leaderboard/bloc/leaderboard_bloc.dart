import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'leaderboard.dart';

@Injectable()
class LeaderboardBloc
    extends BaseBloc<LeaderboardEvent, LeaderboardState> {
  LeaderboardBloc() : super(const LeaderboardState()) {
    on<LeaderboardScreenInitiated>(
      _onLeaderboardScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onLeaderboardScreenInitiated(
      LeaderboardScreenInitiated event, Emitter<LeaderboardState> emit) {}
}
