import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';

@Injectable()
class ChallengesBloc extends BaseBloc<ChallengesEvent, ChallengesState> {
  ChallengesBloc() : super(const ChallengesState()) {
    on<ChallengesScreenInitiated>(
      _onChallengesScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onChallengesScreenInitiated(
      ChallengesScreenInitiated event, Emitter<ChallengesState> emit) {}
}
