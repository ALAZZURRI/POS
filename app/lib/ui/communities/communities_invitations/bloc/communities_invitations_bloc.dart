import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';
import 'communities_invitations.dart';

@Injectable()
class CommunitiesInvitationsBloc
    extends BaseBloc<CommunitiesInvitationsEvent, CommunitiesInvitationsState> {
  CommunitiesInvitationsBloc(
      this._getOwnerRequestsCommunityUseCase, this._reviewRequestUseCase)
      : super(CommunitiesInvitationsState()) {
    on<CommunitiesInvitationsPageInitiated>(
      _onCommunitiesInvitationsPageInitiated,
      transformer: log(),
    );

    on<CommunitiesInvitationsLoadMore>(
      _onCommunitiesInvitationsLoadMore,
      transformer: log(),
    );

    on<CommunitiesInvitationsPageRefreshed>(
      _onCommunitiesInvitationsPageRefreshed,
      transformer: log(),
    );

    on<ReviewRequestButtonPressed>(
      _onReviewRequestButtonPressed,
      transformer: log(),
    );
  }
  final GetOwnerRequestsCommunityUseCase _getOwnerRequestsCommunityUseCase;
  final ReviewRequestUseCase _reviewRequestUseCase;

  FutureOr<void> _onCommunitiesInvitationsPageInitiated(
      CommunitiesInvitationsPageInitiated event,
      Emitter<CommunitiesInvitationsState> emit) async {
    await _getCommunitiesInvitations(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onCommunitiesInvitationsLoadMore(
      CommunitiesInvitationsLoadMore event,
      Emitter<CommunitiesInvitationsState> emit) async {
    await _getCommunitiesInvitations(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onCommunitiesInvitationsPageRefreshed(
      CommunitiesInvitationsPageRefreshed event,
      Emitter<CommunitiesInvitationsState> emit) async {
    await _getCommunitiesInvitations(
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

  Future<void> _getCommunitiesInvitations({
    required Emitter<CommunitiesInvitationsState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadInvitationsException: null));
        final output = await _getOwnerRequestsCommunityUseCase.execute(
            const GetOwnerRequestsInput(
                userId: 'fb4bf408-2a3f-4fdc-8e97-309352bc4b5e'),
            isInitialLoad);
        emit(state.copyWith(invitations: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadInvitationsException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }

  FutureOr<void> _onReviewRequestButtonPressed(ReviewRequestButtonPressed event,
      Emitter<CommunitiesInvitationsState> emit) async {
    return runBlocCatching(
      action: () async {
        await _reviewRequestUseCase.execute(ReviewRequestInput(
            requestId: event.requestId, requestStatus: event.requestStatusId));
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
