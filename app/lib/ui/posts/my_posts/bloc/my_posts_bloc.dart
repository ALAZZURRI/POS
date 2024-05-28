import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';

@Injectable()
class MyPostsListBloc extends BaseBloc<MyPostsListEvent, MyPostsListState> {
  MyPostsListBloc(this._getPostsListByIdUseCase, this._deletePostUseCase)
      : super(MyPostsListState()) {
    on<MyPostsListPageInitiated>(
      _onMyPostsListPageInitiated,
      transformer: log(),
    );

    on<MyPostsListLoadMore>(
      _onMyPostsListLoadMore,
      transformer: log(),
    );

    on<MyPostsListPageRefreshed>(
      _onMyPostsListPageRefreshed,
      transformer: log(),
    );

    on<DeletePostButtonPressed>(
      _onDeletePostButtonPressed,
      transformer: log(),
    );
  }
  final GetPostsListByIdUseCase _getPostsListByIdUseCase;
  final DeletePostUseCase _deletePostUseCase;

  FutureOr<void> _onMyPostsListPageInitiated(
      MyPostsListPageInitiated event, Emitter<MyPostsListState> emit) async {
    await _getMyPostsList(
      emit: emit,
      isInitialLoad: true,
      id: event.id,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onMyPostsListLoadMore(
      MyPostsListLoadMore event, Emitter<MyPostsListState> emit) async {
    await _getMyPostsList(emit: emit, isInitialLoad: false, id: event.id);
  }

  FutureOr<void> _onMyPostsListPageRefreshed(
      MyPostsListPageRefreshed event, Emitter<MyPostsListState> emit) async {
    await _getMyPostsList(
      emit: emit,
      isInitialLoad: true,
      id: event.id,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async {
        emit(state.copyWith(isShimmerLoading: false));

        if (!event.completer.isCompleted) {
          event.completer.complete();
        }
      },
    );
  }

  Future<void> _getMyPostsList({
    required Emitter<MyPostsListState> emit,
    required bool isInitialLoad,
    required String id,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadPostsException: null));
        final output = await _getPostsListByIdUseCase.execute(
            GetPostsListByIdInput(id: id), isInitialLoad);
        emit(state.copyWith(posts: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadPostsException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }

  FutureOr<void> _onDeletePostButtonPressed(
      DeletePostButtonPressed event, Emitter<MyPostsListState> emit) async {
    return runBlocCatching(
      action: () async {
        await _deletePostUseCase.execute(DeletePostInput(id: event.id));
        await navigator.showDialog(
          AppPopupInfo.successDialog(
            title: S.current.leave_lable,
            message: S.current.delete_community_desc,
            onPositiveButtonPressed: Func0(() async {
              await navigator.pop();
            }),
            onNeutralButtonPressed: Func0(() async {}),
          ),
        );
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionException: e));
      },
    );
  }
}
