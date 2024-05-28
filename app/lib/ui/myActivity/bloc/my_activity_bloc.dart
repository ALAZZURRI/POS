import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';

@Injectable()
class MyActivityBloc extends BaseBloc<MyActivityEvent, MyActivityState> {
  MyActivityBloc() : super(const MyActivityState()) {
    on<MyActivityScreenInitiated>(
      _onMyActivityScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onMyActivityScreenInitiated(
      MyActivityScreenInitiated event, Emitter<MyActivityState> emit) {}
}
