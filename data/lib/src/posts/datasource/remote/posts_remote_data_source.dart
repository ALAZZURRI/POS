import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';
import '../../../repository/source/api/mapper/comment_data_mapper.dart';
import '../../../repository/source/api/mapper/like_data_mapper.dart';
import '../../../repository/source/api/mapper/post_mapper.dart';

@LazySingleton(as: PostsRemoteDataSource)
class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  PostsRemoteDataSourceImpl(
    this._appApiService,
    this._postsDataMapper,
    this._commentDataMapper,
    this._likeDataMapper,
  );

  final AppApiService _appApiService;

  final PostsDataMapper _postsDataMapper;
  final CommentDataMapper _commentDataMapper;
  final LikeDataMapper _likeDataMapper;

  @override
  Future<PagedList<PostEntity>> getPostsList(
      {required int page,
      required int? limit,
      String? content,
      String? userId}) async {
    final response =
        await _appApiService.getPostsList(pageNumber: page, pageSize: limit);
    return PagedList(data: _postsDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<PagedList<CommentEntity>> getComments(
      {required int page,
      required int? limit,
      String? content,
      String? postId}) async {
    final response = await _appApiService.getComments(
        pageNumber: page, pageSize: limit, postId: postId);
    return PagedList(data: _commentDataMapper.mapToListEntity(response?.data));
  }

  @override
  Future<PagedList<LikeEntity>> getLikes(
      {required int page, required int? limit, String? postId}) async {
    final response = await _appApiService.getLikes(
        pageNumber: page, pageSize: limit, postId: postId);
    return PagedList(data: _likeDataMapper.mapToListEntity(response?.data));
  }

  @override
  FutureOr<Object?> addComment({
    required String postId,
    required String content,
  }) async {
    final result =
        await _appApiService.addComment(postId: postId, content: content);
    return result?.data;
  }

  @override
  FutureOr<Object?> addLike({required String postId}) async {
    final result = await _appApiService.addLike(postId: postId);
    return result?.data;
  }

  @override
  FutureOr<Object?> createPost(
      {required String content,
      required int privacySetting,
      required String location,
      Object? image}) async {
    final result = await _appApiService.createPost(
        content: content,
        privacySetting: privacySetting,
        location: location,
        image: image);
    return result?.data;
  }

  @override
  FutureOr<Object?> deletePost({required String id}) async {
    final result = await _appApiService.deletePost(id: id);
    return result?.data;
  }

  @override
  FutureOr<Object?> editPost(
      {required String id,
      required String content,
      required int privacySetting,
      required String location,
      Object? image}) async {
    final result = await _appApiService.editPost(
        id: id,
        content: content,
        privacySetting: privacySetting,
        location: location,
        image: image);
    return result?.data;
  }
}

abstract class PostsRemoteDataSource {
  Future<PagedList<PostEntity>> getPostsList(
      {required int page,
      required int? limit,
      String? content,
      String? userId});

  Future<PagedList<CommentEntity>> getComments(
      {required int page, required int? limit, String? postId});

  Future<PagedList<LikeEntity>> getLikes(
      {required int page, required int? limit, String? postId});

  FutureOr<Object?> addComment({
    required String postId,
    required String content,
  });

  FutureOr<Object?> addLike({
    required String postId,
  });

  FutureOr<Object?> createPost(
      {required String content,
      required int privacySetting,
      required String location,
      Object? image});

  FutureOr<Object?> editPost(
      {required String id,
      required String content,
      required int privacySetting,
      required String location,
      Object? image});

  FutureOr<Object?> deletePost({
    required String id,
  });
}
