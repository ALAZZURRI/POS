import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'manage_user_interests_use_case.freezed.dart';

@Injectable()
class ManageUserInterestsUseCase
    extends BaseFutureUseCase<ManageUserInterestsInput, ManageUserInterestsOutput> {
  const ManageUserInterestsUseCase(this._repository);

  final ProfileRepository _repository;

  @protected
  @override
  Future<ManageUserInterestsOutput> buildUseCase(
      ManageUserInterestsInput input) async {
    await _repository.manageUserInterest(interestsIds: input.interestsIds);

    return const ManageUserInterestsOutput();
  }
}

@freezed
class ManageUserInterestsInput extends BaseInput with _$ManageUserInterestsInput {
  const factory ManageUserInterestsInput({
    required List<String> interestsIds,
  }) = _ManageUserInterestsInput;
}

@freezed
class ManageUserInterestsOutput extends BaseOutput with _$ManageUserInterestsOutput {
  const ManageUserInterestsOutput._();

  const factory ManageUserInterestsOutput() = _ManageUserInterestsOutput;
}
