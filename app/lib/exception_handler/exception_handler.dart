import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

class ExceptionHandler {
  const ExceptionHandler({
    required this.navigator,
  });

  final AppNavigator navigator;

  Future<void> handleException(
    AppExceptionWrapper appExceptionWrapper,
    String commonExceptionMessage,
  ) async {
    final message =
        appExceptionWrapper.overrideMessage ?? commonExceptionMessage;

    switch (appExceptionWrapper.appException.appExceptionType) {
      case AppExceptionType.remote:
      case AppExceptionType.parse:
        return _showErrorSnackBar(message: message);
      case AppExceptionType.remoteConfig:
        return _showErrorSnackBar(message: message);
      case AppExceptionType.uncaught:
        return null;
      case AppExceptionType.validation:
        _showErrorSnackBar(
            message: message,
            duration: DurationConstants.defaultErrorVisibleDuration);
        break;
    }
  }

  void _showErrorSnackBar({
    required String message,
    Duration duration = DurationConstants.defaultErrorVisibleDuration,
  }) {
    navigator.showErrorSnackBar(message, duration: duration);
  }

  Future<void> _showErrorDialog({
    required String message,
    VoidCallback? onPressed,
  }) async {
    await navigator.showDialog(AppPopupInfo.errorDialog(
      message: message,
      onPressed: onPressed,
    ));
  }
}

