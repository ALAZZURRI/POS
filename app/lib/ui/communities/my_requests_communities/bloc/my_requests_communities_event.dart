import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'my_requests_communities_event.freezed.dart';

abstract class MyRequestsCommunitiesEvent extends BaseBlocEvent {
  const MyRequestsCommunitiesEvent();
}

@freezed
class MyRequestsCommunitiesPageInitiated extends MyRequestsCommunitiesEvent
    with _$MyRequestsCommunitiesPageInitiated {
  const factory MyRequestsCommunitiesPageInitiated() =
      _MyRequestsCommunitiesPageInitiated;
}

@freezed
class MyRequestsCommunitiesPageRefreshed extends MyRequestsCommunitiesEvent
    with _$MyRequestsCommunitiesPageRefreshed {
  const factory MyRequestsCommunitiesPageRefreshed({
    required Completer<void> completer,
  }) = _MyRequestsCommunitiesPageRefreshed;
}

@freezed
class MyRequestsCommunitiesLoadMore extends MyRequestsCommunitiesEvent
    with _$MyRequestsCommunitiesLoadMore {
  const factory MyRequestsCommunitiesLoadMore() =
      _MyRequestsCommunitiesLoadMore;
}

@freezed
class CancelJoinRequestButtonPressed extends MyRequestsCommunitiesEvent
    with _$CancelJoinRequestButtonPressed {
  const factory CancelJoinRequestButtonPressed({
    @Default('') String requestId,
  }) = _CancelJoinRequestButtonPressed;
}
