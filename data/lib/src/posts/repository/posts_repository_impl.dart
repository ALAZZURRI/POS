import 'dart:async';

import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/remote/posts_remote_data_source.dart';

@LazySingleton(as: PostsRepository)
class PostsRepositoryImpl implements PostsRepository {
  PostsRepositoryImpl(this._postsRemoteDataSource);

  final PostsRemoteDataSource _postsRemoteDataSource;

  @override
  Future<PagedList<PostEntity>> getPostsList(
      {required int page,
      required int? limit,
      String? content,
      String? userId}) async {
    final response =
        await _postsRemoteDataSource.getPostsList(page: page, limit: limit);
    return response;
  }

  @override
  Future<PagedList<PostEntity>> getPostsListById(
      {required String userId, required int page, required int? limit}) async {
    final response = await _postsRemoteDataSource.getPostsList(
        page: page, limit: limit, userId: userId);
    return response;
  }

  @override
  Future<PagedList<CommentEntity>> getComments(
      {required String postId, required int page, required int? limit}) async {
    final response = await _postsRemoteDataSource.getComments(
        page: page, limit: limit, postId: postId);
    return response;
  }

  @override
  Future<PagedList<LikeEntity>> getLikes(
      {required String postId, required int page, required int? limit}) async {
    final response =
        await _postsRemoteDataSource.getLikes(page: page, limit: limit, postId: postId);
    return response;
  }

  @override
  FutureOr<Object?> addComment(
      {required String postId,
      required String content,
      }) async {
    final response = await _postsRemoteDataSource.addComment(
        postId: postId, content: content);
    return response;
  }

  @override
  FutureOr<Object?> addLike(
      {required String postId}) async {
    final response =
        await _postsRemoteDataSource.addLike(postId: postId);
    return response;
  }

  @override
  FutureOr<Object?> createPost(
      {required String content,
      required int privacySetting,
      required String location,
      Object? image}) async {
    final response = await _postsRemoteDataSource.createPost(
        content: content,
        privacySetting: privacySetting,
        location: location,
        image: image);
    return response;
  }

  @override
  FutureOr<Object?> deletePost({required String id}) async {
    final response = await _postsRemoteDataSource.deletePost(
      id: id,
    );
    return response;
  }

  @override
  FutureOr<Object?> editPost(
      {required String id,
      required String content,
      required int privacySetting,
      required String location,
      Object? image}) async {
    final response = await _postsRemoteDataSource.editPost(
        id: id,
        content: content,
        privacySetting: privacySetting,
        location: location,
        image: image);
    return response;
  }
}
