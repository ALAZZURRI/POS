import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'create_community_state.freezed.dart';

@freezed
class CreateCommunityState extends BaseBlocState with _$CreateCommunityState {
  const factory CreateCommunityState({
    @Default('') String title,
    @Default('') String about,
    @Default(null) XFile? logoImage,
    @Default(null) XFile? coverImage,
    @Default('') String onPageError,
    @Default(false) bool showLoginButtonLoading,
  }) = _CreateCommunityState;
}
