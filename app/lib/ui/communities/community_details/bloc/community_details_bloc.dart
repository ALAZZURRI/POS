import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../../../app.dart';

@Injectable()
class CommunityDetailsBloc
    extends BaseBloc<CommunityDetailsEvent, CommunityDetailsState> {
  CommunityDetailsBloc(
      this._getCommunityMembersUseCase,
      this._changeCommunityStatusUseCase,
      this._sendJoinRequestCommunityUseCase,
      this._leaveFromCommunityUseCase)
      : super(CommunityDetailsState()) {
    on<CommunityDetailsPageInitiated>(
      _onCommunityDetailsPageInitiated,
      transformer: log(),
    );

    on<CommunityMembersLoadMore>(
      _onCommunityMembersLoadMore,
      transformer: log(),
    );

    on<DeleteCommunityButtonPressed>(
      _onDeleteCommunityButtonPressed,
      transformer: log(),
    );

    on<JoinToCommunityButtonPressed>(
      _onJoinToCommunityButtonPressed,
      transformer: log(),
    );

    on<LeaveFromCommunityButtonPressed>(
      _onLeaveFromCommunityButtonPressed,
      transformer: log(),
    );
  }
  final GetCommunityMembersUseCase _getCommunityMembersUseCase;
  final ChangeCommunityStatusUseCase _changeCommunityStatusUseCase;
  final SendJoinRequestCommunityUseCase _sendJoinRequestCommunityUseCase;
  final LeaveFromCommunityUseCase _leaveFromCommunityUseCase;

  FutureOr<void> _onCommunityDetailsPageInitiated(
      CommunityDetailsPageInitiated event,
      Emitter<CommunityDetailsState> emit) async {
    await _getCommunityMembers(
      emit: emit,
      isInitialLoad: true,
      communityId: event.communityId,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onCommunityMembersLoadMore(CommunityMembersLoadMore event,
      Emitter<CommunityDetailsState> emit) async {
    await _getCommunityMembers(
      emit: emit,
      isInitialLoad: false,
      communityId: event.communityId,
    );
  }

  Future<void> _getCommunityMembers({
    required Emitter<CommunityDetailsState> emit,
    required bool isInitialLoad,
    required String communityId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadCommunityMembersException: null));
        final output = await _getCommunityMembersUseCase.execute(
            GetCommunityMembersInput(communityId: communityId), isInitialLoad);
        emit(state.copyWith(communityMembers: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadCommunityMembersException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }

  FutureOr<void> _onDeleteCommunityButtonPressed(
      DeleteCommunityButtonPressed event,
      Emitter<CommunityDetailsState> emit) async {
    return runBlocCatching(
      action: () async {
        await _changeCommunityStatusUseCase
            .execute(ChangeCommunityInput(id: event.id, state: event.state));
        await navigator.showDialog(
          AppPopupInfo.successDialog(
            title: S.current.delete_community_title,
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
        emit(state.copyWith(actionCommunityException: e));
      },
    );
  }

  FutureOr<void> _onJoinToCommunityButtonPressed(
      JoinToCommunityButtonPressed event,
      Emitter<CommunityDetailsState> emit) async {
    return runBlocCatching(
      action: () async {
        await _sendJoinRequestCommunityUseCase.execute(
            SendJoinRequestCommunityInput(communityId: event.communityId));
        await navigator.showDialog(
          AppPopupInfo.successDialog(
            title: S.current.join_label,
            message: S.current.delete_community_desc,
            onPositiveButtonPressed: Func0(() async {
              navigator.popUntilRoot();
            }),
            onNeutralButtonPressed: Func0(() async {
              await navigator.pop();
            }),
          ),
        );
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(actionCommunityException: e));
      },
    );
  }

  FutureOr<void> _onLeaveFromCommunityButtonPressed(
      LeaveFromCommunityButtonPressed event,
      Emitter<CommunityDetailsState> emit) async {
    return runBlocCatching(
      action: () async {
        await _leaveFromCommunityUseCase.execute(LeaveFromCommunityInput(
            communityId: event.communityId, userId: event.userId));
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
        emit(state.copyWith(actionCommunityException: e));
      },
    );
  }
}
