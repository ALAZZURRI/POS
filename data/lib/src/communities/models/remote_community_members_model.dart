import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_community_members_model.freezed.dart';
part 'remote_community_members_model.g.dart';

@freezed
class RemoteCommunityMembersModel with _$RemoteCommunityMembersModel {
  const RemoteCommunityMembersModel._();

  const factory RemoteCommunityMembersModel({
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'userImage') String? userImage,
  }) = _RemoteCommunityMembersModel;

  factory RemoteCommunityMembersModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteCommunityMembersModelFromJson(json);
}
