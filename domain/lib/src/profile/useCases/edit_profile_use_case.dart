import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'edit_profile_use_case.freezed.dart';

@Injectable()
class EditProfileUseCase
    extends BaseFutureUseCase<EditProfileInput, EditProfileOutput> {
  const EditProfileUseCase(this._repository);

  final ProfileRepository _repository;

  @protected
  @override
  Future<EditProfileOutput> buildUseCase(EditProfileInput input) async {
    // if (!ValidationUtils.isValidPassword(input.password)) {
    //   throw const ValidationException(ValidationExceptionKind.invalidPassword);
    // }

    await _repository.editProfile(id: input.id, profileData: input.profileData);

    return const EditProfileOutput();
  }
}

@freezed
class EditProfileInput extends BaseInput with _$EditProfileInput {
  const factory EditProfileInput({
    required String id,
    required Object profileData,
  }) = _EditProfileInput;
}

@freezed
class EditProfileOutput extends BaseOutput with _$EditProfileOutput {
  const EditProfileOutput._();

  const factory EditProfileOutput() = _EditProfileOutput;
}
