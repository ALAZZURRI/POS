import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'my_career.dart';

@Injectable()
class MyCareerBloc
    extends BaseBloc<MyCareerEvent, MyCareerState> {
  MyCareerBloc() : super(const MyCareerState()) {
    on<MyCareerScreenInitiated>(
      _onMyCareerScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onMyCareerScreenInitiated(
      MyCareerScreenInitiated event, Emitter<MyCareerState> emit) {}
}
