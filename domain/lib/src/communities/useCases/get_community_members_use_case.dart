import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_community_members_use_case.freezed.dart';

@Injectable()
class GetCommunityMembersUseCase extends BaseLoadMoreUseCase<
    GetCommunityMembersInput, CommunityMembersEntity> {
  GetCommunityMembersUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<PagedList<CommunityMembersEntity>> buildUseCase(
      GetCommunityMembersInput input) {
    return _repository.getCommunityMembers(
        page: page,
        limit: PagingConstants.itemsPerPage,
        communityId: input.communityId);
  }
}

@freezed
class GetCommunityMembersInput extends BaseInput
    with _$GetCommunityMembersInput {
  const factory GetCommunityMembersInput({required String communityId}) =
      _GetCommunityMembersInput;
}
