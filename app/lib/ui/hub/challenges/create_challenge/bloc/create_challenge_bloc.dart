import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../app.dart';
import 'create_challenge.dart';

@Injectable()
class CreateChallengeBloc
    extends BaseBloc<CreateChallengeEvent, CreateChallengeState> {
  CreateChallengeBloc() : super(const CreateChallengeState()) {
    on<CreateChallengeScreenInitiated>(
      _onCreateChallengeScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onCreateChallengeScreenInitiated(
      CreateChallengeScreenInitiated event,
      Emitter<CreateChallengeState> emit) {}
}
