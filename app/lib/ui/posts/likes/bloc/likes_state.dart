import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'likes_state.freezed.dart';

@freezed
class LikesState extends BaseBlocState with _$LikesState {
  factory LikesState({
    @Default(LoadMoreOutput<LikeEntity>(data: <LikeEntity>[]))
    LoadMoreOutput<LikeEntity> likes,
    @Default(false) bool isShimmerLoading,
    AppException? loadLikesException,
  }) = _LikesState;
}
