import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_owner_requests_community_use_case.freezed.dart';

@Injectable()
class GetOwnerRequestsCommunityUseCase
    extends BaseLoadMoreUseCase<GetOwnerRequestsInput, RequestsCommunityEntity> {
  GetOwnerRequestsCommunityUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<PagedList<RequestsCommunityEntity>> buildUseCase(
      GetOwnerRequestsInput input) {
    return _repository.getOwnerRequestsCommunity(
        page: page, limit: PagingConstants.itemsPerPage, userId: input.userId);
  }
}

@freezed
class GetOwnerRequestsInput extends BaseInput with _$GetOwnerRequestsInput {
  const factory GetOwnerRequestsInput({@Default('') String userId}) =
      _GetOwnerRequestsInput;
}
