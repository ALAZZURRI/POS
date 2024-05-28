import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'my_posts_event.freezed.dart';

abstract class MyPostsListEvent extends BaseBlocEvent {
  const MyPostsListEvent();
}

@freezed
class MyPostsListPageInitiated extends MyPostsListEvent
    with _$MyPostsListPageInitiated {
  const factory MyPostsListPageInitiated({
    required String id,
  }) = _MyPostsListPageInitiated;
}

@freezed
class MyPostsListPageRefreshed extends MyPostsListEvent
    with _$MyPostsListPageRefreshed {
  const factory MyPostsListPageRefreshed({
    required Completer<void> completer,
    required String id,
  }) = _MyPostsListPageRefreshed;
}

@freezed
class MyPostsListLoadMore extends MyPostsListEvent with _$MyPostsListLoadMore {
  const factory MyPostsListLoadMore({
    required String id,
  }) = _MyPostsListLoadMore;
}

@freezed
class DeletePostButtonPressed extends MyPostsListEvent
    with _$DeletePostButtonPressed {
  const factory DeletePostButtonPressed({
    @Default('') String id,
  }) = _DeletePostButtonPressed;
}
