import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class CommentsBloc extends BaseBloc<CommentsEvent, CommentsState> {
  CommentsBloc(this._getCommentsUseCase, this._addCommentUseCase)
      : super(CommentsState()) {
    on<CommentsPageInitiated>(
      _onCommentsPageInitiated,
      transformer: log(),
    );

    on<CommentsLoadMore>(
      _onCommentsLoadMore,
      transformer: log(),
    );

    on<CommentsPageRefreshed>(
      _onCommentsPageRefreshed,
      transformer: log(),
    );

    on<CommentContentTextFieldChanged>(
      _onCommentContentTextFieldChanged,
      transformer: distinct(),
    );

    on<AddCommentButtonPressed>(
      _onAddCommentButtonPressed,
      transformer: log(),
    );
  }
  final GetCommentsUseCase _getCommentsUseCase;
  final AddCommentUseCase _addCommentUseCase;

  FutureOr<void> _onCommentsPageInitiated(
      CommentsPageInitiated event, Emitter<CommentsState> emit) async {
    await _getComments(
      emit: emit,
      isInitialLoad: true,
      postId: event.postId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onCommentsLoadMore(
      CommentsLoadMore event, Emitter<CommentsState> emit) async {
    await _getComments(emit: emit, isInitialLoad: false, postId: event.postId);
  }

  FutureOr<void> _onCommentsPageRefreshed(
      CommentsPageRefreshed event, Emitter<CommentsState> emit) async {
    await _getComments(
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

  Future<void> _getComments({
    required Emitter<CommentsState> emit,
    required bool isInitialLoad,
    required String postId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(exception: null));
        final output = await _getCommentsUseCase.execute(
            GetCommentsInput(postId: postId), isInitialLoad);
        emit(state.copyWith(comments: output));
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

  void _onCommentContentTextFieldChanged(
      CommentContentTextFieldChanged event, Emitter<CommentsState> emit) {
    emit(state.copyWith(
      commentContent: event.commentContent,
    ));
  }

  FutureOr<void> _onAddCommentButtonPressed(
      AddCommentButtonPressed event, Emitter<CommentsState> emit) {
    return runBlocCatching(
      action: () async {
        await _addCommentUseCase.execute(AddCommentInput(
          postId: event.postId,
          content: state.commentContent,
        ));
        emit(state.copyWith(commentContent: ''));
        add(CommentsPageInitiated(postId: event.postId));
      },
      handleError: true,
      handleLoading: false,
      doOnError: (e) async {
        emit(state.copyWith(exception: e));
      },
    );
  }
}
