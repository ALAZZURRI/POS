import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../app.dart';
import '../../common_view/popup/dialog_type.dart';

@LazySingleton(as: BasePopupInfoMapper)
class AppPopupInfoMapper extends BasePopupInfoMapper {
  @override
  Widget map(AppPopupInfo appPopupInfo, AppNavigator navigator) {
    return appPopupInfo.when(
      confirmDialog: (title, message, confirmButtonText,
          onPositiveButtonPressed, onNeutralButtonPressed) {
        return AlertDialog(
          content: CustomDialog(
            title: title,
            message: message,
            dialogType: DialogType.confirm,
            actions: [
              PopupButton(
                  text: S.current.cancel_label,
                  isDefault: false,
                  onPressed: onNeutralButtonPressed ??
                      () async {
                        await navigator.pop(
                            result: true, useRootNavigator: true);
                        await navigator.pop(
                            result: true, useRootNavigator: true);
                      }),
              PopupButton(
                  text: confirmButtonText ?? S.current.confirm_label,
                  isDefault: true,
                  onPressed: onPositiveButtonPressed),
            ],
          ),
        );
      },
      successDialog: (String? title,
          String message,
          VoidCallback? onPositiveButtonPressed,
          VoidCallback? onNeutralButtonPressed) {
        return AlertDialog(
          content: CustomDialog(
            title: title,
            message: message,
            dialogType: DialogType.success,
            actions: [
              PopupButton(
                  text: S.current.got_it_label,
                  isDefault: true,
                  onPressed: onNeutralButtonPressed ??
                      () async {
                        await navigator.pop(
                            result: true, useRootNavigator: true);
                        await navigator.pop(
                            result: true, useRootNavigator: true);
                      }),
            ],
          ),
        );
      },
      errorDialog: (String? title, message, errorButtonText, onPressed) {
        return AlertDialog(
          content: CustomDialog(
            title: title,
            message: message,
            dialogType: DialogType.error,
            actions: [
              PopupButton(
                  text: errorButtonText ?? S.current.ok_label,
                  isDefault: true,
                  onPressed: onPressed ??
                      () async {
                        await navigator.pop(useRootNavigator: true);
                      }),
            ],
          ),
        );
      },
    );
  }
}
