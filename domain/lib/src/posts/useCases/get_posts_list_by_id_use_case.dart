import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/post_entity.dart';
import '../repository/posts_repository.dart';

part 'get_posts_list_by_id_use_case.freezed.dart';

@Injectable()
class GetPostsListByIdUseCase
    extends BaseLoadMoreUseCase<GetPostsListByIdInput, PostEntity> {
  GetPostsListByIdUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final PostsRepository _repository;

  @protected
  @override
  Future<PagedList<PostEntity>> buildUseCase(GetPostsListByIdInput input) {
    return _repository.getPostsListById(
      userId: input.id,
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetPostsListByIdInput extends BaseInput with _$GetPostsListByIdInput {
  const factory GetPostsListByIdInput({@Default('') String id}) =
      _GetPostsListByIdInput;
}
