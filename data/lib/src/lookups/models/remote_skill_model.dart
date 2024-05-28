import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_skill_model.freezed.dart';
part 'remote_skill_model.g.dart';

@freezed
class RemoteSkillModel with _$RemoteSkillModel {
  const RemoteSkillModel._();

  const factory RemoteSkillModel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'skillID') String? skillId,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'name') String? skillName,
  }) = _RemoteSkillModel;

  factory RemoteSkillModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteSkillModelFromJson(json);
}


 