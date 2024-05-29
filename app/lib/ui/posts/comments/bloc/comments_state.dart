import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'comments_state.freezed.dart';

@freezed
class CommentsState extends BaseBlocState with _$CommentsState {
  factory CommentsState({
    @Default(LoadMoreOutput<CommentEntity>(data: <CommentEntity>[]))
    LoadMoreOutput<CommentEntity> comments,
    @Default(false) bool isShimmerLoading,
    @Default('') String commentContent,
    AppException? exception,
  }) = _CommentsState;
}
