import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../../app.dart';
import '../../common_view/custom_button_rouned.dart';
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
      },
    );
  }
}
