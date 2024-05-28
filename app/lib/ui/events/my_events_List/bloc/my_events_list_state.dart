import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'my_events_list_state.freezed.dart';

@freezed
class MyEventsListState extends BaseBlocState with _$MyEventsListState {
  factory MyEventsListState({
    @Default(LoadMoreOutput<EventEntity>(data: <EventEntity>[]))
    LoadMoreOutput<EventEntity> events,
    @Default(false) bool isShimmerLoading,
    AppException? loadEventsException,
    AppException? actionEventException,
  }) = _MyEventsListState;
}
