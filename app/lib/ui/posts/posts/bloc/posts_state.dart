import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'posts_state.freezed.dart';

@freezed
class PostsState extends BaseBlocState with _$PostsState {
  const factory PostsState() = _PostsState;
}
