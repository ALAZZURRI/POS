import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/community_entity.dart';
import '../repository/communities_repository.dart';

part 'get_communities_list_by_id_use_case.freezed.dart';

@Injectable()
class GetCommunitiesListByIdUseCase
    extends BaseLoadMoreUseCase<GetCommunitiesListByIdInput, CommunityEntity> {
  GetCommunitiesListByIdUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<PagedList<CommunityEntity>> buildUseCase(
      GetCommunitiesListByIdInput input) {
    return _repository.getMyCommunitiesList(
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetCommunitiesListByIdInput extends BaseInput
    with _$GetCommunitiesListByIdInput {
  const factory GetCommunitiesListByIdInput() = _GetCommunitiesListByIdInput;
}
