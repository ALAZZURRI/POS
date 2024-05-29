import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'comments_event.freezed.dart';

abstract class CommentsEvent extends BaseBlocEvent {
  const CommentsEvent();
}

@freezed
class CommentsPageInitiated extends CommentsEvent with _$CommentsPageInitiated {
  const factory CommentsPageInitiated({
    required String postId,
  }) = _CommentsPageInitiated;
}

@freezed
class CommentsPageRefreshed extends CommentsEvent with _$CommentsPageRefreshed {
  const factory CommentsPageRefreshed({
    required Completer<void> completer,
    required String postId,
  }) = _CommentsPageRefreshed;
}

@freezed
class CommentsLoadMore extends CommentsEvent with _$CommentsLoadMore {
  const factory CommentsLoadMore({
    required String postId,
  }) = _CommentsLoadMore;
}

@freezed
class AddCommentButtonPressed extends CommentsEvent
    with _$AddCommentButtonPressed {
  const factory AddCommentButtonPressed({
    required String postId,
    required String userId,
  }) = _AddCommentButtonPressed;
}

@freezed
class CommentContentTextFieldChanged extends CommentsEvent
    with _$CommentContentTextFieldChanged {
  const factory CommentContentTextFieldChanged({
    required String commentContent,
  }) = _CommentContentTextFieldChanged;
}
