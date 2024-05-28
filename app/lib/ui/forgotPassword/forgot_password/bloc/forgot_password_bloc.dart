import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class ForgotPasswordBloc
    extends BaseBloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc(this._sendOtpUseCase)
      : super(const ForgotPasswordState()) {
    on<EmailTextForgetPasswordFieldChanged>(
      _onEmailTextFieldChanged,
      transformer: distinct(),
    );

    on<ForgotPasswordButtonPressed>(
      _onForgotPasswordButtonPressed,
      transformer: log(),
    );
  }

  final SendOtpUseCase _sendOtpUseCase;

  void _onEmailTextFieldChanged(EmailTextForgetPasswordFieldChanged event,
      Emitter<ForgotPasswordState> emit) {
    emit(state.copyWith(
      email: event.email,
    ));
  }

  FutureOr<void> _onForgotPasswordButtonPressed(
      ForgotPasswordButtonPressed event, Emitter<ForgotPasswordState> emit) {
    return runBlocCatching(
      action: () async {
        await _sendOtpUseCase.execute(SendOtpInput(email: state.email));
        await navigator.popAndPush(AppRouteInfo.verifyAccount(state.email));
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
