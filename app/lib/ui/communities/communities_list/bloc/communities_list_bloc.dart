import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class CommunitiesListBloc
    extends BaseBloc<CommunitiesListEvent, CommunitiesListState> {
  CommunitiesListBloc(this._getCommunitiesListUseCase)
      : super(CommunitiesListState()) {
    on<CommunitiesListPageInitiated>(
      _onCommunitiesListPageInitiated,
      transformer: log(),
    );

    on<CommunitiesLoadMore>(
      _onCommunitiesLoadMore,
      transformer: log(),
    );

    on<CommunitiesListPageRefreshed>(
      _onCommunitiesListPageRefreshed,
      transformer: log(),
    );
  }
  final GetCommunitiesListUseCase _getCommunitiesListUseCase;

  FutureOr<void> _onCommunitiesListPageInitiated(
      CommunitiesListPageInitiated event,
      Emitter<CommunitiesListState> emit) async {
    await _getCommunitiess(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onCommunitiesLoadMore(
      CommunitiesLoadMore event, Emitter<CommunitiesListState> emit) async {
    await _getCommunitiess(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onCommunitiesListPageRefreshed(
      CommunitiesListPageRefreshed event,
      Emitter<CommunitiesListState> emit) async {
    await _getCommunitiess(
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

  Future<void> _getCommunitiess({
    required Emitter<CommunitiesListState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadCommunitiessException: null));
        final output = await _getCommunitiesListUseCase.execute(
            const GetCommunitiesInput(), isInitialLoad);
        emit(state.copyWith(communities: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadCommunitiessException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
