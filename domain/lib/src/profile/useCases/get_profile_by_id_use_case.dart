import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_profile_by_id_use_case.freezed.dart';

@Injectable()
class GetProfileUseCase
    extends BaseFutureUseCase<GetProfileInput, GetProfileOutput> {
  const GetProfileUseCase(this._repository);

  final ProfileRepository _repository;

  @protected
  @override
  Future<GetProfileOutput> buildUseCase(GetProfileInput input) async {
    final profile = await _repository.getProfileById(
        id: input.id, isMyProfile: input.isMyProfile);

    return GetProfileOutput(profile);
  }
}

@freezed
class GetProfileInput extends BaseInput with _$GetProfileInput {
  const factory GetProfileInput(
      {required bool isMyProfile, required String id}) = _GetProfileInput;
}

@freezed
class GetProfileOutput extends BaseOutput with _$GetProfileOutput {
  const GetProfileOutput._();

  const factory GetProfileOutput(ProfileEntity? profile) = _GetProfileOutput;
}
