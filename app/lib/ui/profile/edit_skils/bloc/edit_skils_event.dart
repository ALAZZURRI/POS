import 'dart:async';

import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'edit_skils_event.freezed.dart';

abstract class EditSkillsListEvent extends BaseBlocEvent {
  const EditSkillsListEvent();
}

@freezed
class EditSkillsListPageInitiated extends EditSkillsListEvent
    with _$EditSkillsListPageInitiated {
  const factory EditSkillsListPageInitiated() = _EditSkillsListPageInitiated;
}

@freezed
class EditSkillsListPageRefreshed extends EditSkillsListEvent
    with _$EditSkillsListPageRefreshed {
  const factory EditSkillsListPageRefreshed({
    required Completer<void> completer,
  }) = _EditSkillsListPageRefreshed;
}

@freezed
class ManageUserSkillsButtonPressed extends EditSkillsListEvent
    with _$ManageUserSkillsButtonPressed {
  const factory ManageUserSkillsButtonPressed({ @Default('') String userId,}) =
      _ManageUserSkillsButtonPressed;
}



@freezed
class SkillsChanged extends EditSkillsListEvent with _$SkillsChanged {
  const factory SkillsChanged({
    required List<SkillEntity> selectSkills,
  }) = _SkillsChanged;
}
