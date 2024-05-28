import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'verify_otp_state.freezed.dart';

@freezed
class VerifyOtpState extends BaseBlocState with _$VerifyOtpState {
  const factory VerifyOtpState({
    @Default('') String email,
    @Default('') String otp,
    @Default('') String onPageError,
    @Default(false) bool showLoading,
  }) = _VerifyOtpState;
}
