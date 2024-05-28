import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class MyEventsListBloc extends BaseBloc<EventsListEvent, EventsListState> {
  MyEventsListBloc(this._getMyEventsListUseCase, this._leaveFromEventUseCase)
      : super(EventsListState()) {
    on<EventsListPageInitiated>(
      _onEventsListPageInitiated,
      transformer: log(),
    );

    on<EventsLoadMore>(
      _onEventsLoadMore,
      transformer: log(),
    );

    on<LeaveFromEventButtonPressed>(
      _onLeaveFromEventButtonPressed,
      transformer: log(),
    );

    on<EventsListPageRefreshed>(
      _onEventsListPageRefreshed,
      transformer: log(),
    );
  }
  final GetEventsListUseCase _getMyEventsListUseCase;
  final LeaveFromEventUseCase _leaveFromEventUseCase;

  FutureOr<void> _onEventsListPageInitiated(
      EventsListPageInitiated event, Emitter<EventsListState> emit) async {
    await _getMyEvents(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onEventsLoadMore(
      EventsLoadMore event, Emitter<EventsListState> emit) async {
    await _getMyEvents(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onLeaveFromEventButtonPressed(
      LeaveFromEventButtonPressed event, Emitter<EventsListState> emit) async {
    return runBlocCatching(
      action: () async {
        await _leaveFromEventUseCase.execute(LeaveFromEventInput(
          eventId: event.eventId,
        ));
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionEventException: e));
      },
    );
  }

  FutureOr<void> _onEventsListPageRefreshed(
      EventsListPageRefreshed event, Emitter<EventsListState> emit) async {
    await _getMyEvents(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async {
        emit(state.copyWith(isShimmerLoading: false));

        if (!event.completer.isCompleted) {
          event.completer.complete();
        }
      },
    );
  }

  Future<void> _getMyEvents({
    required Emitter<EventsListState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadEventsException: null));
        final output = await _getMyEventsListUseCase.execute(
            const GetEventsInput(), isInitialLoad);
        emit(state.copyWith(events: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadEventsException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
