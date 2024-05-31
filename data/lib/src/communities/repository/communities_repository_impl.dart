import 'dart:async';
import 'dart:io';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/remote/communities_remote_data_source.dart';

@LazySingleton(as: CommunitiesRepository)
class CommunitiesRepositoryImpl implements CommunitiesRepository {
  CommunitiesRepositoryImpl(this._communitiesRemoteDataSource);

  final CommunitiesRemoteDataSource _communitiesRemoteDataSource;

  @override
  Future<PagedList<CommunityEntity>> getCommunitiesList(
      {required int page,
      required int? limit,
      String? title,
      String? userId}) async {
    final response = await _communitiesRemoteDataSource.getCommunitiesList(
        page: page, limit: limit);
    return response;
  }

  @override
  Future<PagedList<CommunityEntity>> getMyCommunitiesList(
      {required int page, required int? limit}) async {
    final response = await _communitiesRemoteDataSource.getCommunitiesList(
        page: page, limit: limit);
    return response;
  }

  @override
  Future<PagedList<CommunityMembersEntity>> getCommunityMembers(
      {required int page,
      required int? limit,
      required String communityId}) async {
    final response = await _communitiesRemoteDataSource.getCommunityMembers(
        page: page, limit: limit, communityId: communityId);
    return response;
  }

  @override
  Future<PagedList<RequestsCommunityEntity>> getOwnerRequestsCommunity(
      {required int page, required int? limit, required String userId}) async {
    final response = await _communitiesRemoteDataSource
        .getOwnerRequestsCommunity(page: page, limit: limit, userId: userId);
    return response;
  }

  @override
  Future<PagedList<RequestsCommunityEntity>> getMyRequestsCommunity(
      {required int page, required int? limit, required String userId}) async {
    final response = await _communitiesRemoteDataSource.getMyRequestsCommunity(
        page: page, limit: limit, userId: userId);
    return response;
  }

  @override
  FutureOr<Object?> cancelJoinRequest({required String requestId}) async {
    await _communitiesRemoteDataSource.cancelJoinRequest(requestId: requestId);
    return null;
  }

  @override
  FutureOr<Object?> changeCommunitystatus({
    required String id,
    required int state,
  }) async {
    await _communitiesRemoteDataSource.changeCommunitystatus(
        id: id, state: state);
    return null;
  }

  @override
  FutureOr<Object?> leaveFromCommunity(
      {required String communityId, required String userId}) async {
    await _communitiesRemoteDataSource.leaveFromCommunity(
        communityId: communityId, userId: userId);
    return null;
  }

  @override
  FutureOr<Object?> reviewRequest(
      {required String requestId, required int requestStatus}) async {
    await _communitiesRemoteDataSource.reviewRequest(
        requestId: requestId, requestStatus: requestStatus);
    return null;
  }

  @override
  FutureOr<Object?> sendJoinRequestCommunity(
      {required String communityId}) async {
    await _communitiesRemoteDataSource.sendJoinRequestCommunity(
        communityId: communityId);
    return null;
  }

  @override
  FutureOr<Object?> createCommunity(
      {required String title,
      required String about,
      required File coverImage,
      required File logoImage}) async {
    await _communitiesRemoteDataSource.createCommunity(
        title: title, about: about, coverImage: coverImage,logoImage: logoImage);
    return null;
  }

  @override
  FutureOr<Object?> editCommunity(
      {required String id,
      required String title,
      required String about,
      required File coverImage,
      required File logoImage}) async {
    await _communitiesRemoteDataSource.editCommunity(
        id: id, title: title, about: about, coverImage: coverImage,logoImage:logoImage);
    return null;
  }
}
