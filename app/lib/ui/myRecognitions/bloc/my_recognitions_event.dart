import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'my_recognitions_event.freezed.dart';

abstract class MyRecognitionsEvent extends BaseBlocEvent {
  const MyRecognitionsEvent();
}

@freezed
class MyRecognitionsPageInitiated extends MyRecognitionsEvent
    with _$MyRecognitionsPageInitiated {
  const factory MyRecognitionsPageInitiated({required String userId}) =
      _MyRecognitionsPageInitiated;
}

@freezed
class MyRecognitionsPageRefreshed extends MyRecognitionsEvent
    with _$MyRecognitionsPageRefreshed {
  const factory MyRecognitionsPageRefreshed({
    required String userId,
    required Completer<void> completer,
  }) = _MyRecognitionsPageRefreshed;
}


@freezed
class MyRecognitionsLoadMore extends MyRecognitionsEvent
    with _$MyRecognitionsLoadMore {
  const factory MyRecognitionsLoadMore({required String userId}) =
      _MyRecognitionsLoadMore;
}
