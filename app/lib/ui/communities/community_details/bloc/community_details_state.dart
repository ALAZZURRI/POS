import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'community_details_state.freezed.dart';

@freezed
class CommunityDetailsState extends BaseBlocState with _$CommunityDetailsState {
  factory CommunityDetailsState({
    @Default(LoadMoreOutput<CommunityMembersEntity>(
        data: <CommunityMembersEntity>[]))
    LoadMoreOutput<CommunityMembersEntity> communityMembers,
    @Default(false) bool isShimmerLoading,
    AppException? loadCommunityMembersException,
    AppException? actionCommunityException,
  }) = _CommunityDetailsState;
}
