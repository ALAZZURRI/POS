import 'dart:async';
import 'dart:io';

import '../../../domain.dart';

abstract class CommunitiesRepository {
  Future<PagedList<CommunityEntity>> getCommunitiesList(
      {required int page, required int? limit, String? title, String? userId});

  Future<PagedList<CommunityEntity>> getMyCommunitiesList({
    required int page,
    required int? limit,
  });

  Future<PagedList<CommunityMembersEntity>> getCommunityMembers({
    required int page,
    required int? limit,
    required String communityId,
  });

  Future<PagedList<RequestsCommunityEntity>> getOwnerRequestsCommunity({
    required int page,
    required int? limit,
    required String userId,
  });

  Future<PagedList<RequestsCommunityEntity>> getMyRequestsCommunity({
    required int page,
    required int? limit,
    required String userId,
  });

  FutureOr<Object?> createCommunity(
      {required String title,
      required String about,
      required File coverImage,
      required File logoImage});

  FutureOr<Object?> editCommunity(
      {required String id,
      required String title,
      required String about,
      required File coverImage,
      required File logoImage});

  FutureOr<Object?> sendJoinRequestCommunity({
    required String communityId,
  });

  FutureOr<Object?> leaveFromCommunity({
    required String communityId,
    required String userId,
  });

  FutureOr<Object?> reviewRequest({
    required String requestId,
    required int requestStatus,
  });

  FutureOr<Object?> cancelJoinRequest({
    required String requestId,
  });

  FutureOr<Object?> changeCommunitystatus({
    required String id,
    required int state,
  });
}
