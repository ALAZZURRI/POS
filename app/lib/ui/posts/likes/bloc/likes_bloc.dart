import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class LikesBloc extends BaseBloc<LikesEvent, LikesState> {
  LikesBloc(this._getLikesUseCase) : super(LikesState()) {
    on<LikesPageInitiated>(
      _onLikesPageInitiated,
      transformer: log(),
    );

    on<LikesLoadMore>(
      _onLikesLoadMore,
      transformer: log(),
    );

    on<LikesPageRefreshed>(
      _onLikesPageRefreshed,
      transformer: log(),
    );
  }
  final GetLikesUseCase _getLikesUseCase;

  FutureOr<void> _onLikesPageInitiated(
      LikesPageInitiated event, Emitter<LikesState> emit) async {
    await _getLikes(
      emit: emit,
      isInitialLoad: true,
      postId: event.postId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onLikesLoadMore(
      LikesLoadMore event, Emitter<LikesState> emit) async {
    await _getLikes(
      emit: emit,
      isInitialLoad: false,
      postId: event.postId
    );
  }

  FutureOr<void> _onLikesPageRefreshed(
      LikesPageRefreshed event, Emitter<LikesState> emit) async {
    await _getLikes(
      emit: emit,
      isInitialLoad: true,
      postId: event.postId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async {
        emit(state.copyWith(isShimmerLoading: false));

        if (!event.completer.isCompleted) {
          event.completer.complete();
        }
      },
    );
  }

  Future<void> _getLikes({
    required Emitter<LikesState> emit,
    required bool isInitialLoad,
    required String postId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadLikesException: null));
        final output = await _getLikesUseCase.execute(
             GetLikesInput(postId: postId), isInitialLoad);
        emit(state.copyWith(likes: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadLikesException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
