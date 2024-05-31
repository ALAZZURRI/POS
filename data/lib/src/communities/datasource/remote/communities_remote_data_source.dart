import 'dart:async';
import 'dart:io';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../repository/source/api/mapper/communities_data_mapper.dart';
import '../../../repository/source/api/mapper/community_members._data_mapper.dart';
import '../../../repository/source/api/mapper/requests_community_data_mapper.dart';

@LazySingleton(as: CommunitiesRemoteDataSource)
class CommunitiesRemoteDataSourceImpl implements CommunitiesRemoteDataSource {
  CommunitiesRemoteDataSourceImpl(
      this._appApiService,
      this._communitiesDataMapper,
      this._communityMembersDataMapper,
      this._requestsCommunityMapper,
      this._appPreferences);

  final AppApiService _appApiService;
  final AppPreferences _appPreferences;

  final CommunitiesDataMapper _communitiesDataMapper;
  final CommunityMembersDataMapper _communityMembersDataMapper;
  final RequestsCommunityDataMapper _requestsCommunityMapper;

  @override
  Future<PagedList<CommunityEntity>> getCommunitiesList(
      {required int page,
      required int? limit,
      String? title,
      String? userId}) async {
    final response = await _appApiService.getCommunitiesList(
        pageNumber: page, pageSize: limit);
    return PagedList(
        data: _communitiesDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<PagedList<CommunityEntity>> getMyCommunitiesList(
      {required int page,
      required int? limit,
      String? title,
      String? userId}) async {
    final response = await _appApiService.getCommunitiesList(
        pageNumber: page,
        pageSize: limit,
        userId: await _appPreferences.userId);
    return PagedList(
        data: _communitiesDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<PagedList<CommunityMembersEntity>> getCommunityMembers(
      {required int page,
      required int? limit,
      required String communityId}) async {
    final response = await _appApiService.getCommunityMembers(
        pageNumber: page, pageSize: limit, communityId: communityId);
    return PagedList(
        data: _communityMembersDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<PagedList<RequestsCommunityEntity>> getMyRequestsCommunity(
      {required int page, required int? limit, required String userId}) async {
    final response = await _appApiService.getMyRequestsCommunity(
        pageNumber: page, pageSize: limit, userId: userId);
    return PagedList(
        data: _requestsCommunityMapper.mapToListEntity(response?.data));
  }

  @override
  Future<PagedList<RequestsCommunityEntity>> getOwnerRequestsCommunity(
      {required int page, required int? limit, required String userId}) async {
    final response = await _appApiService.getOwnerRequestsCommunity(
        pageNumber: page, pageSize: limit, userId: userId);
    return PagedList(
        data: _requestsCommunityMapper.mapToListEntity(response?.data));
  }

  @override
  FutureOr<Object?> cancelJoinRequest({required String requestId}) async {
    final result = await _appApiService.cancelJoinRequest(requestId: requestId);
    return result?.data;
  }

  @override
  FutureOr<Object?> changeCommunitystatus({
    required String id,
    required int state,
  }) async {
    final result =
        await _appApiService.changeCommunitystatus(id: id, state: state);
    return result?.data;
  }

  @override
  FutureOr<Object?> leaveFromCommunity(
      {required String communityId, required String userId}) async {
    final result = await _appApiService.leaveFromCommunity(
        communityId: communityId, userId: await _appPreferences.userId);
    return result?.data;
  }

  @override
  FutureOr<Object?> reviewRequest(
      {required String requestId, required int requestStatus}) async {
    final result = await _appApiService.reviewRequest(
        requestId: requestId, requestStatus: requestStatus);
    return result?.data;
  }

  @override
  FutureOr<Object?> sendJoinRequestCommunity(
      {required String communityId}) async {
    final result =
        await _appApiService.sendJoinRequestCommunity(communityId: communityId);
    return result?.data;
  }

  @override
  FutureOr<Object?> createCommunity({
    required String title,
    required String about,
    required File coverImage,
    required File logoImage,
  }) async {
    final result = await _appApiService.createCommunity(
        title: title,
        about: about,
        logoImage: logoImage,
        coverImage: coverImage);
    return result?.data;
  }

  @override
  FutureOr<Object?> editCommunity({
    required String id,
    required String title,
    required String about,
    required File coverImage,
    required File logoImage,
  }) async {
    final result = await _appApiService.editCommunity(
        id: id,
        title: title,
        about: about,
        logoImage: logoImage,
        coverImage: coverImage);
    return result?.data;
  }
}

abstract class CommunitiesRemoteDataSource {
  Future<PagedList<CommunityEntity>> getCommunitiesList({
    required int page,
    required int? limit,
    String? title,
    String? userId,
  });

  Future<PagedList<CommunityEntity>> getMyCommunitiesList({
    required int page,
    required int? limit,
    String? title,
    String? userId,
  });

  Future<PagedList<CommunityMembersEntity>> getCommunityMembers(
      {required int page, required int? limit, required String communityId});

  Future<PagedList<RequestsCommunityEntity>> getOwnerRequestsCommunity(
      {required int page, required int? limit, required String userId});

  Future<PagedList<RequestsCommunityEntity>> getMyRequestsCommunity(
      {required int page, required int? limit, required String userId});

  FutureOr<Object?> createCommunity({
    required String title,
    required String about,
    required File coverImage,
    required File logoImage,
  });

  FutureOr<Object?> editCommunity({
    required String id,
    required String title,
    required String about,
    required File coverImage,
    required File logoImage,
  });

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
