import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EventsListBloc extends BaseBloc<EventsListEvent, EventsListState> {
  EventsListBloc(this._getEventsListUseCase, this._enrollEventUseCase,
      this._leaveFromEventUseCase)
      : super(EventsListState()) {
    on<EventsListPageInitiated>(
      _onEventsListPageInitiated,
      transformer: log(),
    );

    on<EventsLoadMore>(
      _onEventsLoadMore,
      transformer: log(),
    );

    on<EnrollEventButtonPressed>(
      _onEnrollEventButtonPressed,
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
  final GetEventsListUseCase _getEventsListUseCase;
  final LeaveFromEventUseCase _leaveFromEventUseCase;
  final EnrollEventUseCase _enrollEventUseCase;

  FutureOr<void> _onEventsListPageInitiated(
      EventsListPageInitiated event, Emitter<EventsListState> emit) async {
    await _getEvents(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onEventsLoadMore(
      EventsLoadMore event, Emitter<EventsListState> emit) async {
    await _getEvents(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onEnrollEventButtonPressed(
      EnrollEventButtonPressed event, Emitter<EventsListState> emit) async {
    return runBlocCatching(
      action: () async {
        await _enrollEventUseCase
            .execute(EnrollEventInput(eventId: event.eventId));

        emit(state.copyWith(isShimmerLoading: false));

        final post = state.events.data
            .firstWhere((element) => element.eventId == event.eventId);

        // Create a new updated post
        final updatedPost = post.copyWith(
            isEnroledEvent: true); // Assuming `likes` is the field to update

        // Create a new list with the updated post
        final updatedPosts = state.events.data.map((element) {
          return element.eventId == event.eventId ? updatedPost : element;
        }).toList();
        
        // Emit the new state with the updated posts list
        emit(state.copyWith(
            events: LoadMoreOutput(
                data:
                    updatedPosts))); // Assuming `Data` is the wrapper class for posts

        // await navigator.showDialog(
        //   AppPopupInfo.successDialog(
        //     title: S.current.event_enrolled_title,
        //     message: S.current.event_enrolled_desc,
        //     onPositiveButtonPressed: Func0(() async {
        //       await navigator.pop();
        //       add(const EventsListPageInitiated());
        //     }),
        //     onNeutralButtonPressed: Func0(() async {}),
        //   ),
        // );
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionEventException: e));
      },
    );
  }

  FutureOr<void> _onLeaveFromEventButtonPressed(
      LeaveFromEventButtonPressed event, Emitter<EventsListState> emit) async {
    return runBlocCatching(
      action: () async {
        await _leaveFromEventUseCase
            .execute(LeaveFromEventInput(eventId: event.eventId));
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionEventException: e));
      },
    );
  }

  FutureOr<void> _onEventsListPageRefreshed(
      EventsListPageRefreshed event, Emitter<EventsListState> emit) async {
    await _getEvents(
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

  Future<void> _getEvents({
    required Emitter<EventsListState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadEventsException: null));
        final output = await _getEventsListUseCase.execute(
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
