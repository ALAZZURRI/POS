import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';

@Injectable()
class OnboardBloc extends BaseBloc<OnboardEvent, OnboardState> {
  final SaveIsFirstLaunchAppUseCase _saveIsFirstLaunchAppUseCase;

  OnboardBloc(this._saveIsFirstLaunchAppUseCase)
      : super(const OnboardState(isCompleted: false)) {
    on<OnboardingCompletedEvent>(
      _onOnboardingCompletedPressed,
      transformer: distinct(),
    );
  }

  FutureOr<void> _onOnboardingCompletedPressed(
      OnboardEvent event, Emitter<OnboardState> emit) {
    return runBlocCatching(
      action: () async {
        await _saveIsFirstLaunchAppUseCase
            .execute(const SaveIsFirstLaunchAppInput(isFirstLaunchApp: false),false);
        emit(state.copyWith(isCompleted: true));
        await navigator.popAndPush(const AppRouteInfo.login());
      },
      handleError: false,
    );
  }
}
