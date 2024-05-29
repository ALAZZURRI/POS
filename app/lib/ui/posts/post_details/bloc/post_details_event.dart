import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'post_details_event.freezed.dart';

abstract class PostDetailsEvent extends BaseBlocEvent {
  const PostDetailsEvent();
}

@freezed
class PostDetailsPageInitiated extends PostDetailsEvent
    with _$PostDetailsPageInitiated {
  const factory PostDetailsPageInitiated({
    required String postId,
  }) = _PostDetailsPageInitiated;
}

@freezed
class PostDetailsPageRefreshed extends PostDetailsEvent
    with _$PostDetailsPageRefreshed {
  const factory PostDetailsPageRefreshed({
    required Completer<void> completer,
    required String postId,
  }) = _PostDetailsPageRefreshed;
}

@freezed
class PostDetailsLoadMore extends PostDetailsEvent with _$PostDetailsLoadMore {
  const factory PostDetailsLoadMore({
    required String postId,
  }) = _PostDetailsLoadMore;
}

@freezed
class AddLikeButtonPressed extends PostDetailsEvent
    with _$AddLikeButtonPressed {
  const factory AddLikeButtonPressed({required String postId}) =
      _AddLikeButtonPressed;
}
