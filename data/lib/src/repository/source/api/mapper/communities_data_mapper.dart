import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../communities/models/remote_community_model.dart';
import 'community_members._data_mapper.dart';

@Injectable()
class CommunitiesDataMapper
    extends BaseDataMapper<RemoteCommunityModel, CommunityEntity> {
  CommunitiesDataMapper(this._communityMembersDataMapper);

  final CommunityMembersDataMapper _communityMembersDataMapper;

  @override
  CommunityEntity mapToEntity(RemoteCommunityModel? data) {
    return CommunityEntity(
      communityId: data?.communityId ?? CommunityEntity.defaultId,
      title: data?.title ?? CommunityEntity.defaultTitle,
      about: data?.about ?? CommunityEntity.defaultAbout,
      ownerName: data?.ownerName ?? CommunityEntity.defaultOwnerName,
      communityDateTime: data?.communityDateTime ?? DateTime.now(),
      ownerId: data?.ownerId ?? CommunityEntity.defaultOwnerId,
      ownerImage: data?.ownerImage ?? CommunityEntity.defaultOwnerImage,
      isOwnerCommunity:
          data?.isOwnerCommunity ?? CommunityEntity.defaultIsOwnerCommunity,
      isJoined: data?.isJoined ?? CommunityEntity.defaultisJoined,
      isSendRequest: data?.isJoined ?? CommunityEntity.defaultisJoined,
      coverImageName:
          data?.coverImageName ?? CommunityEntity.defaultCoverImageName,
      logoImageName:
          data?.logoImageName ?? CommunityEntity.defaultCoverImageName,
      communityMembers:
          _communityMembersDataMapper.mapToListEntity(data?.communityMemebers),
    );
  }
}
