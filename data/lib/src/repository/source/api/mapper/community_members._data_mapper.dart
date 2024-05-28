import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../communities/models/remote_community_members_model.dart';

@Injectable()
class CommunityMembersDataMapper extends BaseDataMapper<
    RemoteCommunityMembersModel, CommunityMembersEntity> {
  CommunityMembersDataMapper();

  @override
  CommunityMembersEntity mapToEntity(RemoteCommunityMembersModel? data) {
    return CommunityMembersEntity(
      userId: data?.userId ?? CommunityMembersEntity.defaultUserId,
      userName: data?.userName ?? CommunityMembersEntity.defaultUserName,
      userImage: data?.userImage ?? CommunityMembersEntity.defaultUserImage,
    );
  }
}
