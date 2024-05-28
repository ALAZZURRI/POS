import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'edit_skils_state.freezed.dart';

@freezed
class EditSkillsListState extends BaseBlocState with _$EditSkillsListState {
  factory EditSkillsListState({
    @Default([]) List<SkillEntity> skills,
    @Default([]) List<SkillEntity> selectdSkills,
    @Default(false) bool isShimmerLoading,
    @Default(false) bool showEdiltSkillsButtonLoading,
    AppException? loadSkillsException,
  }) = _EditSkillsListState;
}
