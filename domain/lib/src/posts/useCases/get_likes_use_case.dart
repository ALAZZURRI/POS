import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_likes_use_case.freezed.dart';

@Injectable()
class GetLikesUseCase extends BaseLoadMoreUseCase<GetLikesInput, LikeEntity> {
  GetLikesUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final PostsRepository _repository;

  @protected
  @override
  Future<PagedList<LikeEntity>> buildUseCase(GetLikesInput input) {
    return _repository.getLikes(
      postId: input.postId,
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetLikesInput extends BaseInput with _$GetLikesInput {
  const factory GetLikesInput({@Default('') String postId}) = _GetLikesInput;
}
