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
      this._changeCommunityStatusUseCase,
      this._sendJoinRequestCommunityUseCase,
      this._leaveFromCommunityUseCase)
      : super(CommunityDetailsState()) {
    on<CommunityDetailsPageInitiated>(
      _onCommunityDetailsPageInitiated,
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
  final ChangeCommunityStatusUseCase _changeCommunityStatusUseCase;
  final SendJoinRequestCommunityUseCase _sendJoinRequestCommunityUseCase;
  final LeaveFromCommunityUseCase _leaveFromCommunityUseCase;

  FutureOr<void> _onCommunityDetailsPageInitiated(
      CommunityDetailsPageInitiated event,
      Emitter<CommunityDetailsState> emit) async {
  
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
        emit(state.copyWith(exception: e));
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
        emit(state.copyWith(exception: e));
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
        emit(state.copyWith(exception: e));
      },
    );
  }
}
