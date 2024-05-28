import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class VerifyOtpBloc extends BaseBloc<VerifyOtpEvent, VerifyOtpState> {
  VerifyOtpBloc(this._verifyTokenUseCase) : super(const VerifyOtpState()) {
    on<OtpTextChanged>(
      _onOtpTextChanged,
      transformer: distinct(),
    );

    on<VerifyOtpButtonPressed>(
      _onVerifyOtpButtonPressed,
      transformer: log(),
    );
  }

  final VerifyTokenUseCase _verifyTokenUseCase;

  void _onOtpTextChanged(OtpTextChanged event, Emitter<VerifyOtpState> emit) {
    emit(state.copyWith(
      otp: event.otp,
    ));
  }

  FutureOr<void> _onVerifyOtpButtonPressed(
      VerifyOtpButtonPressed event, Emitter<VerifyOtpState> emit) {
    return runBlocCatching(
      action: () async {
        await _verifyTokenUseCase
            .execute(VerifyTokenInput(email: event.email, token: state.otp));
        await navigator.popAndPush(AppRouteInfo.createPassword(event.email));
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(onPageError: exceptionMessageMapper.map(e)));
      },
    );
  }
}
