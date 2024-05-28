import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'communities_invitations_state.freezed.dart';

@freezed
class CommunitiesInvitationsState extends BaseBlocState
    with _$CommunitiesInvitationsState {
  factory CommunitiesInvitationsState({
    @Default(LoadMoreOutput<RequestsCommunityEntity>(
        data: <RequestsCommunityEntity>[]))
    LoadMoreOutput<RequestsCommunityEntity> invitations,
    @Default(false) bool isShimmerLoading,
    AppException? loadInvitationsException,
    AppException? actionRequestException,
  }) = _CommunitiesInvitationsState;
}
