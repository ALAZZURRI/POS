

import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'communities_invitations_event.freezed.dart';

abstract class CommunitiesInvitationsEvent extends BaseBlocEvent {
  const CommunitiesInvitationsEvent();
}

@freezed
class CommunitiesInvitationsPageInitiated extends CommunitiesInvitationsEvent
    with _$CommunitiesInvitationsPageInitiated {
  const factory CommunitiesInvitationsPageInitiated() = _CommunitiesInvitationsPageInitiated;
}

@freezed
class CommunitiesInvitationsPageRefreshed extends CommunitiesInvitationsEvent
    with _$CommunitiesInvitationsPageRefreshed {
  const factory CommunitiesInvitationsPageRefreshed({
    required Completer<void> completer,
  }) = _CommunitiesInvitationsPageRefreshed;
}

@freezed
class CommunitiesInvitationsLoadMore extends CommunitiesInvitationsEvent
    with _$CommunitiesInvitationsLoadMore {
  const factory CommunitiesInvitationsLoadMore() = _CommunitiesInvitationsLoadMore;
}

@freezed
class ReviewRequestButtonPressed extends CommunitiesInvitationsEvent
    with _$ReviewRequestButtonPressed {
  const factory ReviewRequestButtonPressed({
    @Default('') String requestId,
    @Default(0) int requestStatusId,
  }) = _ReviewRequestButtonPressed;
}

