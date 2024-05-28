import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EventsDetailsBloc
    extends BaseBloc<EventsDetailsEvent, EventsDetailsState> {
  EventsDetailsBloc(this._getEventsDetailsUseCase)
      : super(EventsDetailsState()) {
    on<EventsDetailsPageInitiated>(
      _onEventsDetailsPageInitiated,
      transformer: log(),
    );

    on<EventAttendeesLoadMore>(
      _onEventsLoadMore,
      transformer: log(),
    );
  }
  final GetEventAttendeesByIdUseCase _getEventsDetailsUseCase;

  FutureOr<void> _onEventsDetailsPageInitiated(EventsDetailsPageInitiated event,
      Emitter<EventsDetailsState> emit) async {
    await _getEventss(
      emit: emit,
      isInitialLoad: true,
      eventId: event.eventId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onEventsLoadMore(
      EventAttendeesLoadMore event, Emitter<EventsDetailsState> emit) async {
    await _getEventss(emit: emit, isInitialLoad: false, eventId: event.eventId);
  }

  Future<void> _getEventss({
    required Emitter<EventsDetailsState> emit,
    required bool isInitialLoad,
    required String eventId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadEventAttendeesException: null));
        final output = await _getEventsDetailsUseCase.execute(
            GetEventAttendeesByIdInput(eventId: eventId), isInitialLoad);
        emit(state.copyWith(eventAttendees: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadEventAttendeesException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
