import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../communities/models/remote_requests_community_model.dart';

@Injectable()
class RequestsCommunityDataMapper extends BaseDataMapper<
    RemoteRequestsCommunityModel, RequestsCommunityEntity> {
  RequestsCommunityDataMapper();

  @override
  RequestsCommunityEntity mapToEntity(RemoteRequestsCommunityModel? data) {
    return RequestsCommunityEntity(
      id: data?.id ?? RequestsCommunityEntity.defaultId,
      communityId:
          data?.communityId ?? RequestsCommunityEntity.defaultCommunityId,
      userId: data?.userId ?? RequestsCommunityEntity.defaultUserId,
      communityName:
          data?.communityName ?? RequestsCommunityEntity.defaultCommunityName,
      communityImage:
          data?.communityImage ?? RequestsCommunityEntity.defaultCommunityImage,
      userName: data?.userName ?? RequestsCommunityEntity.defaultUserName,
      userImage: data?.userImage ?? RequestsCommunityEntity.defaultUserImage,
      userPostion:
          data?.userPostion ?? RequestsCommunityEntity.defaultUserPostion,
      requestDate: data?.requestDate ?? DateTime.now(),
      status: data?.status ?? RequestsCommunityEntity.defaultStatus,
    );
  }
}
