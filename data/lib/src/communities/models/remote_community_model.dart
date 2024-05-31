import 'package:freezed_annotation/freezed_annotation.dart';

import 'remote_community_members_model.dart';

part 'remote_community_model.freezed.dart';
part 'remote_community_model.g.dart';

@freezed
class RemoteCommunityModel with _$RemoteCommunityModel {
  const RemoteCommunityModel._();

  const factory RemoteCommunityModel({
    @JsonKey(name: 'communityId') String? communityId,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'communityDateTime') DateTime? communityDateTime,
    @JsonKey(name: 'ownerName') String? ownerName,
    @JsonKey(name: 'ownerId') String? ownerId,
    @JsonKey(name: 'ownerImage') String? ownerImage,
    @JsonKey(name: 'isOwnerCommunity') bool? isOwnerCommunity,
    @JsonKey(name: 'isJoined') bool? isJoined,
    @JsonKey(name: 'isSendRequest') bool? isSendRequest,
    @JsonKey(name: 'coverImageName') String? coverImageName,
    @JsonKey(name: 'logoImageName') String? logoImageName,
    @JsonKey(name: 'communitiesyMembers')
    List<RemoteCommunityMembersModel>? communityMemebers,
  }) = _RemoteCommunityModel;

  factory RemoteCommunityModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteCommunityModelFromJson(json);
}
