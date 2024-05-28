import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'cancel_join_request_use_case.freezed.dart';

@Injectable()
class CancelJoinRequestUseCase
    extends BaseFutureUseCase<CancelJoinRequestInput, CancelJoinRequestOutput> {
  const CancelJoinRequestUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<CancelJoinRequestOutput> buildUseCase(
      CancelJoinRequestInput input) async {
    await _repository.cancelJoinRequest(requestId: input.requestId);

    return const CancelJoinRequestOutput();
  }
}

@freezed
class CancelJoinRequestInput extends BaseInput with _$CancelJoinRequestInput {
  const factory CancelJoinRequestInput({
    required String requestId,
  }) = _CancelJoinRequestInput;
}

@freezed
class CancelJoinRequestOutput extends BaseOutput
    with _$CancelJoinRequestOutput {
  const CancelJoinRequestOutput._();

  const factory CancelJoinRequestOutput() = _CancelJoinRequestOutput;
}
