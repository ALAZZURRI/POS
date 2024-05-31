import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_requests_community_model.freezed.dart';
part 'remote_requests_community_model.g.dart';

@freezed
class RemoteRequestsCommunityModel with _$RemoteRequestsCommunityModel {
  const RemoteRequestsCommunityModel._();

  const factory RemoteRequestsCommunityModel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'communityId') String? communityId,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'communityName') String? communityName,
    @JsonKey(name: 'communityImage') String? communityImage,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'userImage') String? userImage,
    @JsonKey(name: 'userPostion') String? userPostion,
    @JsonKey(name: 'requestDate') DateTime? requestDate,
    @JsonKey(name: 'status') int? status,
  }) = _RemoteRequestsCommunityModel;

  factory RemoteRequestsCommunityModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteRequestsCommunityModelFromJson(json);
}
