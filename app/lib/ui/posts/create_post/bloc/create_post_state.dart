import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'create_post_state.freezed.dart';


@freezed
class CreatePostState extends BaseBlocState with _$CreatePostState {
  const factory CreatePostState({
    @Default('') String content,
    @Default(1) int privacySetting,
    @Default(null) Object? image,
     @Default('') String location,
    @Default('') String onPageError,
    @Default(false) bool showCreatePostButtonLoading,
  }) = _CreatePostState;
}

