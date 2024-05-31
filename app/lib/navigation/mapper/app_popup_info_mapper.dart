import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../app.dart';
import '../../common_view/custom_button_rouned.dart';
import '../../common_view/error_dialog.dart';

@LazySingleton(as: BasePopupInfoMapper)
class AppPopupInfoMapper extends BasePopupInfoMapper {
  @override
  Widget map(AppPopupInfo appPopupInfo, AppNavigator navigator) {
    return appPopupInfo.when(
        confirmDialog: (message, onPressed) {
          return CommonDialog(
            actions: [
              PopupButton(
                text: 'Ok',
                onPressed: onPressed ?? Func0(() => navigator.pop()),
              ),
            ],
            message: message,
          );
        },
        errorWithRetryDialog: (message, onRetryPressed) {
          return CommonDialog(
            actions: [
              PopupButton(
                text: S.current.na,
                onPressed: Func0(() => navigator.pop()),
              ),
              PopupButton(
                text: S.current.na,
                onPressed: onRetryPressed ?? Func0(() => navigator.pop()),
                isDefault: true,
              ),
            ],
            message: message,
          );
        },
        requiredLoginDialog: () => CommonDialog.adaptive(
              title: S.current.login_title,
              message: S.current.login_title,
              actions: [
                PopupButton(
                  text: S.current.na,
                  onPressed: Func0(() => navigator.pop()),
                ),
                PopupButton(
                  text: S.current.login_title,
                  onPressed: Func0(() async {
                    await navigator.pop();
                    await navigator.push(const AppRouteInfo.login());
                  }),
                ),
              ],
            ),
        communityActionsModalBottmSheet: (onAddMemberPressed,
                onEditCommunityPressed,
                onDeleteCommunityPressed,
                onMembersPressed) =>
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildBottomSheetItem(
                      icon: Icons.person_add,
                      label: S.current.add_member_label,
                      color: Colors.black,
                      onTap: () {
                        navigator.pop();
                        Func0(() => onAddMemberPressed);
                      }),
                  const SizedBox(height: 16),
                  buildBottomSheetItem(
                      icon: Icons.edit,
                      label: S.current.edit_community_label,
                      color: Colors.black,
                      onTap: () {
                        navigator.pop();
                        Func0(() => onEditCommunityPressed);
                      }),
                  const SizedBox(height: 16),
                  buildBottomSheetItem(
                      icon: Icons.delete,
                      label: S.current.delete_label,
                      color: Colors.red,
                      onTap: () {
                        navigator.pop();
                        Func0(() => onDeleteCommunityPressed);
                      }),
                  const SizedBox(height: 16),
                  buildBottomSheetItem(
                      icon: Icons.groups,
                      label: S.current.members_label,
                      color: Colors.black,
                      onTap: () {
                        navigator.pop();
                        Func0(() => onMembersPressed);
                      }),
                ],
              ),
            ),
        challengeActionsModalBottmSheet:
            (onEditChallengePressed, onDeleteChallengePressed) => Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      buildBottomSheetItem(
                          icon: Icons.edit,
                          label: S.current.edit_challenge_lable,
                          color: Colors.black,
                          onTap: () {
                            navigator.pop();
                            navigator.push(const AppRouteInfo.editChallenge());
                            Func0(() => onEditChallengePressed);
                          }),
                      const SizedBox(height: 16),
                      buildBottomSheetItem(
                          icon: Icons.delete,
                          label: S.current.delete_challenge_lable,
                          color: Colors.red,
                          onTap: () {
                            navigator.pop();

                            Func0(() => onDeleteChallengePressed);
                          }),
                    ],
                  ),
                ),
        filterPostsBottmSheet: (
          onPublicPressed,
          onPrivatePressed,
        ) =>
            Container(
              padding: EdgeInsets.all(Dimens.d16.responsive()),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildBottomSheetItem(
                      icon: Icons.public,
                      label: S.current.public_label,
                      color: Colors.black,
                      onTap: () {
                        navigator.pop();
                        onPublicPressed!();
                      }),
                  SizedBox(height: Dimens.d16.responsive()),
                  buildBottomSheetItem(
                      icon: Icons.key_off,
                      label: S.current.privacy_policy_label,
                      color: Colors.black,
                      onTap: () {
                        navigator.pop();
                        onPrivatePressed!();
                      }),
                ],
              ),
            ),
        requestActionsBottmSheet: (onApprovalPressed, onRejectPressed) =>
            Container(
              padding: EdgeInsets.all(Dimens.d16.responsive()),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildBottomSheetItem(
                      icon: Icons.done,
                      label: S.current.approval_label,
                      color: Colors.green,
                      onTap: () {
                        navigator.pop();
                        onApprovalPressed!();
                      }),
                  SizedBox(height: Dimens.d16.responsive()),
                  buildBottomSheetItem(
                      icon: Icons.key_off,
                      label: S.current.rejcect_label,
                      color: Colors.red,
                      onTap: () {
                        navigator.pop();
                        onRejectPressed!();
                      }),
                ],
              ),
            ),
        successDialog: (String title,
            String message,
            Func0<void>? onPositiveButtonPressed,
            Func0<void>? onNeutralButtonPressed) {
          return AlertDialog(
            content: SuccessDialog(
                title: title,
                content: message,
                onAddPressed: onPositiveButtonPressed),
          );
        },
        errorDialog: (String title, String message, Func0<void>? onPressed) {
          return AlertDialog(
            content: ErrorDialog(
                title: title, content: message, onAddPressed: () {}),
          );
        },
        recognitionDetailsModalBottmSheet: (RecognitionEntity recognitionEntity,
            Func0<void>? onPositiveButtonPressed) {
          return Container(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              // Wrap the Column with SingleChildScrollView
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.network(
                    '${UrlConstants.imageBaseUrl}${recognitionEntity.recognitionTypeIcon}',
                    fit: BoxFit.contain,
                    width: 64,
                    height: 64,
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text(recognitionEntity.byIdName!,
                        style: AppTextStyles.s14w400Scrim()),
                  ),
                  Center(
                    child: Text(recognitionEntity.recognitiondDate!,
                        style: AppTextStyles.s14w700Primary()),
                  ),
                  const SizedBox(height: 32),
                  Text(S.current.more_settings_label,
                      style: AppTextStyles.s16w700Scrim()),
                  const SizedBox(height: 16),
                  Text(recognitionEntity.message!,
                      style: AppTextStyles.s16w700Scrim()),
                  const SizedBox(height: 32),
                  CustomButtonRouned(
                    backgroundColor: Colors.black,
                    title: S.current.getting_started,
                    onPressed: () {},
                  )
                ],
              ),
            ),
          );
        });
  }
}
