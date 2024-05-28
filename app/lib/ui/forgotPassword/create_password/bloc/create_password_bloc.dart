import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class CreatePasswordBloc
    extends BaseBloc<CreatePasswordEvent, CreatePasswordState> {
  CreatePasswordBloc(this._forgetPasswordUseCase)
      : super(const CreatePasswordState()) {
    on<PasswordTextFieldCreatPasswordChanged>(
      _onPasswordTextFieldChanged,
      transformer: distinct(),
    );

    on<ConfirmPasswordTextFieldChanged>(
      _onConfirmPasswordTextFieldChanged,
      transformer: distinct(),
    );

    on<CreatePasswordButtonPressed>(
      _onCreatePasswordButtonPressed,
      transformer: log(),
    );
  }

  final ForgetPasswordUseCase _forgetPasswordUseCase;

  void _onPasswordTextFieldChanged(PasswordTextFieldCreatPasswordChanged event,
      Emitter<CreatePasswordState> emit) {
    emit(state.copyWith(
      password: event.password,
      onPageError: '',
    ));
  }

  void _onConfirmPasswordTextFieldChanged(ConfirmPasswordTextFieldChanged event,
      Emitter<CreatePasswordState> emit) {
    emit(state.copyWith(
      password: event.password,
      onPageError: '',
    ));
  }

  FutureOr<void> _onCreatePasswordButtonPressed(
      CreatePasswordButtonPressed event, Emitter<CreatePasswordState> emit) {
    return runBlocCatching(
      action: () async {
        await _forgetPasswordUseCase.execute(
            ForgetPasswordInput(email: event.email, password: state.password));
        await navigator.popAndPush(const AppRouteInfo.login());
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
