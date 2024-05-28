import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../domain.dart';

part 'app_popup_info.freezed.dart';

/// dialog, bottomsheet
@freezed
class AppPopupInfo with _$AppPopupInfo {
  const factory AppPopupInfo.confirmDialog({
    @Default('') String message,
    Func0<void>? onPressed,
  }) = _ConfirmDialog;

  const factory AppPopupInfo.errorWithRetryDialog({
    @Default('') String message,
    Func0<void>? onRetryPressed,
  }) = _ErrorWithRetryDialog;

  const factory AppPopupInfo.requiredLoginDialog() = _RequiredLoginDialog;

  const factory AppPopupInfo.communityActionsModalBottmSheet({
    Func0<void>? onAddMemberPressed,
    Func0<void>? onEditCommunityPressed,
    Func0<void>? onDeleteCommunityPressed,
    Func0<void>? onMembersPressed,
  }) = _CommunityActionsModalBottmSheet;

  const factory AppPopupInfo.challengeActionsModalBottmSheet({
    Func0<void>? onEditChallengePressed,
    Func0<void>? onDeleteChallengePressed,
  }) = _ChallengeActionsModalBottmSheet;

  const factory AppPopupInfo.filterPostsBottmSheet({
    Func0<void>? onPublicPressed,
    Func0<void>? onPrivatePressed,
  }) = _FilterPostsBottmSheet;

  const factory AppPopupInfo.requestActionsBottmSheet({
    Func0<void>? onApprovalPressed,
    Func0<void>? onRejectPressed,
  }) = _RequestActionsBottmSheet;

  const factory AppPopupInfo.successDialog({
    @Default('') String title,
    @Default('') String message,
    Func0<void>? onPositiveButtonPressed,
    Func0<void>? onNeutralButtonPressed,
  }) = _SuccessDialog;

  const factory AppPopupInfo.errorDialog({
    @Default('') String title,
    @Default('') String message,
    Func0<void>? onPressed,
  }) = _ErrorDialog;

  const factory AppPopupInfo.recognitionDetailsModalBottmSheet({
    required RecognitionEntity recognitionEntity,
    Func0<void>? onPositiveButtonPressed,
  }) = _RecognitionDetailsModalBottmSheet;
}
