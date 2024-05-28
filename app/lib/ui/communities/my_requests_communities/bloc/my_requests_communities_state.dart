import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'my_requests_communities_state.freezed.dart';

@freezed
class MyRequestsCommunitiesState extends BaseBlocState
    with _$MyRequestsCommunitiesState {
  factory MyRequestsCommunitiesState({
    @Default(LoadMoreOutput<RequestsCommunityEntity>(
        data: <RequestsCommunityEntity>[]))
    LoadMoreOutput<RequestsCommunityEntity> requests,
    @Default(false) bool isShimmerLoading,
    AppException? loadRequestException,
    AppException? actionRequestException,
  }) = _MyRequestsCommunitiesState;
}
