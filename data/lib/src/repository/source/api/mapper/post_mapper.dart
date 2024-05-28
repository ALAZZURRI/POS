import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../posts/models/remote_post_model.dart';

@Injectable()
class PostsDataMapper extends BaseDataMapper<RemotePostModel, PostEntity> {
  PostsDataMapper();

  @override
  PostEntity mapToEntity(RemotePostModel? data) {
    return PostEntity(
      postID: data?.postID ?? PostEntity.defaultId,
      content: data?.content ?? PostEntity.defaultContent,
      image: data?.image ?? PostEntity.defaultImage,
      userId: data?.userId ?? PostEntity.defaultUserId,
      userName: data?.userName ?? PostEntity.defaultUserName,
      privacySetting: data?.privacySetting ?? PostEntity.defaultPrivacySetting,
      numberOfLikes: data?.numberOfLikes ?? PostEntity.defaultNumberOfLikes,
      numberOfComments:
          data?.numberOfComments ?? PostEntity.defaultNumberOfComments,
      location: data?.location ?? PostEntity.defaulLocation,
      userImage: data?.userImage ?? PostEntity.defaultUserImage,
      createdAt: data?.createdAt ?? DateTime.now(),
      isLikedByCurrentUser:
          data?.isLikedByCurrentUser ?? PostEntity.defaultIsLikedByCurrentUser,
    );
  }
}
