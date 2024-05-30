import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'community_members_event.freezed.dart';

abstract class CommunityMembersEvent extends BaseBlocEvent {
  const CommunityMembersEvent();
}

@freezed
class CommunityMembersPageInitiated extends CommunityMembersEvent
    with _$CommunityMembersPageInitiated {
  const factory CommunityMembersPageInitiated({required String communityId}) =
      _CommunityMembersPageInitiated;
}

@freezed
class CommunityMembersPageRefreshed extends CommunityMembersEvent
    with _$CommunityMembersPageRefreshed {
  const factory CommunityMembersPageRefreshed({
    required String communityId,
    required Completer<void> completer,
  }) = _CommunityMembersPageRefreshed;
}

@freezed
class DeleteMemeberFromCommunityButtonPressed extends CommunityMembersEvent
    with _$DeleteMemeberFromCommunityButtonPressed {
  const factory DeleteMemeberFromCommunityButtonPressed({
    @Default('') String communityId,
    @Default('') String userId,
  }) = _DeleteMemeberFromCommunityButtonPressed;
}

@freezed
class CommunityMembersLoadMore extends CommunityMembersEvent
    with _$CommunityMembersLoadMore {
  const factory CommunityMembersLoadMore({required String communityId}) =
      _CommunityMembersLoadMore;
}
