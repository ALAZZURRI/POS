import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class MainProfileBloc extends BaseBloc<MainProfileEvent, MainProfileState> {
  MainProfileBloc(this._getProfileUseCase) : super(MainProfileState()) {
    on<MainProfilePageInitiated>(
      _onMainProfilePageInitiated,
      transformer: log(),
    );
  }

  final GetProfileUseCase _getProfileUseCase;

  FutureOr<void> _onMainProfilePageInitiated(
      MainProfilePageInitiated event, Emitter<MainProfileState> emit) async {
    await _getProfile(
      emit: emit,
      id: event.id,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  Future<void> _getProfile({
    required Emitter<MainProfileState> emit,
    required String id,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadProfileException: null));
        final output = await _getProfileUseCase
            .execute(GetProfileInput(id: id, isMyProfile: true));

        if (output.profile != null) {
          emit(state.copyWith(profile: output.profile!));
        }
      },
      doOnError: (e) async {
        emit(state.copyWith(loadProfileException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
