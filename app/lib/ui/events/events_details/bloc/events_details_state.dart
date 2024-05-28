import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../../../base/bloc/base_bloc_state.dart';

part 'events_details_state.freezed.dart';



@freezed
class EventsDetailsState extends BaseBlocState with _$EventsDetailsState {
  factory EventsDetailsState({
    @Default(LoadMoreOutput<EventAttendeesEntity>(data: <EventAttendeesEntity>[]))
    LoadMoreOutput<EventAttendeesEntity> eventAttendees,
    @Default(false) bool isShimmerLoading,
    AppException? loadEventAttendeesException,
  }) = _EventsDetailsState;
}
