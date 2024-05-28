import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class PostDetailsBloc extends BaseBloc<PostDetailsEvent, PostDetailsState> {
  PostDetailsBloc(
      this._getCommentsUseCase, this._addCommentUseCase, this._addLikeUseCase)
      : super(PostDetailsState()) {
    on<PostDetailsPageInitiated>(
      _onPostDetailsPageInitiated,
      transformer: log(),
    );

    on<PostDetailsLoadMore>(
      _onPostDetailsLoadMore,
      transformer: log(),
    );

    on<PostDetailsPageRefreshed>(
      _onPostDetailsPageRefreshed,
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

    on<AddLikeButtonPressed>(
      _onAddLikeButtonPressed,
      transformer: log(),
    );
  }
  final GetCommentsUseCase _getCommentsUseCase;
  final AddCommentUseCase _addCommentUseCase;
  final AddLikeUseCase _addLikeUseCase;

  FutureOr<void> _onPostDetailsPageInitiated(
      PostDetailsPageInitiated event, Emitter<PostDetailsState> emit) async {
    await _getPostDetails(
      emit: emit,
      isInitialLoad: true,
      postId: event.postId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onPostDetailsLoadMore(
      PostDetailsLoadMore event, Emitter<PostDetailsState> emit) async {
    await _getPostDetails(
        emit: emit, isInitialLoad: false, postId: event.postId);
  }

  FutureOr<void> _onPostDetailsPageRefreshed(
      PostDetailsPageRefreshed event, Emitter<PostDetailsState> emit) async {
    await _getPostDetails(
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

  Future<void> _getPostDetails({
    required Emitter<PostDetailsState> emit,
    required bool isInitialLoad,
    required String postId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadCommentsException: null));
        final output = await _getCommentsUseCase.execute(
            GetCommentsInput(postId: postId), isInitialLoad);
        emit(state.copyWith(comments: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadCommentsException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }

  void _onCommentContentTextFieldChanged(
      CommentContentTextFieldChanged event, Emitter<PostDetailsState> emit) {
    emit(state.copyWith(
      commentContent: event.commentContent,
    ));
  }

  FutureOr<void> _onAddCommentButtonPressed(
      AddCommentButtonPressed event, Emitter<PostDetailsState> emit) {
    return runBlocCatching(
      action: () async {
        await _addCommentUseCase.execute(AddCommentInput(
          postId: event.postId,
          content: state.commentContent,
        ));
        await navigator.pop();
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionException: e));
      },
    );
  }

  FutureOr<void> _onAddLikeButtonPressed(
      AddLikeButtonPressed event, Emitter<PostDetailsState> emit) {
    return runBlocCatching(
      action: () async {
        await _addLikeUseCase.execute(AddLikeInput(postId: event.postId));
        await navigator.pop();
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionException: e));
      },
    );
  }
}
