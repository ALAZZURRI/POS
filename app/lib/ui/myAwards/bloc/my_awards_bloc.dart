import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'my_awards.dart';

@Injectable()
class MyAwardsBloc
    extends BaseBloc<MyAwardsEvent, MyAwardsState> {
  MyAwardsBloc() : super(const MyAwardsState()) {
    on<MyAwardsScreenInitiated>(
      _onMyAwardsScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onMyAwardsScreenInitiated(
      MyAwardsScreenInitiated event, Emitter<MyAwardsState> emit) {}
}
