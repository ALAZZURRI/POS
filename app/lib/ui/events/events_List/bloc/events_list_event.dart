import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'events_list_event.freezed.dart';

abstract class EventsListEvent extends BaseBlocEvent {
  const EventsListEvent();
}

@freezed
class EventsListPageInitiated extends EventsListEvent
    with _$EventsListPageInitiated {
  const factory EventsListPageInitiated() = _EventsListPageInitiated;
}

@freezed
class EventsListPageRefreshed extends EventsListEvent
    with _$EventsListPageRefreshed {
  const factory EventsListPageRefreshed({
    required Completer<void> completer,
  }) = _EventsListPageRefreshed;
}

@freezed
class EnrollEventButtonPressed extends EventsListEvent
    with _$EnrollEventButtonPressed {
  const factory EnrollEventButtonPressed({
    @Default('') String eventId,
  }) = _EnrollEventButtonPressed;
}

@freezed
class LeaveFromEventButtonPressed extends EventsListEvent
    with _$LeaveFromEventButtonPressed {
  const factory LeaveFromEventButtonPressed({
    @Default('') String eventId,
  }) = _LeaveFromEventButtonPressed;
}

@freezed
class EventsLoadMore extends EventsListEvent with _$EventsLoadMore {
  const factory EventsLoadMore() = _EventsLoadMore;
}
