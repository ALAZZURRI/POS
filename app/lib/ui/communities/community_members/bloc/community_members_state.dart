import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'community_members_state.freezed.dart';

@freezed
class CommunityMembersState extends BaseBlocState with _$CommunityMembersState {
  factory CommunityMembersState({
    @Default(LoadMoreOutput<CommunityMembersEntity>(
        data: <CommunityMembersEntity>[]))
    LoadMoreOutput<CommunityMembersEntity> communityMembers,
    @Default(false) bool isLoading,
    AppException? exception,
  }) = _CommunityMembersState;
}
