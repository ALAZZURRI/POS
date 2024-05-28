import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_comment_model.freezed.dart';
part 'remote_comment_model.g.dart';

@freezed
class RemoteCommentModel with _$RemoteCommentModel {
  const RemoteCommentModel._();

  const factory RemoteCommentModel({
    @JsonKey(name: 'commentId') String? commentId,
    @JsonKey(name: 'postId') String? postId,
    @JsonKey(name: 'content') String? content,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'userImage') String? userImage,
  }) = _RemoteCommentModel;

  factory RemoteCommentModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteCommentModelFromJson(json);
}
