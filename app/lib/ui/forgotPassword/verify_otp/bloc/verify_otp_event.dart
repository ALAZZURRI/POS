import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'verify_otp_event.freezed.dart';

abstract class VerifyOtpEvent extends BaseBlocEvent {
  const VerifyOtpEvent();
}

@freezed
class OtpTextChanged extends VerifyOtpEvent with _$OtpTextChanged {
  const factory OtpTextChanged({
    required String otp,
  }) = _OtpTextChanged;
}

@freezed
class VerifyOtpButtonPressed extends VerifyOtpEvent
    with _$VerifyOtpButtonPressed {
  const factory VerifyOtpButtonPressed({
    required String email,
  }) = _VerifyOtpButtonPressed;
}
