import 'package:freezed_annotation/freezed_annotation.dart';

part 'requests_community_entity.freezed.dart';

@freezed
class RequestsCommunityEntity with _$RequestsCommunityEntity {
  const factory RequestsCommunityEntity({
    @Default(RequestsCommunityEntity.defaultId) String id,
    @Default(RequestsCommunityEntity.defaultCommunityId) String communityId,
    @Default(RequestsCommunityEntity.defaultMemberId) String memberId,
    @Default(RequestsCommunityEntity.defaultCommunityName) String communityName,
    @Default(RequestsCommunityEntity.defaultCommunityImage)
    String communityImage,
    @Default(RequestsCommunityEntity.defaultRequestDate) DateTime? requestDate,
    @Default(RequestsCommunityEntity.defaultStatus) int status,
  }) = _RequestsCommunityEntity;

  static const defaultId = '';
  static const defaultCommunityId = '';
  static const defaultMemberId = '';
  static const defaultCommunityName = '';
  static const defaultCommunityImage = '';
  static const DateTime? defaultRequestDate = null;
  static const defaultStatus = 0;
}
