
import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_members_entity.freezed.dart';

@freezed
class CommunityMembersEntity with _$CommunityMembersEntity {
  const factory CommunityMembersEntity({
    @Default(CommunityMembersEntity.defaultUserId) String userId,
    @Default(CommunityMembersEntity.defaultUserName) String? userName,
        @Default(CommunityMembersEntity.defaultUserImage) String? userImage,

  }) = _CommunityMembersEntity;

  static const defaultUserId = '';
  static const defaultUserName = '';
  static const defaultUserImage = '';

}

