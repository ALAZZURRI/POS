import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

import '../../domain.dart';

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

  const factory AppPopupInfo.recognitionDetailsModalBottmSheet({
    required RecognitionEntity recognitionEntity,
    Func0<void>? onPositiveButtonPressed,
  }) = _RecognitionDetailsModalBottmSheet;
}
