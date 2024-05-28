import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'post_details_state.freezed.dart';

@freezed
class PostDetailsState extends BaseBlocState with _$PostDetailsState {
  factory PostDetailsState({
    @Default(LoadMoreOutput<CommentEntity>(data: <CommentEntity>[]))
    LoadMoreOutput<CommentEntity> comments,
    @Default(false) bool isShimmerLoading,
    @Default('') String commentContent,
    AppException? loadCommentsException,
    AppException? actionException,
  }) = _PostDetailsState;
}
