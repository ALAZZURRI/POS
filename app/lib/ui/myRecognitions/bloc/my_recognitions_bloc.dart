import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class MyRecognitionsBloc
    extends BaseBloc<MyRecognitionsEvent, MyRecognitionsState> {
  MyRecognitionsBloc(this._getMyRecognitionsListUseCase)
      : super(MyRecognitionsState()) {
    on<MyRecognitionsPageInitiated>(
      _onMyRecognitionsPageInitiated,
      transformer: log(),
    );

    on<MyRecognitionsLoadMore>(
      _onEventsLoadMore,
      transformer: log(),
    );

    on<MyRecognitionsPageRefreshed>(
      _onMyRecognitionsPageRefreshed,
      transformer: log(),
    );
  }
  final GetMyRecognitionsListUseCase _getMyRecognitionsListUseCase;

  FutureOr<void> _onMyRecognitionsPageInitiated(
      MyRecognitionsPageInitiated event,
      Emitter<MyRecognitionsState> emit) async {
    await _myRecognitions(
      emit: emit,
      isInitialLoad: true,
      userId: event.userId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onMyRecognitionsPageRefreshed(
      MyRecognitionsPageRefreshed event,
      Emitter<MyRecognitionsState> emit) async {
    await _myRecognitions(
      emit: emit,
      isInitialLoad: true,
      userId: event.userId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async {
        emit(state.copyWith(isShimmerLoading: false));

        if (!event.completer.isCompleted) {
          event.completer.complete();
        }
      },
    );
  }

  FutureOr<void> _onEventsLoadMore(
      MyRecognitionsLoadMore event, Emitter<MyRecognitionsState> emit) async {
    await _myRecognitions(
        emit: emit, isInitialLoad: false, userId: event.userId);
  }

  Future<void> _myRecognitions({
    required Emitter<MyRecognitionsState> emit,
    required bool isInitialLoad,
    required String userId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(exception: null));
        final output = await _getMyRecognitionsListUseCase.execute(
            GetMyRecognitionsListUseInput(userId: userId), isInitialLoad);
        emit(state.copyWith(recognitionsList: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(exception: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
