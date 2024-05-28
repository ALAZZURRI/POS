import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'events_details_event.freezed.dart';

abstract class EventsDetailsEvent extends BaseBlocEvent {
  const EventsDetailsEvent();
}

@freezed
class EventsDetailsPageInitiated extends EventsDetailsEvent
    with _$EventsDetailsPageInitiated {
  const factory EventsDetailsPageInitiated({required String eventId}) =
      _EventsDetailsPageInitiated;
}

@freezed
class EventAttendeesLoadMore extends EventsDetailsEvent
    with _$EventAttendeesLoadMore {
  const factory EventAttendeesLoadMore({required String eventId}) =
      _EventAttendeesLoadMore;
}
