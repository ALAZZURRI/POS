import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'home_event.freezed.dart';

abstract class HomeEvent extends BaseBlocEvent {
  const HomeEvent();
}

@freezed
class HomeContentPageInitiated extends HomeEvent
    with _$HomeContentPageInitiated {
  const factory HomeContentPageInitiated() = _HomeContentPageInitiated;
}

@freezed
class HomeContentPageRefreshed extends HomeEvent
    with _$HomeContentPageRefreshed {
  const factory HomeContentPageRefreshed({
    required Completer<void> completer,
  }) = _HomeContentPageRefreshed;
}

@freezed
class PostsLoadMore extends HomeEvent with _$PostsLoadMore {
  const factory PostsLoadMore() = _PostsLoadMore;
}

@freezed
class GetUserProfileImage extends HomeEvent with _$GetUserProfileImage {
  const factory GetUserProfileImage({required String id}) =
      _GetUserProfileImage;
}

@freezed
class AddLikeButtonHomePressed extends HomeEvent with _$AddLikeButtonHomePressed {
  const factory AddLikeButtonHomePressed({required String postId}) =
      _AddLikeButtonHomePressed;
}
