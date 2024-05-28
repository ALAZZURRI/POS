import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';

@Injectable()
class ProfileBloc extends BaseBloc<ProfileEvent, ProfileState> {
  ProfileBloc(this._getProfileUseCase) : super(ProfileState()) {
    on<ProfilePageInitiated>(
      _onProfilePageInitiated,
      transformer: log(),
    );
  }

  final GetProfileUseCase _getProfileUseCase;

  FutureOr<void> _onProfilePageInitiated(
      ProfilePageInitiated event, Emitter<ProfileState> emit) async {
    await _getProfile(
      emit: emit,
      id: event.id,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  Future<void> _getProfile({
    required Emitter<ProfileState> emit,
    required String id,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadProfileException: null));
        final output = await _getProfileUseCase.execute(
             GetProfileInput(id:id,isMyProfile:true));

        if (output.profile != null) {
          emit(state.copyWith(profile: output.profile!));
        }

        // print(output.profile!.bio ?? 'default value2');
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
