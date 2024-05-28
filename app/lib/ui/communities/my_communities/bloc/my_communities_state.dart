import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'my_communities_state.freezed.dart';

@freezed
class MyCommunitiesState extends BaseBlocState with _$MyCommunitiesState {
  factory MyCommunitiesState({
    @Default(LoadMoreOutput<CommunityEntity>(data: <CommunityEntity>[]))
    LoadMoreOutput<CommunityEntity> communities,
    @Default(false) bool isShimmerLoading,
    AppException? loadMyCommunitiessException,
  }) = _MyCommunitiesState;
}
