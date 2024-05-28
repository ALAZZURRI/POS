import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class PollsBloc extends BaseBloc<PollsEvent, PollsState> {
  PollsBloc() : super(const PollsState()) {
    on<PollsScreenInitiated>(
      _onPollsScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onPollsScreenInitiated(
      PollsScreenInitiated event, Emitter<PollsState> emit) {}
}
