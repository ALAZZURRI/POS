import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_my_requests_community_use_case.freezed.dart';

@Injectable()
class GetMyRequestsCommunityUseCase
    extends BaseLoadMoreUseCase<MyRequestsCommunityInput, RequestsCommunityEntity> {
  GetMyRequestsCommunityUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<PagedList<RequestsCommunityEntity>> buildUseCase(
      MyRequestsCommunityInput input) {
    return _repository.getMyRequestsCommunity(
        page: page, limit: PagingConstants.itemsPerPage, userId: input.userId);
  }
}

@freezed
class MyRequestsCommunityInput extends BaseInput with _$MyRequestsCommunityInput {
  const factory MyRequestsCommunityInput({@Default('') String userId}) =
      _MyRequestsCommunityInput;
}
