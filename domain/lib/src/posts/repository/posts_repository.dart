import 'dart:async';

import '../../../domain.dart';

abstract class PostsRepository {
  Future<PagedList<PostEntity>> getPostsList(
      {required int page,
      required int? limit,
      String? content,
      String? userId});

  Future<PagedList<PostEntity>> getPostsListById({
    required String userId,
    required int page,
    required int? limit,
  });

  Future<PagedList<CommentEntity>> getComments({
    required String postId,
    required int page,
    required int? limit,
  });

  Future<PagedList<LikeEntity>> getLikes({
    required String postId,
    required int page,
    required int? limit,
  });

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
