import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'edit_post_state.freezed.dart';


@freezed
class EditPostState extends BaseBlocState with _$EditPostState {
  const factory EditPostState({
    @Default('') String content,
    @Default(1) int privacySetting,
    @Default(null) Object? image,
     @Default('') String location,
    @Default('') String onPageError,
    @Default(false) bool showEditPostButtonLoading,
  }) = _EditPostState;
}

