import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';

@Injectable()
class MyChallengesBloc extends BaseBloc<MyChallengesEvent, MyChallengesState> {
  MyChallengesBloc() : super(const MyChallengesState()) {
    on<MyChallengesScreenInitiated>(
      _onMyChallengesScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onMyChallengesScreenInitiated(
      MyChallengesScreenInitiated event, Emitter<MyChallengesState> emit) {}
}
