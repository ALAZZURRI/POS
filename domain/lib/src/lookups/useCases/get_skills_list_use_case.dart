import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_skills_list_use_case.freezed.dart';

@Injectable()
class GetSkillsListUseCase
    extends BaseFutureUseCase<GetSkillsListInput, GetSkillsListOutput> {
  const GetSkillsListUseCase(this._repository);

  final LookupsRepository _repository;

  @protected
  @override
  Future<GetSkillsListOutput> buildUseCase(GetSkillsListInput input) async {
    final skills = await _repository.getSkillsList();

    return GetSkillsListOutput(skills);
  }
}

@freezed
class GetSkillsListInput extends BaseInput with _$GetSkillsListInput {
  const factory GetSkillsListInput() = _GetSkillsListInput;
}

@freezed
class GetSkillsListOutput extends BaseOutput with _$GetSkillsListOutput {
  const GetSkillsListOutput._();

  const factory GetSkillsListOutput( List<SkillEntity> skills) = _GetSkillsListOutput;
}
