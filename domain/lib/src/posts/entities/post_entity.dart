import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_entity.freezed.dart';

@freezed
class PostEntity with _$PostEntity {
  const factory PostEntity(
      {@Default(PostEntity.defaultId) String postID,
      @Default(PostEntity.defaultContent) String content,
      @Default(PostEntity.defaultImage) String image,
      @Default(PostEntity.defaultUserId) String userId,
      @Default(PostEntity.defaultUserName) String userName,
      @Default(PostEntity.defaultUserName) String userImage,
      @Default(PostEntity.defaultIsLikedByCurrentUser)
      bool isLikedByCurrentUser,
      @Default(PostEntity.defaultPrivacySetting) int privacySetting,
      @Default(PostEntity.defaultNumberOfLikes) int numberOfLikes,
      @Default(PostEntity.defaultCreatedAt) DateTime? createdAt,
      @Default(PostEntity.defaultNumberOfComments) int numberOfComments,
      @Default(PostEntity.defaulLocation) String location}) = _PostEntity;

  static const defaultId = '';
  static const defaultContent = '';
  static const defaultImage = '';
  static const defaultPrivacySetting = 0;
  static const defaultNumberOfLikes = 0;
  static const defaultNumberOfComments = 0;
  static const defaulLocation = '';
  static const defaultUserName = '';
  static const defaultUserId = '';
  static const defaultUserImage = '';
  static const DateTime? defaultCreatedAt = null;
  static const defaultIsLikedByCurrentUser = false;
}
