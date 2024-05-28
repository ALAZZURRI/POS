import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../base/bloc/base_bloc_event.dart';

part 'my_awards_event.freezed.dart';


abstract class MyAwardsEvent extends BaseBlocEvent {
  const MyAwardsEvent();
}

@freezed
class MyAwardsScreenInitiated extends MyAwardsEvent with _$MyAwardsScreenInitiated {
  const factory MyAwardsScreenInitiated() = _MyAwardsScreenInitiated;
}
