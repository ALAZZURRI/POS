import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'my_communities_event.freezed.dart';

abstract class MyCommunitiesEvent extends BaseBlocEvent {
  const MyCommunitiesEvent();
}

@freezed
class MyCommunitiesPageInitiated extends MyCommunitiesEvent
    with _$MyCommunitiesPageInitiated {
  const factory MyCommunitiesPageInitiated() = _MyCommunitiesPageInitiated;
}

@freezed
class MyCommunitiesPageRefreshed extends MyCommunitiesEvent
    with _$MyCommunitiesPageRefreshed {
  const factory MyCommunitiesPageRefreshed({
    required Completer<void> completer,
  }) = _MyCommunitiesPageRefreshed;
}

@freezed
class MyCommunitiesLoadMore extends MyCommunitiesEvent
    with _$MyCommunitiesLoadMore {
  const factory MyCommunitiesLoadMore() = _MyCommunitiesLoadMore;
}
