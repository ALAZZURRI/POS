import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'my_posts_state.freezed.dart';

@freezed
class MyPostsListState extends BaseBlocState with _$MyPostsListState {
  factory MyPostsListState({
    @Default(LoadMoreOutput<PostEntity>(data: <PostEntity>[]))
    LoadMoreOutput<PostEntity> posts,
    @Default(false) bool isShimmerLoading,
    AppException? loadPostsException,
    AppException? actionException,
  }) = _MyPostsListState;
}
