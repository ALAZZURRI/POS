import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/post_entity.dart';
import '../repository/posts_repository.dart';

part 'get_posts_list_use_case.freezed.dart';

@Injectable()
class GetPostsListUseCase
    extends BaseLoadMoreUseCase<GetPostsInput, PostEntity> {
  GetPostsListUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final PostsRepository _repository;

  @protected
  @override
  Future<PagedList<PostEntity>> buildUseCase(GetPostsInput input) {
    return _repository.getPostsList(
      page: page,
      limit: 10,
    );
  }
}

@freezed
class GetPostsInput extends BaseInput with _$GetPostsInput {
  const factory GetPostsInput() = _GetPostsInput;
}
