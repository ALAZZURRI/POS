import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'change_community_status_use_case.freezed.dart';

@Injectable()
class ChangeCommunityStatusUseCase
    extends BaseFutureUseCase<ChangeCommunityInput, ChangeCommunityOutput> {
  const ChangeCommunityStatusUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<ChangeCommunityOutput> buildUseCase(ChangeCommunityInput input) async {
    await _repository.changeCommunitystatus(
      id: input.id,state: input.state
    );

    return const ChangeCommunityOutput();
  }
}

@freezed
class ChangeCommunityInput extends BaseInput with _$ChangeCommunityInput {
  const factory ChangeCommunityInput({
    required String id,
    required int state,

  }) = _ChangeCommunityInput;
}

@freezed
class ChangeCommunityOutput extends BaseOutput with _$ChangeCommunityOutput {
  const ChangeCommunityOutput._();

  const factory ChangeCommunityOutput() = _ChangeCommunityOutput;
}
