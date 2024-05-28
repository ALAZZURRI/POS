import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../../posts/models/remote_comment_model.dart';

@Injectable()
class CommentDataMapper
    extends BaseDataMapper<RemoteCommentModel, CommentEntity> {
  CommentDataMapper();

  @override
  CommentEntity mapToEntity(RemoteCommentModel? data) {
    return CommentEntity(
      commentId: data?.commentId ?? CommentEntity.defaultCommentId,
      postId: data?.postId ?? CommentEntity.defaultPostId,
      content: data?.content ?? CommentEntity.defaultContent,
      userId: data?.userId ?? CommentEntity.defaultUserId,
      userName: data?.userName ?? CommentEntity.defaultUserName,
      userImage: data?.userImage ?? CommentEntity.defaultUserImage,
    );
  }
}
