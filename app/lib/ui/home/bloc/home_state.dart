import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../base/bloc/base_bloc_state.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState extends BaseBlocState with _$HomeState {
  factory HomeState({
    @Default(LoadMoreOutput<PostEntity>(data: <PostEntity>[]))
    LoadMoreOutput<PostEntity> posts,
    @Default(false) bool isShimmerLoading,
    @Default(false) bool showEmpty,
    @Default([]) List<EventEntity> upComingEvents,
    @Default('') String userProfileImage,
    AppException? loadHomeException,
  }) = _HomeState;
}
