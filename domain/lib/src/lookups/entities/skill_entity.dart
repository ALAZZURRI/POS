import 'package:freezed_annotation/freezed_annotation.dart';

part 'skill_entity.freezed.dart';

@freezed
class SkillEntity with _$SkillEntity {
  const factory SkillEntity({
    @Default(SkillEntity.defaultId) String id,
    @Default(SkillEntity.defaultUserId) String userId,
    @Default(SkillEntity.defaultSkillId) String skillId,
    @Default(SkillEntity.defaultSkillName) String skillName,

  }) = _SkillEntity;

  static const defaultId = '';
  static const defaultUserId = '';
  static const defaultSkillId = '';
  static const defaultSkillName = '';

}

