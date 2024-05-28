import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'leave_from_community_use_case.freezed.dart';

@Injectable()
class LeaveFromCommunityUseCase extends BaseFutureUseCase<
    LeaveFromCommunityInput, LeaveFromCommunityOutput> {
  const LeaveFromCommunityUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<LeaveFromCommunityOutput> buildUseCase(
      LeaveFromCommunityInput input) async {
    await _repository.leaveFromCommunity(
        communityId: input.communityId, userId: input.userId);

    return const LeaveFromCommunityOutput();
  }
}

@freezed
class LeaveFromCommunityInput extends BaseInput
    with _$LeaveFromCommunityInput {
  const factory LeaveFromCommunityInput({
    required String communityId,
    required String userId,
  }) = _LeaveFromCommunityInput;
}

@freezed
class LeaveFromCommunityOutput extends BaseOutput
    with _$LeaveFromCommunityOutput {
  const LeaveFromCommunityOutput._();

  const factory LeaveFromCommunityOutput() =
      _LeaveFromCommunityOutput;
}
