import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_like_model.freezed.dart';
part 'remote_like_model.g.dart';

@freezed
class RemoteLikeModel with _$RemoteLikeModel {
  const RemoteLikeModel._();

  const factory RemoteLikeModel(
      {@JsonKey(name: 'postId') String? postId,
      @JsonKey(name: 'userId') String? userId,
      @JsonKey(name: 'userName') String? userName,
      @JsonKey(name: 'userImage') String? userImage}) = _RemoteLikeModel;

  factory RemoteLikeModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteLikeModelFromJson(json);
}
