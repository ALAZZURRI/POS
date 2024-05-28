import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'posts_event.freezed.dart';

abstract class PostsEvent extends BaseBlocEvent {
  const PostsEvent();
}

@freezed
class PostsScreenInitiated extends PostsEvent with _$PostsScreenInitiated {
  const factory PostsScreenInitiated() = _PostsScreenInitiated;
}
