import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';

@Injectable()
class SettingsBloc extends BaseBloc<SettingsEvent, SettingsState> {
  SettingsBloc(this._logoutUseCase, this._getAppNotificationPreferenceUseCase,
      this._updateAppNotificationPreferenceUseCase)
      : super(SettingsState()) {
    on<SettingsPageInitiated>(
      _onSettingsPageInitiated,
      transformer: distinct(),
    );

    on<NotificationSwitchChanged>(
      _onNotificationSwitchChanged,
      transformer: distinct(),
    );

    on<LogoutButtonPressed>(
      _onLogoutButtonPressed,
      transformer: log(),
    );
  }

  final LogoutUseCase _logoutUseCase;
  final GetAppNotificationPreferenceUseCase
      _getAppNotificationPreferenceUseCase;

  final UpdateAppNotificationPreferenceUseCase
      _updateAppNotificationPreferenceUseCase;

  FutureOr<void> _onSettingsPageInitiated(
      SettingsPageInitiated event, Emitter<SettingsState> emit) async {
    await _getUserSettings(
      emit: emit,
    );
  }

  Future<void> _getUserSettings({
    required Emitter<SettingsState> emit,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(exception: null));
        final output = await _getAppNotificationPreferenceUseCase
            .execute(const GetAppNotificationPreferenceInput());

        emit(state.copyWith(
            notificationPreferenceEntity: output.notificationPreferenceEntity));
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

  Future<void> _onNotificationSwitchChanged(
      NotificationSwitchChanged event, Emitter<SettingsState> emit) async {
    emit(state.copyWith(
        notificationPreferenceEntity: state.notificationPreferenceEntity
            .copyWith(appNotificationPreference: event.isEnabled)));

    await _updateAppNotificationPreferenceUseCase.execute(
        UpdateAppNotificationPreferenceInput(isEnabled: event.isEnabled));
  }

  FutureOr<void> _onLogoutButtonPressed(
      LogoutButtonPressed event, Emitter<SettingsState> emit) {
    return runBlocCatching(
        action: () async {
          await _logoutUseCase.execute(const LogoutInput());
          await navigator.popAndPush(const AppRouteInfo.login());
        },
        handleError: false);
  }
}
