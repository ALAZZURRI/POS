import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class MyCommunitiesBloc
    extends BaseBloc<MyCommunitiesEvent, MyCommunitiesState> {
  MyCommunitiesBloc(this._getCommunitiesListByIdUseCase)
      : super(MyCommunitiesState()) {
    on<MyCommunitiesPageInitiated>(
      _onMyCommunitiesPageInitiated,
      transformer: log(),
    );

    on<MyCommunitiesLoadMore>(
      _onMyCommunitiesLoadMore,
      transformer: log(),
    );

    on<MyCommunitiesPageRefreshed>(
      _onMyCommunitiesPageRefreshed,
      transformer: log(),
    );
  }
  final GetCommunitiesListByIdUseCase _getCommunitiesListByIdUseCase;

  FutureOr<void> _onMyCommunitiesPageInitiated(MyCommunitiesPageInitiated event,
      Emitter<MyCommunitiesState> emit) async {
    await _myGetCommunitiess(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onMyCommunitiesLoadMore(
      MyCommunitiesLoadMore event, Emitter<MyCommunitiesState> emit) async {
    await _myGetCommunitiess(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onMyCommunitiesPageRefreshed(MyCommunitiesPageRefreshed event,
      Emitter<MyCommunitiesState> emit) async {
    await _myGetCommunitiess(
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

  Future<void> _myGetCommunitiess({
    required Emitter<MyCommunitiesState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadMyCommunitiessException: null));
        final output = await _getCommunitiesListByIdUseCase.execute(
            const GetCommunitiesListByIdInput(), isInitialLoad);
        emit(state.copyWith(communities: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadMyCommunitiessException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
