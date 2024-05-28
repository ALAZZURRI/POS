import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'enroll_event_use_case.freezed.dart';

@Injectable()
class EnrollEventUseCase
    extends BaseFutureUseCase<EnrollEventInput, EnrollEventOutput> {
  const EnrollEventUseCase(this._repository);

  final EventsRepository _repository;

  @protected
  @override
  Future<EnrollEventOutput> buildUseCase(EnrollEventInput input) async {
    await _repository.enrollEvent(eventId: input.eventId);
    return const EnrollEventOutput();
  }
}

@freezed
class EnrollEventInput extends BaseInput with _$EnrollEventInput {
  const factory EnrollEventInput({
    required String eventId,
  }) = _EnrollEventInput;
}

@freezed
class EnrollEventOutput extends BaseOutput with _$EnrollEventOutput {
  const EnrollEventOutput._();

  const factory EnrollEventOutput() = _EnrollEventOutput;
}
