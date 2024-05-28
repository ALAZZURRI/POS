import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';
import '../../base/usecase/future/base_future_use_case.dart';
import '../../base/usecase/io/base_input.dart';

part 'get_upcoming_events_use_case.freezed.dart';

@Injectable()
class GetUpcomingEventsListUseCase extends BaseFutureUseCase<
    GetUpcomingEventsListInput, GetUpcomingEventsListOutput> {
  GetUpcomingEventsListUseCase(this._repository);

  final EventsRepository _repository;

  @protected
  @override
  Future<GetUpcomingEventsListOutput> buildUseCase(
      GetUpcomingEventsListInput input) async {
    final events = await _repository.getUpComingEventList();

    return GetUpcomingEventsListOutput(events: events);
  }
}

@freezed
class GetUpcomingEventsListInput extends BaseInput
    with _$GetUpcomingEventsListInput {
  const factory GetUpcomingEventsListInput() = _GetUpcomingEventsListInput;
}

@freezed
class GetUpcomingEventsListOutput extends BaseOutput
    with _$GetUpcomingEventsListOutput {
  const GetUpcomingEventsListOutput._();

  const factory GetUpcomingEventsListOutput(
      {@Default([]) List<EventEntity> events}) = _GetUpcomingEventsListOutput;
}
