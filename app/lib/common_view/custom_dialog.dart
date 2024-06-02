import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../app.dart';
import 'popup/dialog_type.dart';

// ignore: must_be_immutable
class CustomDialog extends StatelessWidget {
  final String? title;
  final String? message;
  final DialogType dialogType;
  final List<PopupButton> actions;

  const CustomDialog({
    this.dialogType = DialogType.success,
    this.actions = const <PopupButton>[],
    this.title,
    this.message,
    super.key,
  });

  const CustomDialog.error({
    List<PopupButton> actions = const <PopupButton>[],
    String? title,
    String? message,
    Key? key,
  }) : this(
          dialogType: DialogType.error,
          actions: actions,
          title: title,
          message: message,
          key: key,
        );

  const CustomDialog.confirm({
    List<PopupButton> actions = const <PopupButton>[],
    String? title,
    String? message,
    Key? key,
  }) : this(
          dialogType: DialogType.confirm,
          actions: actions,
          title: title,
          message: message,
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    switch (dialogType) {
      case DialogType.success:
        return _buildSuccessDialog();
      case DialogType.error:
        return _buildErrorDialog();
      case DialogType.confirm:
        return _buildConfirmDialog();
    }
  }

  Widget _buildSuccessDialog() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Lottie.asset(
          Assets.animation.animationSuccess,
          height: 156.0,
          width: 156.0,
        ),
        const SizedBox(height: 10.0),
        Text(
          title ?? '',
          style: const TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10.0),
        Center(
          child: Text(
            message ?? '',
            style: AppTextStyles.s14w400Scrim(),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20.0),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: actions
              .map(
                (e) => Expanded(
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: e.isDefault
                          ? ElevatedButton(
                              onPressed: e.onPressed
                                  ?.call, // Use the provided callback function
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.green,
                              ),
                              child: Text(e.text ?? ''),
                            )
                          : OutlinedButton(
                              onPressed: e.onPressed,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.green,
                                side: const BorderSide(
                                    width: 1.0, color: Colors.green),
                              ),
                              child: Text(e.text ?? ''),
                            )),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }

  Widget _buildErrorDialog() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Lottie.asset(
          Assets.animation.animationDelete,
          height: 156.0,
          width: 156.0,
        ),
        const SizedBox(height: 10.0),
        Text(
          title ?? '',
          style: const TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10.0),
        Center(
          child: Text(
            message ?? '',
            style: AppTextStyles.s14w400Scrim(),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20.0),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: actions
              .map(
                (e) => Expanded(
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: e.isDefault
                          ? ElevatedButton(
                              onPressed: e.onPressed
                                  ?.call, // Use the provided callback function
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.red,
                              ),
                              child: Text(e.text ?? ''),
                            )
                          : OutlinedButton(
                              onPressed: e.onPressed,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.red,
                                side: const BorderSide(
                                    width: 1.0, color: Colors.red),
                              ),
                              child: Text(e.text ?? ''),
                            )),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }

  Widget _buildConfirmDialog() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const SizedBox(height: 16.0),
        Text(
          title ?? '',
          style: const TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10.0),
        Center(
          child: Text(
            message ?? '',
            style: AppTextStyles.s14w400Scrim(),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20.0),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: actions
              .map(
                (e) => Expanded(
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: e.isDefault
                          ? ElevatedButton(
                              onPressed: e.onPressed
                                  ?.call, // Use the provided callback function
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor:
                                    AppColors.defaultAppColor.primaryColor,
                              ),
                              child: Text(e.text ?? ''),
                            )
                          : OutlinedButton(
                              onPressed: e.onPressed,
                              style: OutlinedButton.styleFrom(
                                foregroundColor:
                                    AppColors.defaultAppColor.primaryColor,
                                side: BorderSide(
                                    width: 1.0,
                                    color:
                                        AppColors.defaultAppColor.primaryColor),
                              ),
                              child: Text(e.text ?? ''),
                            )),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }
}
