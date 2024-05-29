import 'dart:async';

import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../base/bloc/base_bloc_event.dart';

part 'communities_list_event.freezed.dart';

abstract class CommunitiesListEvent extends BaseBlocEvent {
  const CommunitiesListEvent();
}

@freezed
class CommunitiesListPageInitiated extends CommunitiesListEvent
    with _$CommunitiesListPageInitiated {
  const factory CommunitiesListPageInitiated() = _CommunitiesListPageInitiated;
}

@freezed
class CommunitiesListPageRefreshed extends CommunitiesListEvent
    with _$CommunitiesListPageRefreshed {
  const factory CommunitiesListPageRefreshed({
    required Completer<void> completer,
  }) = _CommunitiesListPageRefreshed;
}

@freezed
class CommunitiesLoadMore extends CommunitiesListEvent
    with _$CommunitiesLoadMore {
  const factory CommunitiesLoadMore() = _CommunitiesLoadMore;
}

