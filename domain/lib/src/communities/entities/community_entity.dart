import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain.dart';

part 'community_entity.freezed.dart';

@freezed
class CommunityEntity with _$CommunityEntity {
  const factory CommunityEntity({
    @Default(CommunityEntity.defaultId) String communityId,
    @Default(CommunityEntity.defaultTitle) String title,
    @Default(CommunityEntity.defaultAbout) String about,
    @Default(CommunityEntity.defaultCommunityDateTime)
    DateTime? communityDateTime,
    @Default(CommunityEntity.defaultOwnerName) String ownerName,
    @Default(CommunityEntity.defaultOwnerId) String ownerId,
    @Default(CommunityEntity.defaultOwnerImage) String ownerImage,
    @Default(CommunityEntity.defaultIsOwnerCommunity) bool isOwnerCommunity,
    @Default(CommunityEntity.defaultisJoined) bool isJoined,
    @Default(CommunityEntity.defaultisSendRequest) bool isSendRequest,
    @Default(CommunityEntity.defaultCoverImageName) String coverImageName,
    @Default(CommunityEntity.defaultLogoImageName) String logoImageName,
    @Default(CommunityEntity.defaultCommunityMembers)
    List<CommunityMembersEntity> communityMembers,
  }) = _CommunityEntity;

  static const defaultId = '';
  static const defaultTitle = '';
  static const defaultAbout = '';
  static const DateTime? defaultCommunityDateTime = null;
  static const defaultOwnerName = '';
  static const defaultOwnerId = '';
  static const defaultOwnerImage = '';
  static const defaultIsOwnerCommunity = false;
  static const defaultisJoined = false;
  static const defaultisSendRequest = false;
  static const defaultCoverImageName = '';
  static const defaultLogoImageName = '';
  static const List<CommunityMembersEntity> defaultCommunityMembers = [];
}
