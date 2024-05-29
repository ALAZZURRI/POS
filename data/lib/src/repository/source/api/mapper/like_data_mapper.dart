import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../posts/models/remote_like_model.dart';

@Injectable()
class LikeDataMapper extends BaseDataMapper<RemoteLikeModel, LikeEntity> {
  LikeDataMapper();

  @override
  LikeEntity mapToEntity(RemoteLikeModel? data) {
    return LikeEntity(
      postId: data?.postId ?? LikeEntity.defaultPostId,
      userId: data?.userId ?? LikeEntity.defaultUserId,
      userName: data?.userName ?? LikeEntity.defaultUserName,
      userImage: data?.userName ?? LikeEntity.defaultUserImage,
    );
  }
}
