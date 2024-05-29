import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'leave_from_event_use_case.freezed.dart';

@Injectable()
class LeaveFromEventUseCase
    extends BaseFutureUseCase<LeaveFromEventInput, LeaveFromEventOutput> {
  const LeaveFromEventUseCase(this._repository);

  final EventsRepository _repository;

  @protected
  @override
  Future<LeaveFromEventOutput> buildUseCase(LeaveFromEventInput input) async {
    await _repository.leaveFromEvent(eventId: input.eventId);
    return const LeaveFromEventOutput();
  }
}

@freezed
class LeaveFromEventInput extends BaseInput with _$LeaveFromEventInput {
  const factory LeaveFromEventInput({
    required String eventId,
  }) = _LeaveFromEventInput;
}

@freezed
class LeaveFromEventOutput extends BaseOutput with _$LeaveFromEventOutput {
  const LeaveFromEventOutput._();

  const factory LeaveFromEventOutput() = _LeaveFromEventOutput;
}
