import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'likes_event.freezed.dart';

abstract class LikesEvent extends BaseBlocEvent {
  const LikesEvent();
}

@freezed
class LikesPageInitiated extends LikesEvent with _$LikesPageInitiated {
  const factory LikesPageInitiated({
    required String postId,
  }) = _LikesPageInitiated;
}

@freezed
class LikesPageRefreshed extends LikesEvent with _$LikesPageRefreshed {
  const factory LikesPageRefreshed({
    required Completer<void> completer,
    required String postId,
  }) = _LikesPageRefreshed;
}

@freezed
class LikesLoadMore extends LikesEvent with _$LikesLoadMore {
  const factory LikesLoadMore({
    required String postId,
  }) = _LikesLoadMore;
}
