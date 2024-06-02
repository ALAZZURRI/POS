import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class CommunityMembersBloc
    extends BaseBloc<CommunityMembersEvent, CommunityMembersState> {
  CommunityMembersBloc(
      this._getCommunityMembersUseCase, this._leaveFromCommunityUseCase)
      : super(CommunityMembersState()) {
    on<CommunityMembersPageInitiated>(
      _onCommunityMembersPageInitiated,
      transformer: log(),
    );

    on<CommunityMembersLoadMore>(
      _onCommunityMembersLoadMore,
      transformer: log(),
    );

    on<CommunityMembersPageRefreshed>(
      _onCommunityMembersPageRefreshed,
      transformer: log(),
    );

    on<DeleteMemeberFromCommunityButtonPressed>(
      _onDeleteMemeberFromCommunityButtonPressed,
      transformer: log(),
    );
  }
  final GetCommunityMembersUseCase _getCommunityMembersUseCase;
  final LeaveFromCommunityUseCase _leaveFromCommunityUseCase;

  FutureOr<void> _onCommunityMembersPageInitiated(
      CommunityMembersPageInitiated event,
      Emitter<CommunityMembersState> emit) async {
    print('=== | ${event.communityId}');

    await _getCommunityMembers(
      emit: emit,
      isInitialLoad: true,
      communityId: event.communityId,
      doOnSubscribe: () async => emit(state.copyWith(isLoading: true)),
      doOnSuccessOrError: () async => emit(state.copyWith(isLoading: false)),
    );
  }

  FutureOr<void> _onCommunityMembersPageRefreshed(
      CommunityMembersPageRefreshed event,
      Emitter<CommunityMembersState> emit) async {
    print('=== || ${event.communityId}');

    await _getCommunityMembers(
      emit: emit,
      communityId: event.communityId,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isLoading: true)),
      doOnSuccessOrError: () async {
        emit(state.copyWith(isLoading: false));

        if (!event.completer.isCompleted) {
          event.completer.complete();
        }
      },
    );
  }

  FutureOr<void> _onCommunityMembersLoadMore(CommunityMembersLoadMore event,
      Emitter<CommunityMembersState> emit) async {
    await _getCommunityMembers(
      emit: emit,
      isInitialLoad: false,
      communityId: event.communityId,
    );
  }

  Future<void> _getCommunityMembers({
    required Emitter<CommunityMembersState> emit,
    required bool isInitialLoad,
    required String communityId,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(exception: null));
        final output = await _getCommunityMembersUseCase.execute(
            GetCommunityMembersInput(communityId: communityId), isInitialLoad);
        emit(state.copyWith(communityMembers: output));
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

  FutureOr<void> _onDeleteMemeberFromCommunityButtonPressed(
      DeleteMemeberFromCommunityButtonPressed event,
      Emitter<CommunityMembersState> emit) async {
    return runBlocCatching(
      action: () async {
        await _leaveFromCommunityUseCase.execute(LeaveFromCommunityInput(
            communityId: event.communityId, userId: event.userId));

        await showSuccessDialog(
            S.current.remove_member_from_community_success_title,
            S.current.remove_member_from_community_success_desc, () async {
          final res = await navigator.pop(result: true, useRootNavigator: true);
          if (res) {
            await navigator.pop(result: true, useRootNavigator: true);
          }
        }, null);
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(exception: e));
      },
    );
  }
}
