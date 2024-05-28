import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../../base/usecase/io/base_output.dart';

part 'send_otp_use_case.freezed.dart';

@Injectable()
class SendOtpUseCase extends BaseFutureUseCase<SendOtpInput, SendOtpOutput> {
  const SendOtpUseCase(this._repository);

  final AuthRepository _repository;

  @protected
  @override
  Future<SendOtpOutput> buildUseCase(SendOtpInput input) async {
    if (!ValidationUtils.isValidEmail(input.email)) {
      throw const ValidationException(ValidationExceptionKind.invalidEmail);
    }
    await _repository.sendOTP(email: input.email);

    return const SendOtpOutput();
  }
}

@freezed
class SendOtpInput extends BaseInput with _$SendOtpInput {
  const factory SendOtpInput({required String email}) = _SendOtpInput;
}

@freezed
class SendOtpOutput extends BaseOutput with _$SendOtpOutput {
  const SendOtpOutput._();

  const factory SendOtpOutput() = _SendOtpOutput;
}
