import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'events_list_state.freezed.dart';

@freezed
class EventsListState extends BaseBlocState with _$EventsListState {
  factory EventsListState({
    @Default(LoadMoreOutput<EventEntity>(data: <EventEntity>[]))
    LoadMoreOutput<EventEntity> events,
    @Default(false) bool isShimmerLoading,
    AppException? loadEventsException,
    AppException? actionEventException,
  }) = _EventsListState;
}
