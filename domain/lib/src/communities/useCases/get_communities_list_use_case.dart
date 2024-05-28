import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/community_entity.dart';
import '../repository/communities_repository.dart';

part 'get_communities_list_use_case.freezed.dart';

@Injectable()
class GetCommunitiesListUseCase
    extends BaseLoadMoreUseCase<GetCommunitiesInput, CommunityEntity> {
  GetCommunitiesListUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<PagedList<CommunityEntity>> buildUseCase(GetCommunitiesInput input) {
    return _repository.getCommunitiesList(
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetCommunitiesInput extends BaseInput with _$GetCommunitiesInput {
  const factory GetCommunitiesInput() = _GetCommunitiesInput;
}
