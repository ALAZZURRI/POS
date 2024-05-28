import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';

@Injectable()
class MyRequestsCommunitiesBloc
    extends BaseBloc<MyRequestsCommunitiesEvent, MyRequestsCommunitiesState> {
  MyRequestsCommunitiesBloc(
      this._getMyRequestsCommunityUseCase, this._cancelJoinRequestUseCase)
      : super(MyRequestsCommunitiesState()) {
    on<MyRequestsCommunitiesPageInitiated>(
      _onMyRequestsCommunitiesPageInitiated,
      transformer: log(),
    );

    on<MyRequestsCommunitiesLoadMore>(
      _onMyRequestsCommunitiesLoadMore,
      transformer: log(),
    );

    on<MyRequestsCommunitiesPageRefreshed>(
      _onMyRequestsCommunitiesPageRefreshed,
      transformer: log(),
    );

    on<CancelJoinRequestButtonPressed>(
      _onCancelJoinRequestButtonPressed,
      transformer: log(),
    );
  }
  final GetMyRequestsCommunityUseCase _getMyRequestsCommunityUseCase;
  final CancelJoinRequestUseCase _cancelJoinRequestUseCase;

  FutureOr<void> _onMyRequestsCommunitiesPageInitiated(
      MyRequestsCommunitiesPageInitiated event,
      Emitter<MyRequestsCommunitiesState> emit) async {
    await _getMyRequestsCommunities(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onMyRequestsCommunitiesLoadMore(
      MyRequestsCommunitiesLoadMore event,
      Emitter<MyRequestsCommunitiesState> emit) async {
    await _getMyRequestsCommunities(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onMyRequestsCommunitiesPageRefreshed(
      MyRequestsCommunitiesPageRefreshed event,
      Emitter<MyRequestsCommunitiesState> emit) async {
    await _getMyRequestsCommunities(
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

  Future<void> _getMyRequestsCommunities({
    required Emitter<MyRequestsCommunitiesState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadRequestException: null));
        final output = await _getMyRequestsCommunityUseCase.execute(
            const MyRequestsCommunityInput(), isInitialLoad);
        emit(state.copyWith(requests: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadRequestException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }

  FutureOr<void> _onCancelJoinRequestButtonPressed(
      CancelJoinRequestButtonPressed event,
      Emitter<MyRequestsCommunitiesState> emit) async {
    return runBlocCatching(
      action: () async {
        await _cancelJoinRequestUseCase
            .execute(CancelJoinRequestInput(requestId: event.requestId));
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
        emit(state.copyWith(actionRequestException: e));
      },
    );
  }
}
