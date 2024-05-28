import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../lookups/models/remote_skill_model.dart';

@Injectable()
class SkillDataMapper extends BaseDataMapper<RemoteSkillModel, SkillEntity> {
  SkillDataMapper();

  @override
  SkillEntity mapToEntity(RemoteSkillModel? data) {
    return SkillEntity(
      id: data?.id ?? SkillEntity.defaultId,
      userId: data?.userId ?? SkillEntity.defaultUserId,
      skillId: data?.skillId ?? SkillEntity.defaultSkillId,
      skillName: data?.skillName ?? SkillEntity.defaultSkillName,
    );
  }
}
