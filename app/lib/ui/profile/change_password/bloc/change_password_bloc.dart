import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';
import 'change_password.dart';

@Injectable()
class ChangePasswordBloc
    extends BaseBloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc() : super(const ChangePasswordState()) {
    on<ChangePasswordScreenInitiated>(
      _onChangePasswordScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onChangePasswordScreenInitiated(
      ChangePasswordScreenInitiated event, Emitter<ChangePasswordState> emit) {}
}
