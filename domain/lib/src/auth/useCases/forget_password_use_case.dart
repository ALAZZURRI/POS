import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../../base/usecase/io/base_output.dart';

part 'forget_password_use_case.freezed.dart';

@Injectable()
class ForgetPasswordUseCase
    extends BaseFutureUseCase<ForgetPasswordInput, ForgetPasswordOutput> {
  const ForgetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  @protected
  @override
  Future<ForgetPasswordOutput> buildUseCase(ForgetPasswordInput input) async {
    if (!ValidationUtils.isValidEmail(input.email)) {
      throw const ValidationException(ValidationExceptionKind.invalidEmail);
    }

    if (!ValidationUtils.isValidPassword(input.password)) {
      throw const ValidationException(ValidationExceptionKind.invalidPassword);
    }

    await _repository.forgetPassword(email: input.email, password: input.password);

    return const ForgetPasswordOutput();
  }
}

@freezed
class ForgetPasswordInput extends BaseInput with _$ForgetPasswordInput {
  const factory ForgetPasswordInput({
    required String email,
    required String password,
  }) = _ForgetPasswordInput;
}

@freezed
class ForgetPasswordOutput extends BaseOutput with _$ForgetPasswordOutput {
  const ForgetPasswordOutput._();

  const factory ForgetPasswordOutput() = _ForgetPasswordOutput;
}
