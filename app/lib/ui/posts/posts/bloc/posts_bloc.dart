import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../app.dart';
import 'posts.dart';

@Injectable()
class PostsBloc extends BaseBloc<PostsEvent, PostsState> {
  PostsBloc() : super(const PostsState()) {
    on<PostsScreenInitiated>(
      _onPostsScreenInitiated,
      transformer: log(),
    );
  }

  FutureOr<void> _onPostsScreenInitiated(
      PostsScreenInitiated event, Emitter<PostsState> emit) {}
}
