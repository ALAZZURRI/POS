import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'edit_profile_state.freezed.dart';

@freezed
class EditProfileState extends BaseBlocState with _$EditProfileState {
  factory EditProfileState({
    @Default(ProfileEntity()) ProfileEntity profile,
  }) = _EditProfileState;
}
