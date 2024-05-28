import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_entity.freezed.dart';

@freezed
class CommentEntity with _$CommentEntity {
  const factory CommentEntity({
    @Default(CommentEntity.defaultCommentId) String? commentId,
    @Default(CommentEntity.defaultPostId) String? postId,
    @Default(CommentEntity.defaultContent) String? content,
    @Default(CommentEntity.defaultUserId) String? userId,
    @Default(CommentEntity.defaultUserName) String? userName,
    @Default(CommentEntity.defaultUserImage) String? userImage,
  }) = _CommentEntity;

  static const defaultCommentId = '';
  static const defaultPostId = '';
  static const defaultContent = '';
  static const defaultUserId = '';
  static const defaultUserName = '';
  static const defaultUserImage = '';
}



