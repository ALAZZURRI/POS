import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'edit_post_event.freezed.dart';

abstract class EditPostEvent extends BaseBlocEvent {
  const EditPostEvent();
}

@freezed
class EditContentTextFieldChanged extends EditPostEvent
    with _$EditContentTextFieldChanged {
  const factory EditContentTextFieldChanged({
    required String content,
  }) = _EditContentTextFieldChanged;
}

@freezed
class EditLocationTextFieldChanged extends EditPostEvent
    with _$EditLocationTextFieldChanged {
  const factory EditLocationTextFieldChanged({
    required String location,
  }) = _EditLocationTextFieldChanged;
}

@freezed
class EditPostImageFileChanged extends EditPostEvent with _$EditPostImageFileChanged {
  const factory EditPostImageFileChanged({
    Object? imageFile,
  }) = _EditPostImageFileChanged;
}

@freezed
class EditPrivacySettingChanged extends EditPostEvent with _$EditPrivacySettingChanged {
  const factory EditPrivacySettingChanged({
    required int privacySetting,
  }) = _EditPrivacySettingChanged;
}

@freezed
class EditPostButtonPressed extends EditPostEvent with _$EditPostButtonPressed {
  const factory EditPostButtonPressed({required String id}) =
      _EditPostButtonPressed;
}
