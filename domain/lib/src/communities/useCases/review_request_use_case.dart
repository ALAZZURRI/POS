import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'review_request_use_case.freezed.dart';

@Injectable()
class ReviewRequestUseCase extends BaseFutureUseCase<
    ReviewRequestInput, ReviewRequestOutput> {
  const ReviewRequestUseCase(this._repository);

  final CommunitiesRepository _repository;

  @protected
  @override
  Future<ReviewRequestOutput> buildUseCase(
      ReviewRequestInput input) async {
    await _repository.reviewRequest(
        requestId: input.requestId, requestStatus : input.requestStatus );

    return const ReviewRequestOutput();
  }
}

@freezed
class ReviewRequestInput extends BaseInput
    with _$ReviewRequestInput {
  const factory ReviewRequestInput({
    required String requestId,
    required int requestStatus,
  }) = _ReviewRequestInput;
}

@freezed
class ReviewRequestOutput extends BaseOutput
    with _$ReviewRequestOutput {
  const ReviewRequestOutput._();

  const factory ReviewRequestOutput() =
      _ReviewRequestOutput;
}
