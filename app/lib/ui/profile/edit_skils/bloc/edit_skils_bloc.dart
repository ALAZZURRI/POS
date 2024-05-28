import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EditSkillsListBloc
    extends BaseBloc<EditSkillsListEvent, EditSkillsListState> {
  EditSkillsListBloc(this._getSkillsListUseCase, this._manageUserSkillsUseCase)
      : super(EditSkillsListState()) {
    on<EditSkillsListPageInitiated>(
      _onEditSkillsListPageInitiated,
      transformer: log(),
    );

    on<EditSkillsListPageRefreshed>(
      _onEditSkillsListPageRefreshed,
      transformer: log(),
    );

    on<ManageUserSkillsButtonPressed>(
      _onManageUserSkillsButtonPressed,
      transformer: log(),
    );

    on<SkillsChanged>(
      _onSkillsChanged,
      transformer: log(),
    );
  }
  final GetSkillsListUseCase _getSkillsListUseCase;
  final ManageUserSkillsUseCase _manageUserSkillsUseCase;

  FutureOr<void> _onEditSkillsListPageInitiated(
      EditSkillsListPageInitiated event,
      Emitter<EditSkillsListState> emit) async {
    await _getInterrestsList(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onEditSkillsListPageRefreshed(
      EditSkillsListPageRefreshed event,
      Emitter<EditSkillsListState> emit) async {
    await _getInterrestsList(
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

  Future<void> _getInterrestsList({
    required Emitter<EditSkillsListState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadSkillsException: null));
        final output =
            await _getSkillsListUseCase.execute(const GetSkillsListInput());
        emit(state.copyWith(skills: output.skills));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadSkillsException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: true,
      maxRetries: 3,
    );
  }

  FutureOr<void> _onManageUserSkillsButtonPressed(
      ManageUserSkillsButtonPressed event,
      Emitter<EditSkillsListState> emit) async {
    return runBlocCatching(
      action: () async {
        await _manageUserSkillsUseCase.execute(ManageUserSkillsInput(
            skillsIds: state.selectdSkills.map((e) => e.skillId).toList()));
        await navigator.pop();
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(loadSkillsException: e));
      },
    );
  }

  void _onSkillsChanged(
      SkillsChanged event, Emitter<EditSkillsListState> emit) {
    emit(state.copyWith(
      selectdSkills: event.selectSkills,
    ));
  }
}
