import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'my_events_list_event.freezed.dart';

abstract class MyEventsListEvent extends BaseBlocEvent {
  const MyEventsListEvent();
}

@freezed
class EventsListPageInitiated extends MyEventsListEvent
    with _$EventsListPageInitiated {
  const factory EventsListPageInitiated() = _EventsListPageInitiated;
}

@freezed
class EventsListPageRefreshed extends MyEventsListEvent
    with _$EventsListPageRefreshed {
  const factory EventsListPageRefreshed({
    required Completer<void> completer,
  }) = _EventsListPageRefreshed;
}

@freezed
class LeaveFromEventButtonPressed extends MyEventsListEvent
    with _$LeaveFromEventButtonPressed {
  const factory LeaveFromEventButtonPressed({
    @Default('') String eventId,
  }) = _LeaveFromEventButtonPressed;
}

@freezed
class EventsLoadMore extends MyEventsListEvent with _$EventsLoadMore {
  const factory EventsLoadMore() = _EventsLoadMore;
}
