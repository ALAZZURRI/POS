import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'manage_user_skills_use_case.freezed.dart';

@Injectable()
class ManageUserSkillsUseCase
    extends BaseFutureUseCase<ManageUserSkillsInput, ManageUserSkillsOutput> {
  const ManageUserSkillsUseCase(this._repository);

  final ProfileRepository _repository;

  @protected
  @override
  Future<ManageUserSkillsOutput> buildUseCase(
      ManageUserSkillsInput input) async {
    await _repository.manageUserSkills(skillsIds: input.skillsIds);

    return const ManageUserSkillsOutput();
  }
}

@freezed
class ManageUserSkillsInput extends BaseInput with _$ManageUserSkillsInput {
  const factory ManageUserSkillsInput({
    required List<String> skillsIds,
  }) = _ManageUserSkillsInput;
}

@freezed
class ManageUserSkillsOutput extends BaseOutput with _$ManageUserSkillsOutput {
  const ManageUserSkillsOutput._();

  const factory ManageUserSkillsOutput() = _ManageUserSkillsOutput;
}
