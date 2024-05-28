import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'communities_list_state.freezed.dart';

@freezed
class CommunitiesListState extends BaseBlocState with _$CommunitiesListState {
  factory CommunitiesListState({
    @Default(LoadMoreOutput<CommunityEntity>(data: <CommunityEntity>[]))
    LoadMoreOutput<CommunityEntity> communities,
    @Default(false) bool isShimmerLoading,
    AppException? loadCommunitiessException,
  }) = _CommunitiesListState;
}
