import 'package:freezed_annotation/freezed_annotation.dart';

part 'like_entity.freezed.dart';


@freezed
class LikeEntity with _$LikeEntity {
  const factory LikeEntity({
    @Default(LikeEntity.defaultPostId) String? postId,
    @Default(LikeEntity.defaultUserId) String? userId,
    @Default(LikeEntity.defaultUserName) String? userName,
  }) = _LikeEntity;

  static const defaultPostId = '';
  static const defaultUserId = '';
  static const defaultUserName = '';
}

