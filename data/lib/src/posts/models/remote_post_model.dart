import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_post_model.freezed.dart';
part 'remote_post_model.g.dart';

@freezed
class RemotePostModel with _$RemotePostModel {
  const RemotePostModel._();

  const factory RemotePostModel(
      {@JsonKey(name: 'postID') String? postID,
      @JsonKey(name: 'content') String? content,
      @JsonKey(name: 'image') String? image,
      @JsonKey(name: 'userId') String? userId,
      @JsonKey(name: 'userName') String? userName,
      @JsonKey(name: 'userImage') String? userImage,
      @JsonKey(name: 'isLikedByCurrentUser') bool? isLikedByCurrentUser,
      @JsonKey(name: 'privacySetting') int? privacySetting,
      @JsonKey(name: 'numberOfLikes') int? numberOfLikes,
      @JsonKey(name: 'numberOfComments') int? numberOfComments,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'location') String? location}) = _RemotePostModel;

  factory RemotePostModel.fromJson(Map<String, dynamic> json) =>
      _$RemotePostModelFromJson(json);
}
