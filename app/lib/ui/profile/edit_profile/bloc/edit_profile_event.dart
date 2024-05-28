import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'edit_profile_event.freezed.dart';

abstract class EditProfileEvent extends BaseBlocEvent {
  const EditProfileEvent();
}

@freezed
class EditProfilePageInitiated extends EditProfileEvent
    with _$EditProfilePageInitiated {
  const factory EditProfilePageInitiated({required ProfileEntity profile}) =
      _EditProfilePageInitiated;
}
