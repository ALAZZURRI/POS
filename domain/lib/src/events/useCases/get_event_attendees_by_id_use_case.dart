import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../base/entity/paged_list.dart';
import '../../base/usecase/future/base_load_more_use_case.dart';
import '../../base/usecase/io/base_input.dart';
import '../entities/event_attendees_entity.dart';
import '../repository/events_repository.dart';

part 'get_event_attendees_by_id_use_case.freezed.dart';

@Injectable()
class GetEventAttendeesByIdUseCase extends BaseLoadMoreUseCase<
    GetEventAttendeesByIdInput, EventAttendeesEntity> {
  GetEventAttendeesByIdUseCase(this._repository)
      : super(initPage: PagingConstants.initialPage);

  final EventsRepository _repository;

  @protected
  @override
  Future<PagedList<EventAttendeesEntity>> buildUseCase(
      GetEventAttendeesByIdInput input) {
    return _repository.getEventAttendeesById(
      eventId: input.eventId,
      page: page,
      limit: PagingConstants.itemsPerPage,
    );
  }
}

@freezed
class GetEventAttendeesByIdInput extends BaseInput
    with _$GetEventAttendeesByIdInput {
  const factory GetEventAttendeesByIdInput({required String eventId}) =
      _GetEventAttendeesByIdInput;
}
