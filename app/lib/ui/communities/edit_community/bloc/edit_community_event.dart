import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'edit_community_event.freezed.dart';

abstract class EditCommunityEvent extends BaseBlocEvent {
  const EditCommunityEvent();
}

@freezed
class EditTitleTextFieldChanged extends EditCommunityEvent
    with _$EditTitleTextFieldChanged {
  const factory EditTitleTextFieldChanged({
    required String title,
  }) = _EditTitleTextFieldChanged;
}

@freezed
class EditAboutTextFieldChanged extends EditCommunityEvent
    with _$EditAboutTextFieldChanged {
  const factory EditAboutTextFieldChanged({
    required String about,
  }) = _EditAboutTextFieldChanged;
}

@freezed
class EditCoverImageFileChanged extends EditCommunityEvent with _$EditCoverImageFileChanged {
  const factory EditCoverImageFileChanged({
    required XFile imageFile,
  }) = _EditCoverImageFileChanged;
}

@freezed
class EditLogoImageFileChanged extends EditCommunityEvent with _$EditLogoImageFileChanged {
  const factory EditLogoImageFileChanged({
    required XFile imageFile,
  }) = _EditLogoImageFileChanged;
}
@freezed
class EditCommunityButtonPressed extends EditCommunityEvent
    with _$EditCommunityButtonPressed {
  const factory EditCommunityButtonPressed({
    required String id,
  }) = _EditCommunityButtonPressed;
}
