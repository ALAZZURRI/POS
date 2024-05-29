import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'change_password_use_case.freezed.dart';

@Injectable()
class ChangePasswordUseCase
    extends BaseFutureUseCase<ChangePasswordInput, ChangePasswordOutput> {
  const ChangePasswordUseCase(this._repository);

  final AuthRepository _repository;

  @protected
  @override
  Future<ChangePasswordOutput> buildUseCase(ChangePasswordInput input) async {
    if (!ValidationUtils.isEmpty(input.currentPassword)) {
      throw const ValidationException(ValidationExceptionKind.emptyPassword);
    }

    if (!ValidationUtils.isEmpty(input.newPassword)) {
      throw const ValidationException(ValidationExceptionKind.emptyPassword);
    }

    if (input.newPassword != input.confirmPassword) {
      throw const ValidationException(
          ValidationExceptionKind.passwordsAreNotMatch);
    }

    await _repository.changePassword(
        currentPassword: input.currentPassword, newPassword: input.newPassword);

    return const ChangePasswordOutput();
  }
}

@freezed
class ChangePasswordInput extends BaseInput with _$ChangePasswordInput {
  const factory ChangePasswordInput({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) = _ChangePasswordInput;
}

@freezed
class ChangePasswordOutput extends BaseOutput with _$ChangePasswordOutput {
  const ChangePasswordOutput._();

  const factory ChangePasswordOutput() = _ChangePasswordOutput;
}
