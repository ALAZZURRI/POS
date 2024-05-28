import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';

@Injectable()
class SettingsBloc extends BaseBloc<SettingsEvent, SettingsState> {
  SettingsBloc(this._logoutUseCase) : super(const SettingsState()) {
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

  void _onNotificationSwitchChanged(
      NotificationSwitchChanged event, Emitter<SettingsState> emit) {
    emit(state.copyWith(
      isNotificationEnabled: false,
    ));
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
