import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_comments_use_case.freezed.dart';

@Injectable()
class GetCommentsUseCase
    extends BaseLoadMoreUseCase<GetCommentsInput, CommentEntity> {
  GetCommentsUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final PostsRepository _repository;

  @protected
  @override
  Future<PagedList<CommentEntity>> buildUseCase(GetCommentsInput input) {
    return _repository.getComments(
      postId: input.postId,
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetCommentsInput extends BaseInput with _$GetCommentsInput {
  const factory GetCommentsInput({@Default('') String postId}) =
      _GetCommentsInput;
}
