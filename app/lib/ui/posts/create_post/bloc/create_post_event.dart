import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'create_post_event.freezed.dart';

abstract class CreatePostEvent extends BaseBlocEvent {
  const CreatePostEvent();
}

@freezed
class ContentTextFieldChanged extends CreatePostEvent
    with _$ContentTextFieldChanged {
  const factory ContentTextFieldChanged({
    required String content,
  }) = _ContentTextFieldChanged;
}

@freezed
class LocationTextFieldChanged extends CreatePostEvent with _$LocationTextFieldChanged {
  const factory LocationTextFieldChanged({
    required String location,
  }) = _LocationTextFieldChanged;
}

@freezed
class PostImageFileChanged extends CreatePostEvent with _$PostImageFileChanged {
  const factory PostImageFileChanged({
    Object? imageFile,
  }) = _PostImageFileChanged;
}

@freezed
class PrivacySettingChanged extends CreatePostEvent
    with _$PrivacySettingChanged {
  const factory PrivacySettingChanged({
    required int privacySetting,
  }) = _PrivacySettingChanged;
}


@freezed
class CreatePostButtonPressed extends CreatePostEvent
    with _$CreatePostButtonPressed {
  const factory CreatePostButtonPressed() = _CreatePostButtonPressed;
}
