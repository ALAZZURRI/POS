import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';

@Injectable()
class ChallengeDetailsBloc extends BaseBloc<ChallengeDetailsEvent, ChallengeDetailsState> {
  ChallengeDetailsBloc() : super(const ChallengeDetailsState()) {
    on<ChallengeDetailsScreenInitiated>(
      _onChallengeDetailsScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onChallengeDetailsScreenInitiated(
      ChallengeDetailsScreenInitiated event, Emitter<ChallengeDetailsState> emit) {}
}
