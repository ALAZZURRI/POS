import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';

@Injectable()
class ChallengesListBloc extends BaseBloc<ChallengesListEvent, ChallengesListState> {
  ChallengesListBloc() : super(const ChallengesListState()) {
    on<ChallengesListScreenInitiated>(
      _onChallengesListScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onChallengesListScreenInitiated(
      ChallengesListScreenInitiated event, Emitter<ChallengesListState> emit) {}
}
