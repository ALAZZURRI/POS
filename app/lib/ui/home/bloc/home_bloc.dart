import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';

@Injectable()
class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  HomeBloc(this._getUpcomingEventsdUseCase, this._getPostsListUseCase,
      this._getProfileUseCase, this._addLikeUseCase)
      : super(HomeState()) {
    on<HomeContentPageInitiated>(
      _onHomeContentPageInitiated,
      transformer: log(),
    );

    on<PostsLoadMore>(
      _onPostsLoadMore,
      transformer: log(),
    );

    on<HomeContentPageRefreshed>(
      _onHomeContentPageRefreshed,
      transformer: log(),
    );
    on<AddLikeButtonHomePressed>(
      _onAddLikeButtonPressed,
      transformer: log(),
    );
  }
  final GetUpcomingEventsListUseCase _getUpcomingEventsdUseCase;

  final GetPostsListUseCase _getPostsListUseCase;

  final GetProfileUseCase _getProfileUseCase;
  final AddLikeUseCase _addLikeUseCase;

  FutureOr<void> _onHomeContentPageInitiated(
      HomeContentPageInitiated event, Emitter<HomeState> emit) async {
    await _getHomeData(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onPostsLoadMore(
      PostsLoadMore event, Emitter<HomeState> emit) async {
    await _getHomeData(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onHomeContentPageRefreshed(
      HomeContentPageRefreshed event, Emitter<HomeState> emit) async {
    await _getHomeData(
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

  FutureOr<void> _onAddLikeButtonPressed(
      AddLikeButtonHomePressed event, Emitter<HomeState> emit) {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(isShimmerLoading: true));
        await _addLikeUseCase.execute(AddLikeInput(postId: event.postId));

        final post = state.posts.data
            .firstWhere((element) => element.postID == event.postId);

        // Create a new updated post
        final updatedPost = post.copyWith(
            numberOfLikes: 100); // Assuming `likes` is the field to update

        // Create a new list with the updated post
        final updatedPosts = state.posts.data.map((element) {
          return element.postID == event.postId ? updatedPost : element;
        }).toList();
        emit(state.copyWith(isShimmerLoading: false));
        // Emit the new state with the updated posts list
        emit(state.copyWith(
            posts: LoadMoreOutput(
                data:
                    updatedPosts))); // Assuming `Data` is the wrapper class for posts
      },
      handleError: false,
      doOnError: (e) async {
        emit(state.copyWith(loadHomeException: e));
      },
    );
  }

  Future<void> _getHomeData({
    required Emitter<HomeState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadHomeException: null));
        final upcomingEvents = await _getUpcomingEventsdUseCase
            .execute(const GetUpcomingEventsListInput());
        final posts = await _getPostsListUseCase.execute(
            const GetPostsInput(), isInitialLoad);

        final userProfileOutput = await _getProfileUseCase
            .execute(const GetProfileInput(id: '', isMyProfile: true));

        emit(state.copyWith(
            upComingEvents: upcomingEvents.events,
            posts: posts,
            showEmpty: false,
            userProfileImage: userProfileOutput.profile!.avatar));
      },
      doOnError: (e) async {
        emit(state.copyWith(showEmpty: true));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
