import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class QuizzesBloc extends BaseBloc<QuizzesEvent, QuizzesState> {
  QuizzesBloc() : super(const QuizzesState()) {
    on<QuizzesScreenInitiated>(
      _onQuizzesScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onQuizzesScreenInitiated(
      QuizzesScreenInitiated event, Emitter<QuizzesState> emit) {}
}
