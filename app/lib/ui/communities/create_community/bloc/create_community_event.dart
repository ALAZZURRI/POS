import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'create_community_event.freezed.dart';

abstract class CreateCommunityEvent extends BaseBlocEvent {
  const CreateCommunityEvent();
}

@freezed
class TitleTextFieldChanged extends CreateCommunityEvent
    with _$TitleTextFieldChanged {
  const factory TitleTextFieldChanged({
    required String title,
  }) = _TitleTextFieldChanged;
}

@freezed
class AboutTextFieldChanged extends CreateCommunityEvent
    with _$AboutTextFieldChanged {
  const factory AboutTextFieldChanged({
    required String about,
  }) = _AboutTextFieldChanged;
}

@freezed
class CoverImageFileChangedCreateCommunity extends CreateCommunityEvent with _$CoverImageFileChangedCreateCommunity {
  const factory CoverImageFileChangedCreateCommunity({
    required XFile imageFile,
  }) = _CoverImageFileChangedCreateCommunity;
}

@freezed
class LogoImageFileChangedCreateCommunity extends CreateCommunityEvent with _$LogoImageFileChangedCreateCommunity {
  const factory LogoImageFileChangedCreateCommunity({
    required XFile imageFile,
  }) = _LogoImageFileChangedCreateCommunity;
}

@freezed
class CreateCommunityButtonPressed extends CreateCommunityEvent
    with _$CreateCommunityButtonPressed {
  const factory CreateCommunityButtonPressed() = _CreateCommunityButtonPressed;
}
