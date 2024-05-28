import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../../base/usecase/io/base_output.dart';

part 'verify_token_use_case.freezed.dart';

@Injectable()
class VerifyTokenUseCase
    extends BaseFutureUseCase<VerifyTokenInput, VerifyTokenOutput> {
  const VerifyTokenUseCase(this._repository);

  final AuthRepository _repository;

  @protected
  @override
  Future<VerifyTokenOutput> buildUseCase(VerifyTokenInput input) async {
    if (!ValidationUtils.isValidEmail(input.email)) {
      throw const ValidationException(ValidationExceptionKind.invalidEmail);
    }
    if (!ValidationUtils.isEmptyEmail(input.token)) {
      throw const ValidationException(ValidationExceptionKind.emptyEmail);
    }
    await _repository.verifyToken(email: input.email, token: input.token);

    return const VerifyTokenOutput();
  }
}

@freezed
class VerifyTokenInput extends BaseInput with _$VerifyTokenInput {
  const factory VerifyTokenInput(
      {required String email, required String token}) = _VerifyTokenInput;
}

@freezed
class VerifyTokenOutput extends BaseOutput with _$VerifyTokenOutput {
  const VerifyTokenOutput._();

  const factory VerifyTokenOutput() = _VerifyTokenOutput;
}
