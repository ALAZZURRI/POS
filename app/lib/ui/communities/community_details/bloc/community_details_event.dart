import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'community_details_event.freezed.dart';

abstract class CommunityDetailsEvent extends BaseBlocEvent {
  const CommunityDetailsEvent();
}

@freezed
class CommunityDetailsPageInitiated extends CommunityDetailsEvent
    with _$CommunityDetailsPageInitiated {
  const factory CommunityDetailsPageInitiated({required String communityId}) =
      _CommunityDetailsPageInitiated;
}

@freezed
class DeleteCommunityButtonPressed extends CommunityDetailsEvent
    with _$DeleteCommunityButtonPressed {
  const factory DeleteCommunityButtonPressed({
    @Default('') String id,
    @Default(0) int state,
  }) = _DeleteCommunityButtonPressed;
}

@freezed
class JoinToCommunityButtonPressed extends CommunityDetailsEvent
    with _$JoinToCommunityButtonPressed {
  const factory JoinToCommunityButtonPressed({
    @Default('') String communityId,
  }) = _JoinToCommunityButtonPressed;
}

@freezed
class LeaveFromCommunityButtonPressed extends CommunityDetailsEvent
    with _$LeaveFromCommunityButtonPressed {
  const factory LeaveFromCommunityButtonPressed({
    @Default('') String communityId,
    @Default('') String userId,
  }) = _LeaveFromCommunityButtonPressed;
}

@freezed
class CommunityMembersLoadMore extends CommunityDetailsEvent
    with _$CommunityMembersLoadMore {
  const factory CommunityMembersLoadMore({required String communityId}) =
      _CommunityMembersLoadMore;
}
