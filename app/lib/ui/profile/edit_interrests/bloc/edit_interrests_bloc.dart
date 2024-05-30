import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class EditInterrestsListBloc
    extends BaseBloc<EditInterrestsListEvent, EditInterrestsListState> {
  EditInterrestsListBloc(
      this._getInterestsListUseCase, this._manageUserInterestsUseCase)
      : super(EditInterrestsListState()) {
    on<EditInterrestsListPageInitiated>(
      _onEditInterrestsListPageInitiated,
      transformer: log(),
    );

    on<EditInterrestsListPageRefreshed>(
      _onEditInterrestsListPageRefreshed,
      transformer: log(),
    );

    on<ManageUserInterrestsButtonPressed>(
      _onManageUserInterrestsButtonPressed,
      transformer: log(),
    );

    on<InterrestsChanged>(
      _onInterrestsChanged,
      transformer: distinct(),
    );
  }
  final GetInterestsListUseCase _getInterestsListUseCase;
  final ManageUserInterestsUseCase _manageUserInterestsUseCase;

  FutureOr<void> _onEditInterrestsListPageInitiated(
      EditInterrestsListPageInitiated event,
      Emitter<EditInterrestsListState> emit) async {
    await _getInterrestsList(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  FutureOr<void> _onEditInterrestsListPageRefreshed(
      EditInterrestsListPageRefreshed event,
      Emitter<EditInterrestsListState> emit) async {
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
    required Emitter<EditInterrestsListState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadInterestsException: null));
        final output = await _getInterestsListUseCase
            .execute(const GetInterestsListInput());
        emit(state.copyWith(interests: output.interests));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadInterestsException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: true,
      maxRetries: 3,
    );
  }

  FutureOr<void> _onManageUserInterrestsButtonPressed(
      ManageUserInterrestsButtonPressed event,
      Emitter<EditInterrestsListState> emit) async {
    return runBlocCatching(
      action: () async {
        await _manageUserInterestsUseCase.execute(ManageUserInterestsInput(
            interestsIds:
                state.selectdInterests.map((e) => e.interestId).toList()));
                
        await navigator.pop<bool>(result: true);
        
      },
      handleError: true,
      doOnError: (e) async {
        emit(state.copyWith(loadInterestsException: e));
      },
    );
  }

  void _onInterrestsChanged(
      InterrestsChanged event, Emitter<EditInterrestsListState> emit) {
    emit(state.copyWith(
      selectdInterests: event.selectInterrests,
    ));
  }
}
