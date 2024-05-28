import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../app.dart';

@Injectable()
class EditChallengeBloc
    extends BaseBloc<EditChallengeEvent, EditChallengeState> {
  EditChallengeBloc() : super(const EditChallengeState()) {
    on<EditChallengeScreenInitiated>(
      _onEditChallengeScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onEditChallengeScreenInitiated(
      EditChallengeScreenInitiated event, Emitter<EditChallengeState> emit) {}
}
