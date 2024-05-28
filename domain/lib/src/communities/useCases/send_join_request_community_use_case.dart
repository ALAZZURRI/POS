import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'send_join_request_community_use_case.freezed.dart';

@Injectable()
class SendJoinRequestCommunityUseCase extends BaseFutureUseCase<
    SendJoinRequestCommunityInput, SendJoinRequestCommunityOutput> {
  const SendJoinRequestCommunityUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<SendJoinRequestCommunityOutput> buildUseCase(
      SendJoinRequestCommunityInput input) async {
    await _repository.sendJoinRequestCommunity(
        communityId: input.communityId);

    return const SendJoinRequestCommunityOutput();
  }
}

@freezed
class SendJoinRequestCommunityInput extends BaseInput
    with _$SendJoinRequestCommunityInput {
  const factory SendJoinRequestCommunityInput({
    required String communityId,
  }) = _SendJoinRequestCommunityInput;
}

@freezed
class SendJoinRequestCommunityOutput extends BaseOutput
    with _$SendJoinRequestCommunityOutput {
  const SendJoinRequestCommunityOutput._();

  const factory SendJoinRequestCommunityOutput() =
      _SendJoinRequestCommunityOutput;
}
