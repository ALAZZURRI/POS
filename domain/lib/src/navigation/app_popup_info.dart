import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_popup_info.freezed.dart';

/// dialog, bottomsheet
@freezed
class AppPopupInfo with _$AppPopupInfo {
  const factory AppPopupInfo.confirmDialog({
    @Default('') String? title,
    @Default('') String message,
    @Default(null) String? confirmButtonText,
    VoidCallback? onPositiveButtonPressed,
    VoidCallback? onNeutralButtonPressed,
  }) = _ConfirmDialog;

  const factory AppPopupInfo.successDialog({
    @Default('') String? title,
    @Default('') String message,
    VoidCallback? onPositiveButtonPressed,
    VoidCallback? onNeutralButtonPressed,
  }) = _SuccessDialog;

  const factory AppPopupInfo.errorDialog({
    @Default(null) String? title,
    @Default('') String message,
    @Default(null) String? errorButtonText,
    VoidCallback? onPressed,
  }) = _ErrorDialog;

}
